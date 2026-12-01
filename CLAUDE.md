# buildout.smartweb

Plone 6.2 buildout for iMio SmartWeb — a CMS platform for Belgian local authorities. Uses `uv` for Python environment management and `mr.developer` for source checkouts. Day-to-day tasks run through [`just`](https://just.systems) (`justfile`, needs just >= 1.39); `just` alone lists the recipes.

## Development commands

```
just install          # Create venv, install deps via uv, run buildout
just start            # Start Zope instance in foreground (also starts Solr) — serves the built prod React bundle, no VITE_DEV_URL needed
just dev              # Same as just start, plus a Vite dev server (webcomponents/) for React HMR
just build            # Build the webcomponents production bundle (npm run build)
just test             # Build the prod image, boot it with Postgres/Solr/memcached and run the smoke tests
just lint             # Run pre-commit hooks on all files (uvx pre-commit run --all)
just cleanall         # Remove venv, eggs, bin, parts — full clean rebuild
just upgrade-steps    # Run pending Plone portal upgrade steps
just release          # Full release via zest.releaser
just solr             # Start Solr container (foreground)
just solr-background  # Start Solr container (background)
just solr-cluster     # Start a Solr cluster (docker-compose-solr-cluster.yml)
```

`just dev` sets `VITE_DEV_URL` only for that process, launching `bin/instance fg` and `npm run watch`
(in `src/imio.smartweb.core/src/imio/smartweb/core/webcomponents`) together so both stop on Ctrl-C. Use it
when iterating on the React webcomponents; use plain `just start` otherwise.

## Buildout config layering

- `base.cfg` — Plone release pins (extends dist.plone.org; the exact release is there), core eggs, auto-checkouts shared by dev and prod, instance recipe. Its WSGI `pipeline` wires plone.observability (health probes on port 8081, `@@metrics`, OpenTelemetry), commented in place
- `dev.cfg` — Development profile (symlinked as `buildout.cfg`): debug-mode on, Solr on localhost:8983, adds the `imio.smartweb.*` packages to auto-checkout
- `prod.cfg` — Production, built by the `Dockerfile` (`buildout -c prod.cfg`): RelStorage/PostgreSQL, memcache, no picked versions
- `sources.cfg` — mr.developer git source definitions
- `versions.cfg` — Local version pins (overrides Plone's upstream pins)

`versions.cfg` and `sources.cfg` are also extended by buildout.directory, buildout.events and buildout.news, through
raw GitHub URLs on the `plone62` branch, not `main`: a change on `main` reaches them only once `plone62` gets it too.
`sources.cfg` only lists packages that one of these four buildouts auto-checks out.

## Source packages (src/)

The core SmartWeb packages, checked out by `dev.cfg`:

- **imio.smartweb.core** — Content types, views, behaviors, upgrade steps
- **imio.smartweb.common** — Shared utilities across SmartWeb products
- **imio.smartweb.policy** — Site policy (GenericSetup profiles, dependencies)
- **imio.smartweb.locales** — i18n translations

The `auto-checkout` lists of `base.cfg` (dev and prod) and `dev.cfg` (dev only) say which checkouts the build uses;
other directories in `src/` are leftovers from the Plone 6.2 migration, unused by the build.

## Testing

Each src/ package has its own buildout and tests. Run them from within the package:

```
cd src/imio.smartweb.core
make test             # Runs the package's buildout, then bin/test
```

### Image smoke tests

`just test` checks the stack as a whole after a pin or source change: it builds the production image
(`prod.cfg`), starts it with `tests/docker-compose.test.yml` (throwaway Postgres, memcached, Solr; random
host ports, nothing mounted from `var/`), lets `collective.big.bang` create the site, then runs:

- the generic Plone checks from IMIO/gha `plone-image-test-notify` (health probes, add-ons installed with no
  pending upgrade, site root and its JS/CSS, control panels, no error in the instance log);
- `tests/test_smartweb.py` (SmartWeb content types, search).

Log records that are known noise go in `tests/log_allowlist.txt`. Building needs `docker login harbor.imio.be`
(private base image). To work on the generic checks, point `PLONE_IMAGE_TEST` at a local clone of IMIO/gha:
`just PLONE_IMAGE_TEST=/path/to/gha/plone-image-test-notify test`.

CI runs the same tests (`tests.yml`) on pull requests, and on each push to `main` before the image gets the
`:staging` tag.

## Pre-commit hooks

Configured in `.pre-commit-config.yaml`. Runs automatically on commit and via `just lint`:

- check-json, check-merge-conflict, check-symlinks, check-yaml
- yesqa (remove unnecessary `# noqa` comments)
- yamllint (relaxed mode)
- gitlint (commit message linting)
- hadolint (Dockerfile linting via Docker)

## Version pinning

All version pins go in `versions.cfg`. The SmartWeb package versions at the top are the release-managed pins. When pinning a new dependency, add it to `versions.cfg` — never rely on picked versions in dev (prod disallows them).

To use an unreleased fix, check the package out instead: a `sources.cfg` entry (at a `rev=` or a branch) plus an
`auto-checkout` line. The checkout overrides its `versions.cfg` pin. Once the fix is released, pin it and drop the
checkout.

## Docs

- `.github/workflows/README.md` — CI/CD (which branch builds and deploys which image; Harbor, Rundeck, ArgoCD) and
  the release process, `-quick` tags included. Read before changing a workflow or releasing.
- `docs/native-namespaces-migration.md` — PEP 420 native namespace migration for Plone 6.2: status per package and
  the recipe to migrate one (per-package details in `docs/native-namespaces-packages.md`). Read when a package breaks
  on `pkg_resources` or an old-style namespace, or before changing the pin or checkout of a migrated package.

## Key conventions

- Default admin credentials in dev: `admin:admin`
- Solr runs via Docker Compose on `localhost:8983`
