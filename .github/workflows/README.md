# CI/CD Workflows

This repository uses GitHub Actions to build, publish, and deploy the SmartWeb Docker image across three environments: **dev**, **staging**, and **production**.

All workflows run on self-hosted runners labelled `gha-runners-smartweb` and rely on four external tools:

- **Harbor** — Docker image registry
- **Rundeck** — deployment orchestration (dev and production)
- **ArgoCD** — Kubernetes staging and production deployment (GitOps)
- **Mattermost** — notifications

---

## Overview

```mermaid
flowchart TD
    A[push to dev branch] -->|dev.yml| B[Build image :dev]
    B --> C[Push to Harbor]
    C --> D[Deploy to dev via Rundeck]

    E[push to main branch] -->|staging.yml| F[Build & push image :short_sha]
    F --> G[Test image :short_sha]
    G --> R[Tag image :staging]
    R --> S[Update k8s staging tag via ArgoCD repo]

    I[push a git tag] -->|prod.yml| J{quick release?\ntag ends with -quick}
    J -- No --> K[Schedule deploy\nnext day at 3:00 AM]
    J -- Yes --> L[Deploy immediately]
    I -->|prod.yml| M[Tag image :git tag]
    M --> N[Update k8s prod tag via ArgoCD repo\nimmediately, quick or not]

    style K fill:#f5a623,color:#000
    style L fill:#7ed321,color:#000

    note1[" ⚠️ Commits from zest.releaser\n'Preparing release' and\n'Back to development:'\nare skipped by dev.yml and staging.yml"]
    style note1 fill:#fffbe6,stroke:#d4b300,color:#333
```

---

## Making a release

### Prerequisites

- You are on the `main` branch with a clean working tree.
- `CHANGES.rst` has an entry for the version you are about to release.

### Version numbering (semver)

Versions follow `MAJOR.MINOR.PATCH`:

| Bump | When to use |
|------|-------------|
| `PATCH` (e.g. `1.5.28` → `1.5.29`) | Bug fixes, small improvements |
| `MINOR` (e.g. `1.5.x` → `1.6.0`) | New features, backwards-compatible changes |
| `MAJOR` (e.g. `1.x.x` → `2.0.0`) | Breaking changes |

### Running the release

```bash
just release
```

`zest.releaser` will interactively propose the next version. Confirm or adjust it. It will then automatically:

1. Set the release date in `CHANGES.rst`
2. Update the version pin in `versions.cfg`
3. Commit with message `"Preparing release X.Y.Z"` ← *skipped by CI*
4. Create git tag `X.Y.Z`
5. Commit with message `"Back to development: X.Y.(Z+1)"` ← *skipped by CI*

The two automatic commits are intentionally excluded from the CI builds (see the `if:` condition in `dev.yml` and `staging.yml`) to avoid spurious deployments.

### Standard release vs quick release

```mermaid
flowchart LR
    A[just release\ncreates tag X.Y.Z] --> B[prod.yml triggers]
    B --> C{tag ends with -quick?}

    C -- No\ntag: 1.5.29 --> D["Rundeck schedules deploy\nnext day at 3:00 AM 🌙"]
    C -- Yes\ntag: 1.5.29-quick --> E["Rundeck deploys\nimmediately ⚡"]

    style D fill:#f5a623,color:#000
    style E fill:#7ed321,color:#000
```

**Standard release** (`just release` → tag `X.Y.Z`): production is updated overnight, during low-traffic hours.

**Quick release** (`just release` → tag `X.Y.Z-quick`): use this only for **urgent hotfixes** that cannot wait until the next morning. Production is deployed right away.

The `-quick` suffix only changes the Rundeck (Puppet) deploy: Kubernetes production is updated as soon as the tag is pushed, for every release.

---

## dev.yml — Publish and deploy dev image

**Trigger:** push to the `dev` branch (tags excluded), or manual via `workflow_dispatch`.

**Skip condition:** the job is skipped if the commit message contains `"Preparing release"` or `"Back to development:"` — these are the two automatic commits created by `zest.releaser` during a release cycle.

**Jobs:**

```mermaid
sequenceDiagram
    participant GH as GitHub
    participant Harbor
    participant Mattermost
    participant Rundeck

    GH->>Harbor: Build & push :dev and :dev-{run_number}
    Harbor-->>Mattermost: Notify build result
    GH->>Rundeck: Trigger deploy job (RUNDECK_DEPLOY_DEV_JOB_ID)
    Rundeck-->>Mattermost: Notify deploy result
```

| Step | Action used |
|------|-------------|
| Build & push image | `IMIO/gha/build-push-notify@v6` |
| Deploy via Rundeck | `IMIO/gha/rundeck-notify@v6` |

**Image tags produced:**
- `:dev`
- `:dev-{run_number}`

---

## staging.yml — Publish and deploy staging image

**Trigger:** push to the `main` branch (tags excluded), or manual via `workflow_dispatch`.

**Skip condition:** same as `dev.yml` — zest.releaser commits are ignored.

Builds the image once and pushes it as `:{short_sha}`. `tests.yml` tests that image without building it again; only if the tests pass does `promote` add the `:staging` tags, so a failing image is never tagged nor deployed, and `prod.yml` never promotes it. Then `IMIO/gha/k8s-update-tag` writes the commit's short SHA as `image.tag` in `staging/common/values.yaml` of the ArgoCD repository, which ArgoCD rolls out to the Kubernetes staging.

| Step | Action used |
|------|-------------|
| Build & push image | `IMIO/gha/build-push-notify@v7` |
| Test image | `tests.yml` |
| Image and filesystem scans | `IMIO/gha/trivy-scan-notify@v7` |
| Tag image | `IMIO/gha/tag-notify@v8` |
| Update k8s staging tag | `IMIO/gha/k8s-update-tag@v5` |

**Image tags produced:**
- `:{short_sha}` (build)
- `:staging` and `:staging-{run_number}` (once the tests pass)

---

## tests.yml — Test the image

**Trigger:** pull request, manual via `workflow_dispatch`, or called by `staging.yml` (`workflow_call`), which passes `image_name`/`image_tag` so the pushed image is tested instead of being built again. It does not gate `dev.yml` yet: the `dev` branch is still on Plone 6.1, where `collective.z3cform.datagridfield` 3.0.5 leaves a pending upgrade step on every fresh site, so `test_no_pending_upgrades` fails. Once `dev` is on Plone 6.2 (datagridfield 4.0.3), `dev.yml` can follow `staging.yml`, so a failing image never gets the `:dev` tag.

It calls the reusable workflow `IMIO/gha-workflows/.github/workflows/plone-image-test.yml`, which builds the image from `tests/docker-compose.test.yml`, boots it and runs the generic checks of `IMIO/gha/plone-image-test-notify` plus `tests/test_smartweb.py`. Locally: `just test`.

---

## prod.yml — Promote staging to production

**Trigger:** any git tag push, or manual via `workflow_dispatch`.

This workflow does **not** rebuild the image. It promotes the already-validated `:staging` image to production by re-tagging it. The heavy lifting is delegated to a shared reusable workflow:
`IMIO/gha-workflows/.github/workflows/promote-staging-to-production.yml@v1`

**Quick release flag:** if the tag ends with `-quick` (e.g. `1.5.29-quick`), `quick_release` is set to `true` and the deployment happens immediately. Otherwise, Rundeck schedules it for the next day at 3:00 AM.

**Kubernetes:** the `deploy-on-k8s` job, beside the shared workflow, tags `:staging` as `:{git tag}` and writes that tag as `image.tag` in `prod/common/values.yaml` of the ArgoCD repository, which ArgoCD rolls out right away. The shared workflow only sets `:latest`, which does not change from one release to the next, so ArgoCD would not roll it out. The job runs only on a tag ref: a manual run from a branch deploys nothing to Kubernetes.

| Step | Action used |
|------|-------------|
| Tag `:latest`, deploy via Rundeck | `IMIO/gha-workflows/.github/workflows/promote-staging-to-production.yml@v1` |
| Tag `:{git tag}` | `IMIO/gha/tag-notify@v8` |
| Update k8s production tag | `IMIO/gha/k8s-update-tag@v5` |

**Image tags produced:**
- `:latest`
- `:{git tag}` (e.g. `:1.5.29`, `:1.5.29-quick`)

---

## Secrets and variables reference

### Repository secrets

| Secret | Used by | Purpose |
|--------|---------|---------|
| `HARBOR_URL` | all | Harbor registry base URL |
| `SMARTWEB_HARBOR_USERNAME` | all | Harbor login |
| `SMARTWEB_HARBOR_PASSWORD` | all | Harbor password |
| `SMARTWEB_MATTERMOST_WEBHOOK_URL` | all | Mattermost notification webhook |
| `RUNDECK_URL` | dev.yml, prod.yml, testharden.yml | Rundeck instance URL |
| `SMARTWEB_RUNDECK_TOKEN` | dev.yml, prod.yml, testharden.yml | Rundeck API token |
| `RUNDECK_DEPLOY_DEV_JOB_ID` | dev.yml | Rundeck job ID for dev deployment |
| `RUNDECK_DEPLOY_STAGING_JOB_ID` | testharden.yml | Rundeck job ID for staging deployment |
| `SMARTWEB_ARGOCD_TOKEN_NAME` | staging.yml, prod.yml | ArgoCD repository token name |
| `SMARTWEB_ARGOCD_ACCESS_TOKEN` | staging.yml, prod.yml | ArgoCD repository access token |
| `SMARTWEB_ARGOCD_REPO_URL` | staging.yml, prod.yml | ArgoCD repository URL |

### Repository variables

| Variable | Used by | Purpose |
|----------|---------|---------|
| `IMAGE_NAME` | prod.yml, staging.yml | Docker image name (`web/smartweb/mutual`) |
| `IMAGE_TAG_STAGING` | prod.yml | Source tag to promote from staging |
| `IMAGE_TAG_PRODUCTION` | prod.yml | Target tag for production |
| `RUNDECK_JOB_ID` | prod.yml | Rundeck job ID for production deployment |
