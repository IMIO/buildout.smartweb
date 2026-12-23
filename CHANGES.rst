1.6.6 (unreleased)
------------------

- Nothing changed yet.


1.6.5 (2026-12-23)
------------------

- pas.plugins.kimug 2.0.1

    - Support Plone 6.2 / Python >=3.11 only
      [remdub]

    - WEB-4556 : Fix the settings check of the control panel, which reported an
      error when the Keycloak client has a relative redirect URI
      (``/acl_users/oidc/callback``): resolve it against the root URL of the client,
      as Keycloak does. Name the plugin in the logged error.
      [remdub]

    - WEB-4557 : Import the members of every group listed in ``allowed_groups`` with
      ``@@keycloak_users``. Only the first group found in Keycloak was imported.
      [remdub]


1.6.4 (2026-12-21)
------------------

- WEB-4554 : plone.observability 2.1.0, no longer checked out from a fork: a ``gc.pause``
  span fills the gap a long garbage collection leaves in a trace, and Plone pages get their
  ``viewletmanager`` and ``viewlet`` spans
  [remdub]


1.6.3-quick (2026-12-15)
------------------------

- Plone 6.2.4: security fixes of Plone Security Hotfix 20261215 (CMFPlone, CMFEditions,
  CMFDiffTool, plone.app.standardtiles, plone.tiles, plone.app.portlets, plone.app.event,
  plone.protect, AccessControl)
  [thomlamb]

- imio.smartweb.locales 2.0.2

    - Add translations for the ``@@undo-transactions`` view (imio.smartweb.core)
      [remdub]

- imio.smartweb.common 2.0.3

    - WEB-4549 : Cookie banner: give the focus to the banner itself instead of the
      "Accept all" button when it opens. Screen readers now read the explanation
      first (``role="region"``, ``aria-label``, ``aria-describedby``), Enter no
      longer accepts all cookies, and the three choices stay on an equal footing.
      [thomlamb]

- imio.smartweb.core 2.1.5

    - WEB-4506 : Add an ``@@undo-transactions`` view (Site Setup configlet, + upgrade step) so that
      Plone Managers can undo ZODB transactions without a Zope root account.
      [remdub]

- imio.smartweb.core 2.1.4

    - ``get_json`` reuses one HTTP session per thread: calls to the news, agenda
      and directory keep their connection open, instead of paying DNS, TCP and TLS
      on each call. The session stores no cookie.
      [remdub]

- imio.smartweb.core 2.1.3

    - WEB-4550: The "State > Advanced" form (``content_status_history``) shows the
      dates of the item, and saves a typed date in the server's time zone, as the
      edit form does: plone.app.content 5.0.1 read it as UTC, one hour late in
      Brussels. An emptied date is cleared; a date left as shown is not copied to
      the sub-items. Remove the override once plone.app.content fixes it.
      [boulch]

    - Minisite: render the "Go to ..." link (``.to-portal``) a second time, at the
      end of the menu panel (``a.to-portal-menu``, after the menu list: it is not a
      section of the minisite). It is hidden by default; the theme shows it on
      mobile instead of the bar above the header, which pushed the logo over the
      menu. On mobile, ``#header-actions`` is moved into the panel before this
      link, which stays last.
      [thomlamb]


1.6.2 (2026-12-09)
------------------

- imio.smartweb.common 2.0.2

    - Add the ``@ban-site-cache`` endpoint (``POST`` on the site root, Manager only).
      It bans the whole site from the HTTP cache through ``ban_physicalpath``, so a
      CI job can clear the cache after a theme upload without Rundeck. With
      cloud-vinyl it bans every cached object of the site; on the Puppet Varnish,
      ``BAN /`` only bans HTML pages.
      [remdub]

- imio.smartweb.core 2.1.2

    - Fix a 500 (``TypeError: unhashable type: 'dict'``) on the event detail of the
      React agenda view when the agenda shows topics: with ``fullobjects`` the
      remote sends topics as ``{token, title}`` dicts, not bare tokens.
      [thomlamb]

    - Fix "None" in "Show category or topic" (events and news views and sections):
      the option could not be saved ("Required input is missing") because its token
      was empty on a required field. Its token is now ``none``.
      [thomlamb]


1.6.1 (2026-12-07)
------------------

- imio.smartweb.core 2.1.1

    - WEB-4547: Manage the image position of text sections
      [thomlamb]

    - WEB-4534: The "E-Guichet procedure" field of a procedure uses an AJAX Select2
      widget. Type 3 characters or more to filter the procedures by title.
      [boulch]

    - Rework the drag & drop of page sections (SortableJS, replaces ``pat-sortable``):
      a dedicated "Move" handle, every section collapsed to a compact card (title,
      real width) while dragging, a visible drop placeholder, up / down arrow keys on
      the handle, and a reload when the move cannot be saved (``@@reorder-section``
      now answers 409 when the page is outdated). Sections of portal pages
      (``PortalPage``) can no longer be reordered by drag & drop.
      [thomlamb]

    - The site search finds a page with the titles of its timestamped publications.
      The search results do not show the timestamped publications section.
      [boulch]

    - Fix the "Error in section" message on a timestamped publications section
      without publications. The section shows only its title.
      [boulch]

    - Add a ``show_description`` option on links (``BlockLink``), off by default, to
      show the link description in the table and carousel views of a links section.
      [thomlamb]

    - Fix the category / topic never shown on events cards of the React agenda view:
      since WEB-4234 (no ``fullobjects``) the agenda sends bare tokens, so the
      ``@events`` endpoint now resolves the label (``card_category``) server-side,
      sharing its logic with the events section.
      [thomlamb]

- imio.smartweb.locales 2.0.1

    - Update translations: section move (drag / arrow keys), link block description,
      entity website URL and SmartWeb site URL
      [thomlamb]

- imio.smartweb.common 2.0.1

    - Let collective.taxonomy's ``TaxonomySelectWidget`` run on z3c.form 6.2, which
      SmartWeb pins for the collective.autopublishing control panel. z3c.form 6.2
      computes ``selectedItems`` and ``notselectedItems`` in read-only properties,
      which collective.taxonomy 4.0.0 still assigns in ``update()``: every view and
      form with a taxonomy field failed with ``AttributeError: property
      'selectedItems' of 'TaxonomySelectWidget' object has no setter``. Only that
      widget now accepts, and drops, the assignment; z3c.form's own widgets stay as
      6.2 made them.
      [boulch]

    - ``ban_physicalpath`` can ban through the invalidation proxy of the cloud-vinyl
      operator (Kubernetes), with ``CACHING_SERVERS_TYPE=cloud-vinyl``. That proxy
      wants a ban expression, not a path with a ``Host`` header: Plone now sends
      ``POST /ban`` with a single ``obj.http.x-url`` regex. The regex matches the page and
      what is under it in the site, as Traefik's Virtual Host Monster URL. The
      proxy sends it to every cache pod. Without the variable, the bans go to the
      Puppet Varnish as before.
      [remdub]

    - Fix the geolocation widget map centering on the default location:
      plone.formwidget.geolocation 4.0.1
      [thomlamb]


1.6.0 (2026-12-01)
------------------

- Replace the Makefile with a justfile: ``make <target>`` becomes ``just <target>``
  (needs just 1.39 or later). ``just`` alone lists the recipes.
  [bsuttor]

- imio.smartweb.policy 2.0.3

    - Check the ``omnia`` MCP server in the assistant settings, on new sites
      (registry) and on existing ones (upgrade step 1048): the assistant may use
      its tools once an MCP servers URL is set.
      [thomlamb]

- imio.omnia.assistant 2.0.0

    - Fill the MCP servers URL (``mcp_url``) from the ``OMNIA_MCP_URL``
      environment variable when the profile is installed, with imio.omnia.core's
      ``apply_env_to_registry``, which also fills it on every Zope startup.
      [thomlamb]

    - Turn the assistant off by default (``enabled``): installing the add-on no
      longer shows the widget to every visitor, each site turns it on in the
      control panel. Sites where it is already installed keep their setting.
      [thomlamb]

    - Add MCP server settings to the assistant control panel: the MCP servers URL
      (``mcp_url``) and a checkbox list to pick, among the servers the package
      offers (``omnia`` for now), those whose tools the assistant may use.
      The proxy relays the widget's ``{name}/mcp`` requests to
      ``{mcp_url}/{name}/mcp``. Upgrade step 1004.
      [thomlamb]

    - Add a "Visible to" setting (``visible_to``): ``everyone`` by default, or
      ``authenticated`` to hide the assistant from anonymous visitors and refuse
      their proxy requests. Upgrade step 1005.
      [thomlamb]

    - Bump @imiobe/omnia-assistant-ui from 2.9.0 to 2.10.0. Its new ``tracing``
      option (Langfuse traces posted to ``{apiServiceUrl}/traces``) stays off:
      the proxy does not relay that path.
      [thomlamb]

    - Add a "Trace replies in Langfuse" setting (``tracing``, on by default):
      the widget posts a trace of each reply to ``@@omnia-assistant-api/traces``,
      which the proxy relays as it is to the Omnia gateway's ``/v1/traces``.
      Upgrade step 1006.
      [thomlamb]

- imio.omnia.tinymce 2.0

    - OIA-30: Replace the ``make-accessible`` feature with ``structure-text``
      (« Structurer pour l'accessibilité ») and ``simplify-text``
      (« Faciliter la lecture »). An upgrade step replaces ``make-accessible``
      in the enabled features of existing sites.
      [thomlamb]

    - Bump the bundled ``@imiobe/omnia-tinymce`` npm package to 0.4.1.
      [thomlamb]

- imio.omnia.core 2.0

    - Fill the settings from the environment variables (``OMNIA_OPENAI_API_URL``,
      ...) when the profile is installed, not only on Zope startup, so a new site
      gets them without a restart.
      [thomlamb]

    - Fill imio.omnia.assistant's MCP servers URL (``mcp_url``) from
      ``OMNIA_MCP_URL``. ``ENV_MAPPING`` also takes the full name of a record of
      another package, skipped when that package isn't installed.
      [thomlamb]

    - DELIBE-321: Add ``ocr_markdown`` and ``ocr_extractions`` to
      ``IOmniaCoreAPIService`` (Omnia Core OCR endpoints), with a default timeout
      of 330 seconds, and an optional per-call ``timeout`` to ``send``. The audit
      log ``input_len`` now includes the size of uploaded files.
      [aduchene]

- imio.smartweb.policy 2.0.2

  - Install imio.omnia.assistant (Omnia AI assistant). It stays off until a site
    turns it on in its control panel; sites that installed it by hand keep
    their settings. Upgrade step 1047.
    [thomlamb]

- WEB-4533 : Bump packages for PEP 420 native namespaces and drop of ``pkg_resources``.
  More details for each package in the changelog of its own repository (linked below).

    - `collective.anysurfer 2.0.0 <https://github.com/collective/collective.anysurfer/blob/master/CHANGES.md>`__
    - `collective.autopublishing 2.0.0 <https://github.com/collective/collective.autopublishing/blob/master/CHANGES.md>`__
    - `collective.autoscaling 2.0.0 <https://github.com/collective/collective.autoscaling/blob/master/CHANGES.md>`__
    - `collective.behavior.talcondition 2.0.0 <https://github.com/collective/collective.behavior.talcondition/blob/master/CHANGES.md>`__
    - `collective.complexrecordsproxy 2.0.0 <https://github.com/collective/collective.complexrecordsproxy/blob/master/CHANGES.md>`__
    - `collective.fingerpointing 2.0.0 <https://github.com/collective/collective.fingerpointing/blob/master/CHANGES.rst>`__
    - `collective.geolocationbehavior 2.0.0 <https://github.com/collective/collective.geolocationbehavior/blob/master/CHANGES.rst>`__
    - `collective.geotransform 4.0.0 <https://github.com/collective/collective.geotransform/blob/master/CHANGES.md>`__
    - `collective.js.jqueryui 3.0.0 <https://github.com/collective/collective.js.jqueryui/blob/master/CHANGES.rst>`__
    - `collective.messagesviewlet 2.0.0 <https://github.com/collective/collective.messagesviewlet/blob/master/CHANGES.rst>`__
    - `collective.pivot 2.0.0 <https://github.com/IMIO/collective.pivot/blob/main/CHANGES.rst>`__
    - `collective.preventactions 0.4.0 <https://github.com/collective/collective.preventactions/blob/master/CHANGES.rst>`__
    - `collective.privacy 2.0.0 <https://github.com/collective/collective.privacy/blob/master/CHANGES.rst>`__
    - `collective.taxonomy 4.0.0 <https://github.com/collective/collective.taxonomy/blob/master/CHANGELOG.md>`__
    - `collective.themefragments 3.0.0 <https://github.com/collective/collective.themefragments/blob/master/CHANGES.md>`__
    - `collective.timedevents 2.0.0 <https://github.com/collective/collective.timedevents/blob/master/CHANGES.rst>`__
    - `collective.upgrade 3.0.0 <https://github.com/collective/collective.upgrade/blob/master/CHANGES.rst>`__
    - `collective.z3cform.select2 4.0.0 <https://github.com/collective/collective.z3cform.select2/blob/master/CHANGES.rst>`__
    - `eea.facetednavigation 17.0.0 <https://github.com/collective/eea.facetednavigation/blob/main/CHANGES.rst>`__
    - `iaweb.privacy 2.0.0 <https://github.com/IMIO/iaweb.privacy/blob/master/CHANGES.md>`__
    - `imio.gdpr 2.0.0 <https://github.com/IMIO/imio.gdpr/blob/master/CHANGES.rst>`__
    - `imio.omnia.assistant 2.0.0 <https://github.com/IMIO/imio.omnia.assistant/blob/master/CHANGES.rst>`__
    - `imio.omnia.core 2.0 <https://github.com/IMIO/imio.omnia.core/blob/master/CHANGES.rst>`__
    - `imio.omnia.tinymce 2.0 <https://github.com/IMIO/imio.omnia.tinymce/blob/master/CHANGES.rst>`__
    - `imio.pyutils 1.3.0 <https://github.com/IMIO/imio.pyutils/blob/master/CHANGES.rst>`__
    - `imio.smartweb.common 2.0.0 <https://github.com/IMIO/imio.smartweb.common/blob/main/CHANGES.rst>`__
    - `imio.smartweb.core 2.1.0 <https://github.com/IMIO/imio.smartweb.core/blob/main/CHANGES.rst>`__
    - `imio.smartweb.locales 2.0.0 <https://github.com/IMIO/imio.smartweb.locales/blob/main/CHANGES.rst>`__
    - `imio.smartweb.policy 2.0.2 <https://github.com/IMIO/imio.smartweb.policy/blob/main/CHANGES.rst>`__
    - `pas.plugins.kimug 2.0.0 <https://github.com/IMIO/pas.plugins.kimug/blob/main/CHANGES.md>`__
    - `pas.plugins.oidc 2.1.0 <https://github.com/collective/pas.plugins.oidc/blob/main/CHANGELOG.md>`__
    - `plone.app.imagecropping 4.0.0 <https://github.com/collective/plone.app.imagecropping/blob/master/CHANGES.rst>`__
    - `plone.formwidget.geolocation 4.0.0 <https://github.com/collective/plone.formwidget.geolocation/blob/master/CHANGES.rst>`__
    - `plone.formwidget.recaptcha 4.0.0 <https://github.com/plone/plone.formwidget.recaptcha/blob/master/CHANGES.rst>`__
    - `plone.patternslib 9.11.1 <https://github.com/plone/plone.patternslib/blob/main/CHANGES.md>`__
    - `zope.minmax 4.0 <https://github.com/zopefoundation/zope.minmax/blob/master/CHANGES.rst>`__
    - `zope.session 6.0 <https://github.com/zopefoundation/zope.session/blob/master/CHANGES.rst>`__

  [boulch, bsuttor, remdub, thomlamb]

- WEB-4533 : Remove collective.prometheus and imio.prometheus: plone.observability serves
  ``@@metrics`` on the Zope root.
  [remdub]

- imio.pyutils 1.3.0

  - Added ``utils.is_true_value`` to check if a value (like an environment variable) is considered as true.
    [sgeulette]

- imio.smartweb.core 2.1.0

  - Add the ``@prefect`` REST endpoint on Page, PortalPage and Procedure. It gives
    the editorial content of the page as JSON for the Prefect ETL: metadata
    (minisite, subsite, category, topics, I am) and the sections in the order of
    the page. The endpoint does not use the rendering views and does not call
    external services. It removes the active code from the HTML and does not give
    the URL of a content that the user cannot see.
    [boulch]

  - Update the modification date of a page when an editor hides or shows the
    title of a section, and when a publication in a files section changes. When
    an editor adds a section, reindex the page one time, not two times.
    [boulch]

  - In ``@prefect``, give the data of the contacts of a contact section, as the
    section shows them: only the blocks that the editor made visible. The data
    comes from imio.directory. If imio.directory does not answer, the section
    gets the status "error".
    [boulch]

- imio.smartweb.core 2.0.0

  - Migrate to Plone 6.2.3 : Update import, remove init, remove pkg_resources
    Fix ``sitemap.xml.gz`` on Plone 6.2: plone.app.layout 6 paginates the
    sitemap. Without a ``page`` parameter, the view gives an index of pages. The
    smartweb items (authentic sources included) now go through ``_objects``, so
    the index counts them and each ``?page=N`` gives its part of them.
    [boulch]

  - Remove ``collective.sendinblue`` from dependencies: it has already been
    uninstalled by upgrade step 1073 (core 1.4.13).
    [remdub]

- imio.smartweb.common 1.2.65 (included in 2.0.0)

  - Add ``@vocabulary-translations/<vocabulary_name>`` endpoint.
    It gives the token and the title in fr, nl, de and en of each term of a vocabulary.
    [boulch]

  - WEB-4530 : Load the "JavaScript integration (head)" snippet through
    ``@@get_analytics``, after cookie consent, like the footer one. It was
    rendered in the page head, so trackers pasted there ran before consent.
    [remdub]

- imio.smartweb.common 2.0.0

  - Fix ``@search-filters``: it always gave an empty result on Plone 6.2. Since
    plone.restapi 10, the catalog query adapter removes ``metadata_fields`` from
    the query. Read ``metadata_fields`` before the query is parsed.
    [boulch]

- imio.smartweb.policy 1.2.24 (included in 2.0.0)

  - WEB-4523 : Only Managers can delete a language root folder (LRF) on a multilingual site.
    [boulch]

- WEB-4533 : Plone 6.2.3 migration
  [boulch, bsuttor, remdub]

- Trace less: plone.observability is checked out from a fork until a release names
  the root request span after the HTTP method alone (a path in the name gave
  spanmetrics one series per URL). The image no longer traces ``/ok`` and static
  resources (``++webresource++``, ``++resource++``, ``++plone++``, ``++theme++``) and
  keeps 1 trace in 10 (``OTEL_TRACES_SAMPLER=parentbased_traceidratio``,
  ``OTEL_TRACES_SAMPLER_ARG=0.1``); spanmetrics then count 1 request in 10
  [remdub]


1.5.55 (2026-11-25)
-------------------

- imio.smartweb.policy 1.2.24

    - WEB-4523 : Only Managers can delete a language root folder (LRF) on a multilingual site.
      [boulch]

- imio.smartweb.common 1.2.65

    - Add ``@vocabulary-translations/<vocabulary_name>`` endpoint.
      It gives the token and the title in fr, nl, de and en of each term of a vocabulary.
      [boulch]

    - WEB-4530 : Load the "JavaScript integration (head)" snippet through
      ``@@get_analytics``, after cookie consent, like the footer one. It was
      rendered in the page head, so trackers pasted there ran before consent.
      [remdub]

- imio.smartweb.core 1.4.67

    - Add the ``@prefect`` REST endpoint on Page, PortalPage and Procedure. It gives
      the editorial content of the page as JSON for the Prefect ETL: metadata
      (minisite, subsite, category, topics, I am) and the sections in the order of
      the page. The endpoint does not use the rendering views and does not call
      external services. It removes the active code from the HTML and does not give
      the URL of a content that the user cannot see.
      [boulch]

    - Update the modification date of a page when an editor hides or shows the
      title of a section, and when a publication in a files section changes. When
      an editor adds a section, reindex the page one time, not two times.
      [boulch]

    - In ``@prefect``, give the data of the contacts of a contact section, as the
      section shows them: only the blocks that the editor made visible. The data
      comes from imio.directory. If imio.directory does not answer, the section
      gets the status "error".
      [boulch]

- WEB-3639 : Add ``make test``: build the production image, boot it with Postgres, Solr and
  memcached, and run smoke tests (``IMIO/gha`` ``plone-image-test-notify`` checks plus
  ``tests/test_smartweb.py``). CI runs them on pull requests. Replaces the docker-compose v1
  ``tests/test_starting.py``
  [remdub]


1.5.54 (2026-11-12)
-------------------

- WEB-4531 : Plone security fix 20261110
  [remdub, boulch]

- imio.smartweb.common 1.2.64

    - WEB-4507 : Fix the ``started_zope`` startup subscriber: commit the resource
      registry mtime update, which was never saved, so the ``resourceRegistries``
      ETag changes at each instance restart. Close the ZODB connection it opened,
      which stayed idle in transaction on PostgreSQL for the whole process lifetime.
      [remdub]


1.5.53 (2026-11-01)
-------------------

- imio.smartweb.core 1.4.66

    - Fix the global search on news and directory: ``@search`` with ``_core`` gave
      an error 503 (``KeyError: 'container_uid'``). Since plone.restapi 9.15.7, the
      summary serializer removes the ``metadata_fields`` that are not columns of the
      local catalog. The fields of the authentic sources Solr cores are now declared
      as ``non_metadata_attributes``.
      [boulch]

    - IDBOX-75 : Campaign view : display projects without image (with a placeholder).
      Before, a single project without image made the whole list of projects empty.
      [thomlamb]

    - Fix ``index_taxonomy_labels`` upgrade step (1088 to 1089) on sites whose catalog
      contains entries for missing objects: they are now skipped (with a warning).
      Before, the upgrade failed, so the next step (SVG icons registry record)
      never ran and the Smartweb control panel raised a ``KeyError``.
      [thomlamb]


1.5.52 (2026-10-27)
-------------------

- imio.smartweb.locales 1.1.51

    - Add some translations for smartweb instances
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.4.65

    - Events view : fix the "This weekend" filter. The weekend was Sunday and Monday,
      not Saturday and Sunday. Cause: the filter used the moment.js locale to find the
      end of the week. In French, Dutch and German, the week ends on Sunday (not on
      Saturday as in English), thus the weekend started one day too late.
      The "This week" filter had the same problem: it stopped on the next Monday.
      [boulch]

- imio.smartweb.core 1.4.64

    - Contact sections : a new contact of the directory is in the list of contacts of the edit
      form at once, not after 60 seconds. Before it gets the contacts, the vocabulary asks the
      directory for their generation (``@search_generation``). It keeps the contacts in its cache
      until the generation changes. If the directory does not give the generation, the vocabulary
      keeps the contacts 60 seconds, as before.
      [boulch]

    - Pages with a news section : the ``Last-Modified`` header and the ETag now use the date
      of the most recent news in the authentic source.
      Varnish and browsers then get the new news, also when only anonymous visitors see the page.
      [boulch]

    - Translate the default procedure button label (``Complete this procedure online``) again:
      it was no longer extracted since WEB-4508.
      [boulch]

    - Pages with contact sections : ask the directory for the contacts of the entity of the
      site (``selected_entities``) and always in the same order, so the directory can cache
      the results (requires imio.directory.core with the RAM cache of ``@search``).
      [boulch]

- imio.smartweb.policy 1.2.23

  - WEB-4404 : Ban the pages showing a message when its start or end date is
    reached (``tick_fifteen``), so the message appears / disappears without
    waiting for the cache to expire and browsers don't get a 304.
    [remdub]

- collective.messagesviewlet 1.0b5

  - Fix messages disappearing (or appearing) up to 2 hours too early when the
    server isn't in UTC: the catalog was queried with a naive local "now",
    which the `start`/`end` DateRecurringIndex reads as UTC
    [remdub]
  - `add_message`: default `start` is now computed at call time, in the portal
    timezone, instead of once at import time
    [remdub]

- imio.smarteb.policy 1.2.22

  - WEB-4404 : Add the ``lastBan`` ETag component (imio.smartweb.common) to
    moderateCaching, terseCaching and weakCaching. Adding a message changes the
    pages ETag, so browsers get the new page instead of a 304.
    Requires imio.smartweb.common >= 1.2.63 (upgrade step 1044 to 1045).
    [remdub]

- imio.smartweb.common 1.2.63

  - WEB-4404 : Add a ``lastBan`` ETag component, the time of the site's last
    BAN. A BAN (message, footer, hero banner) now changes the pages ETag, so
    browsers get the new page instead of a 304.
    [remdub]


1.5.51 (2026-10-21)
-------------------

- imio.smartweb.common 1.2.62

  - ODWB : hide the push key in logs (sent url and connection / timeout errors).
    [remdub]

  - WEB-4404 : Send BAN requests to the caching servers after the transaction
    commit. A page requested between the BAN and the commit was cached again
    with the old content (e.g. a message not yet (de)activated).
    [remdub]

  - WEB-4404 : Add a timeout on BAN requests (``BAN_TIMEOUT``, 5 s) so an
    unreachable caching server can't block the save. A failing server is logged
    and the next ones are still banned.
    [remdub]

- imio.smartweb.common 1.2.61

  - ODWB : add ``odwb_send`` to send items by batches (push or delete) and
    return a sending summary (service, total, sent, batches).
    [boulch]

  - Add ``imio.smartweb.common.sso``: ``get_sso_auth_header()`` gives the
    ``Authorization`` header to call another iMio application. It is a Keycloak
    (sso-apps) token, kept in cache until it expires, or a basic auth fallback
    (``SSO_APPS_USER_USERNAME`` / ``SSO_APPS_USER_PASSWORD``) when the SSO config is
    not complete (local development). Also add ``basic_auth_header()``.
  - ODWB : add ``odwb_post`` returning ODWB status code and response text
    (``status_code`` is None when ODWB is unreachable). ``odwb_query`` is unchanged.
    [boulch]

  - Security: restrict ``@find`` endpoint. Only read catalog columns
    or dexterity schema fields: field names given by the client are never called
    anymore (brains acquire from ``portal_catalog``, so any zero-argument method of
    the object or of the catalog could be triggered) and private names (``_*``)
    are ignored or rejected.
    [boulch]

  - @find (type_of_request=catalog): add ``_group_by`` (``ancestor_type`` or
    ``field``) and ``_aggregate`` (``list``, ``count``, ``distinct_count``)
    special parameters to group and aggregate catalog results
    [boulch]

  - Add an AI button below the lead image caption field.
    The button shows only when the caption field is visible (text sections).
    The button sends the image to the new ``@@process-image-metadata`` view.
    The view sends the image to the Omnia ``deduce-metadata`` agent.
    The button writes the title of the result in the caption field.
    [boulch]

  - Add an upgrade step (1044 to 1045) to register the ``ia_image_metadata.js``
    bundle.
    [boulch]

  - Refactor : Add get_image_file function. This function returns the
    image of an object in the format of deduce_metadata.
    [boulch]


1.5.50 (2026-10-20)
-------------------

- imio.smartweb.locales 1.1.50

    - Add some translations for smartweb instances
      [boulch]

    - Update translations
      [boulch]

    - Colophon: rename ``IMIO`` msgid to ``iMio``
      [thomlamb]

- imio.smartweb.core 1.4.63

    - WEB-4495 : Add the labels of taxonomy terms to ``SearchableText``, for all content types.
      A text search now finds an object with the label of its category.
      When a term is renamed, the objects that use it are reindexed.
      [boulch]

    - WEB-4495 : Fix the faceted text search with a filter on a taxonomy created through the web.
      When no value was selected, Solr answered 400 and the faceted showed no results.
      [boulch]

    - WEB-4510 : React views (annuaire, agenda, news) : restore the page title in the browser tab
      when the visitor comes back from an item to the list, instead of keeping the item title.
      [thomlamb]

    - WEB-4501 : Make the annuaire category pills (``taxonomy-Filter``) more discreet and fluid :
      smaller font, and on smartphone a single swipeable row (menus are made ``fixed`` there so
      the row does not clip them).
      [thomlamb]

    - SUP-56752 : Fix the react translation of "à" before a time ("Le ... à ...") : use "um" / "om" / "at"
      instead of "bis" / "tot" / "to", which only apply to a "de ... à ..." range.
      [thomlamb]
    - WEB-4449 : Request ``local_category`` from the directory. Before this change, the directory
      ``@results-filters`` endpoint did not return local categories, and the local
      category filter of the React directory view stayed empty.
      [boulch]

    - WEB-4508 : Show the ``button_ts_label`` label on the procedure button also when the
      procedure uses ``procedure_url``.
      [boulch]

    - WEB-4495 : Override ``IFacetedCatalog`` with ``SmartwebFacetedCatalog`` so a taxonomy created
      through the web no longer breaks faceted search. Such an index is absent from the
      shared Solr schema, and eea.facetednavigation adds it to ``facet.field`` without
      checking, which makes Solr answer 400 and the visitor see an empty result list.
      Only queries Solr actually answers are affected - a taxonomy criterion on its own
      falls back to the portal catalog and is left untouched - so in practice this is the
      taxonomy combined with a text search. For those, the criterion is removed from the
      Solr query and applied on the results instead (capped at 5000 documents), with its
      facet counts rebuilt from the catalog metadata column collective.taxonomy maintains.
      [boulch, remdub]

    - WEB-4495 : Apply the dict form of a taxonomy criterion correctly when the
      taxonomy is filtered in memory. The eea checkbox and multiselect widgets send
      ``{"query": [...], "operator": ...}``. Before this change, no result matched this
      form, and the page was empty. The filter now also obeys the operator: "and" keeps
      only the results that have all the selected values. "and" is the default
      operator of these widgets.
      [boulch]

    - WEB-4495 : Do not remove an unknown taxonomy from a query that contains a
      navigation tree path (for example the "Navigation path" criterion of a
      Collection). collective.solr always sends such a query to the portal catalog,
      and the portal catalog applies the taxonomy correctly.
      [boulch]

    - Add the ``@messages`` endpoint. It gives the activated messages at the site root
      that have no roles and no TAL condition.
      ``@messages`` gives only the messages with ``eguichet_display_message`` checked.
      [boulch]

    - Add a ``imio.smartweb.eguichet_message`` behavior on ``Message`` (+ upgrade step).
      [boulch]

    - SUP-55256 : Request forwarders (directory, events, news): send `@vocabularies` requests to the
      entity of the site. Local categories vocabularies now return values.
      [boulch]

    - WEB-4498 : Add an edit icon on each image of a gallery section. The icon is a link
      to the edit form of the image. Only editors see it.
      [boulch]

    - WEB-4494: Fix auto scroll conflict in react view
      [thomlamb]

- imio.smartweb.policy 1.2.21

  - Close the ZODB connection opened by the `update_iam_folder_links` startup
    subscriber. The leaked connection kept its storage read snapshot open
    (idle in transaction session on PostgreSQL for the whole process lifetime).
    [remdub]

- pas.plugins.kimug 1.9.5

  - Close the ZODB connection opened by the `set_oidc_settings` startup
    subscriber. The leaked connection kept its storage read snapshot open, which
    blocked the `ALTER TABLE object_state` of plone.pgcatalog on zodb-pgjsonb
    (lock timeout), so the first commit failed with
    `column "path" of relation "object_state" does not exist`.
    [remdub]

- pas.plugins.kimug 1.9.4

  - Use a lightweight endpoint for realm_exists method
    [remdub]

- pas.plugins.kimug 1.9.3

  - Fix OIDC login crash when a Keycloak group name collides with an
    existing Plone user id (e.g. the `imio` IdP-link alias): skip the unmappable
    group instead of dereferencing `None` in `_create_update_groups`.
    [remdub]

- pas.plugins.kimug 1.9.2

  - Handle quoted list elements in puppet-rendered group env vars.
    (erb templates returns us quoted list elements)
    [remdub]

- pas.plugins.kimug 1.9.1

  - Remove deprecated `keycloak_redirect_uris` from the required env vars checked
    by `varenvs_exist` (dead since 1.3.0, code purged in 1.4.0).
    [remdub]

- pas.plugins.kimug 1.9.0

  - Make the install-time user migration app-agnostic, driven by the
    `application_id` environment variable.
    [remdub]


1.5.49 (2026-10-04)
-------------------

- imio.smartweb.locales 1.4.49

    - Add translations for portal_actions ticketing
      [boulch]

    - Update translations
      [boulch]


1.5.48 (2026-09-28)
-------------------

- imio.smartweb.core 1.4.62

    - Add the ``@@text_align_container_false`` view. Use this view one time only.
      It sets ``text_align_container`` to ``False`` on all ``imio.smartweb.Page``
      and ``imio.smartweb.Procedure`` items. It does not change the sections.
      Remove previous one shot align_section_to_text view.
      [boulch]

- imio.smartweb.locales 1.4.48

   - Add translations for portal_actions ticketing
     [boulch]

- collective.big.bang 1.2.2

    - Fix upgrade-steps script (and expansion.started) raising TypeError: ('Not enough context information 
      to get parent', None) on upgrade steps that touch local utilities. The site was never registered via 
      zope.component.hooks.setSite() before running upgrade steps, unlike create_plone_site. 
      [bsuttor]


1.5.47 (2026-09-14)
-------------------

- imio.smartweb.core 1.4.61

    - Add a one shot ``@@align_section_to_text`` view setting ``text_align_container``
      on every ``imio.smartweb.Page`` and ``imio.smartweb.Procedure``, and aligning all
      their sections on the text container (``imio.smartweb.SectionText`` excluded, it
      has its own alignment field).
      [boulch]

    - SUP-55591 : News video embed : resolve the Vimeo embed URL through the oEmbed API instead of guessing
      it from the URL shape, so live events and unlisted videos are embedded correctly
      [boulch, remdub]

    - Add important to margin for align text section to prevent bad custom theme
      [thomlamb]


1.5.46 (2026-09-09)
-------------------

- imio.smartweb.core 1.4.60

    - CITIBDC-659: Override languageselector.pt to add bootstrap class for dropdown menu
      [thomlamb]

    - Fix section-text container max with
      [thomlamb]

    - Add upgrade step to set col-sm-12 default class
      [thomlamb]

    - WEB-4469: Add new feature to align section with text.
      [thomlamb]

    - WIP: WEB-4044: Add feature poc to inline edit text.
      [thomlamb]

    - SUP-55141 : Directory detail map : same fix for the annuaire. No authentic source change
      needed there, ``imio.directory`` keeps the coordinates on a UID query
      [boulch]

    - SUP-55141 : Agenda detail map : center it on the event instead of Brussels when the event
      page is reached directly. Needs ``imio.events.core`` >= 1.2.57, which stops blanking
      ``geolocation`` on a UID query
      [boulch]

    - WEB-4484 : Show ``imio.smartweb.CampaignView`` in the navigation menu: the ideabox
      profile now adds it to ``plone.displayed_types`` (removed again by
      ``ideabox_uninstall``), with an upgrade step for existing ideabox sites.
      [boulch]

- imio.smartweb.common 1.2.60

    - WEBBDC-2790 : Move the remote directory contact vocabulary, the ``Choice``/ajax-select
      converter, the two proxy views (``@@directory_contact_info`` and
      ``@@directory_entities_info``) and the contact autofill script here from
      ``imio.events.core``, so both ``imio.events.core`` and ``imio.news.core`` can share
      them. ``get_directory_url()`` is now used by every caller, so the
      ``imio.smartweb.common.directory_url`` registry override is honoured consistently.
      [boulch]

    - WEB-4485 : Restore the ``plone.content_css`` purge lost in 1.2.29, which let the
      TinyMCE ``importcss`` plugin re-add the barceloneta ``.highlight-inline`` and
      ``p.highlight-paragraph`` styles to the Formats menu.
      [boulch]

- imio.smartweb.locales 1.1.47

    - Add translations for section alignment (fr/nl/de)
    [thomlamb]


1.5.45 (2026-09-02)
-------------------

- imio.smartweb.core 1.4.59

    - Add a one shot ``@@migrate_page_category`` view moving the ``page_category``
      sub terms of the Liège site to the ``avisenquetes`` / ``reglements``
      taxonomies, and falling back on the parent root term for ``page_category``.
      Sub terms without equivalent are left untouched.
      [boulch]

    - WEB-4472: fix missing arrow in back annuaire button
      [thomlamb] 

    - Add ?v=<version package> to react url to prevent bad caching
      [thomlamb] 


1.5.44 (2026-08-24)
-------------------

- imio.smartweb.locales 1.1.46

    - Add some translations for smartweb instances
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.4.58

    - Fix moment.js locale (fr/nl/de) never applying to relative dates
      [thomlamb]

    - WEB-4461 : Activate the ``imio.smartweb.save_and_publish`` behavior (defined in
      ``imio.smartweb.common``)
      [boulch]

    - Scope the agenda to the dates the view shows in every consumer, not just in
      the React front: ``BaseEventsEndpoint`` falls back to the view's own scope
      (past when ``only_past_events`` is set, upcoming otherwise) when the caller
      sends no ``event_dates`` filter. The sitemap sent none and listed every event
      ever published, oldest first. ``seo_html``'s own copy of the rule, hardcoded
      to upcoming events, is dropped.
      [boulch]

    - Add a control-panel setting (Smartweb site admin) to configure, per authentic
      source, whether it appears in the sitemap and how many items are listed
      (max 1000). Applies to the HTML and XML sitemaps. Defaults: 50 for the agenda
      and the news, 200 for the directory. The ordering is not configurable:
      upcoming events, most recent news, most recently modified contacts.
      [boulch]

    - Fetch the remote items of a sitemap source page by page (100 at a time) with
      a time budget, instead of one request for the whole cap: a large ``@search``
      exceeded the endpoint's 20 s timeout, and ``get_json`` returning ``None``
      dropped the source from the sitemap altogether. Partial results are now kept.
      [boulch]

    - Make the ``seo_html`` fallback of the directory, agenda and news views
      crawlable: its link list sat in a ``<noscript>`` under a
      ``window.location.href`` redirect, so Googlebot only ever saw the redirect.
      The redirect is gone, the list is rendered plainly and the page keeps its
      ``X-Robots-Tag: noindex, follow``. Its entry point is declared in
      ``sitemap.xml`` only, no longer in the HTML sitemap where a visitor clicking
      it landed on the fallback instead of the React listing. The six
      ``... : SEO Links`` msgids become one per source: ``All contacts`` /
      ``All events`` / ``All news``.
      [boulch]

    - Align the ``rel="prev"`` / ``rel="next"`` links of ``seo_html`` with the batch
      the page actually lists: they fell back to a hardcoded ``b_size`` of 10, so
      crawlers walked a 100-item page in 10-item steps.
      [boulch]

    - Reserve the "Delete taxonomy" action of the taxonomy control panel to the
      Manager role. Site Administrators can still add and edit taxonomies.
      [boulch]

    - Answer 404 when a news or agenda item page points to a remote
      item that no longer exists at the authentic source. ``NewsViewView.news`` and
      ``EventsViewView.event`` formatted the item without checking that it had been
      found, and the resulting AttributeError surfaced as a server error. Only
      requests sent without a referer take that path, so the error was mostly
      served to crawlers following a stale sitemap entry or an indexed URL.
      ``direct_access`` is now memoized, so that testing the item before rendering
      does not query the authentic source a second time.
      [boulch]

    - Guard ``BaseRestView.direct_access`` for a view with no authentic source
      (campaign view): it would raise UnboundLocalError while building the remote
      URL. Latent so far, since only the directory, news and agenda templates read
      that property; the item check added above made it reachable.
      [boulch]

    - Add timeouts to HTTP calls that had none.
      The Cirkwi view now degrades to a 504 in place of the widget instead of
      failing the whole page.
      [boulch]

    - Never write to the ZODB while rendering a remote section for an anonymous
      visitor: the modification date is only refreshed for authenticated users.
      [boulch]

- imio.smartweb.common 1.2.59

    - WEB-4461 : Add a "Save and publish" button on the add and edit forms, enabled per content
      type through the new ``imio.smartweb.save_and_publish`` behavior. The button is
      only offered to users who may actually publish: on the add form the workflow
      guard is checked against the container, so an editor without the publication
      permission never sees the button
      [boulch]


1.5.43 (2026-08-11)
-------------------

- imio.omnia.core 1.2

    - Set Plone as the default SITE_ID when not defined
      [boulch]

- imio.smartweb.common 1.2.58

    - Remove the ``TokenAuthCoreAPIService`` adapter (WEB-4373 workaround): since
      imio.omnia.core 1.0 (OIA-241) the Omnia Core API authenticates itself with a
      Keycloak SSO-Apps token, and authlib overwrites the ``Authorization`` header
      we injected, so the adapter only spent an extra ``imio.helpers.ws``
      token round-trip per request. Drops the ``imio.helpers`` dependency and
      requires ``imio.omnia.core >= 1.0``.
      [boulch]

    - Cache (per language) the remote directory entities vocabulary for 300s
      Memoize the German topics and iam vocabularies
      [boulch]

    - Fix registry export (control panel / GenericSetup) crashing with
      ``TypeError: Argument must be bytes or unicode, got 'NoneType'`` on
      interface-aware records without a fieldName (e.g. ``smartweb.icon.*``)
      [boulch]

- imio.smartweb.locales 1.1.42 => 1.1.45

    - Add some translations for smartweb instances
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.4.57

    - WEB-4463 : Allow adding imio.smartweb.SectionTimestampedPublications in imio.smartweb.Procedure
      [boulch]

    - WEB-4154 : Add description on imio.smartweb.SectionText to warn that this title will not be displayed to the citizen
      [boulch]

- imio.smartweb.policy 1.2.20

    - move message viewlet above banner.
      [thomlamb]

- imio.smartweb.core 1.4.56

    - Fix test isolation for RemoteDirectoryEntities vocabulary
      [thomlamb]

    - WEB-4345: move message viewlet under main nav and improve style
      [thomlamb]

    - WEB-4445: move focus to search field in search modale
      [thomlamb]

    - SUP-52910 Update react translation
      [thomlamb]

- imio.omnia.core 1.1

    - Fix an instance startup crash loop: when every mapped environment variable already matched the registry, 
      sync_env_to_registry left the connection joined to a transaction (silencing the fingerpointing audit log writes to the registry unconditionally) 
      and ConnectionStateError aborted Zope startup.
      [duchenean]

- imio.omnia.core 1.0

    - DELIBE-289: Add configurable API timeout.
      [duchenean]

    - OIA-241: Authenticate outbound Omnia API calls with Keycloak SSO-Apps OAuth 2.0 (ROPC / client credentials via authlib), 
      configurable in the control panel, with credentials supplied by the cross-application SSO_APPS_* environment variables. 
      OAuth 2.0 is the default scheme for both the Omnia Core API and the OpenAI gateway.
      [duchenean]

    - DELIBE-322: Replace httpx with httpx2 (maintained pydantic fork).
      [duchenean]
    
    - Removed the unused Vite/React scaffold from browser/resources.
      [duchenean]


- imio.smartweb.core 1.4.55

    - Migration : replace webpack by vite for React view
      [thomlamb]

    - Refactore React class
      [thomlamb]

- Add make dev and make build in Makefile to launch dev vite server and build react
  [thomlamb]


1.5.42 (2026-07-26)
-------------------

- imio.smartweb.core 1.4.54

    - Add missing translations for React view
      [thomlamb]

    - Fix "AttributeError" when embedding a removed/unavailable video: guard
      against "None" oembed responses in the YouTube/Vimeo accessibility overrides
      so the video section degrades gracefully instead of crashing.
      [boulch]

    - WEB-4422: Make the events request-forwarder return the same listing as the
      site: for events listings it delegates to the default events view
      (``smartweb.default_events_view``), reusing its query (agenda cascade, event
      types, metadata fields) and response processing, defaults to upcoming events,
      and forwards the caller's Bearer token to the authentic source.
      [boulch]

    - SUP-53979: Fix contact map showing all markers on the contact detail view
      [thomlamb]

    - Refactor : Move imio.smartweb.vocabulary.ContactBlocks from imio.smartweb.core to imio.smartweb.common 
      (usefull for linked contact in auth sources)
      [boulch]

    - WEB-4422: Restore ``smartweb_url`` on each item of forwarded listing/search
      responses (regression since the request-forwarder refactoring).
      [boulch]

- imio.smartweb.common 1.2.57

    - Refactor : Move imio.smartweb.vocabulary.ContactBlocks from imio.smartweb.core to imio.smartweb.common (usefull for linked contact in auth sources)
      [boulch]

    - SUP-53555 : Use schema.TextLine (with validator) instead of schema.Int for zipcode field to avoid an awkward space (ex : 5 300 when editing the field) + upgrade steps
      [boulch]


1.5.41 (2026-07-07)
-------------------

- imio.smartweb.policy 1.2.19

    - update to Plone 6.1.5 and buidlout 5-x versions
      [bouch]

    - OIA-106 : Install and use imio.omnia.tinymce
      [boulch]

- imio.smartweb.core 1.4.53

    - update to Plone 6.1.5 and buidlout 5-x versions
      [bouch]

    - OIA-106 : Reuse IA categorization views/forms from imio.smartweb.common and
      remove redundant code in ``browser/ia``.
      [boulch]

    - Changer Event content title  for sponsors and partners
      [thomlamb]

- imio.smartweb.common 1.2.56

    - update to Plone 6.1.5 and buidlout 5-x versions
      [bouch]

    - OIA-106: Remove the legacy IA TinyMCE plugins SELECTIVELY in the 1039->1040
      upgrade (Python handler) instead of purging the whole ``plone.custom_plugins``
      list, so plugins appended by other add-ons (e.g. ``omnia`` from
      imio.omnia.tinymce) are preserved regardless of upgrade ordering.
      [boulch]

    - OIA-106 : Remove the IA tools from TinyMCE (custom plugins, IA menu and toolbar button),
      unregister the ``tinymce.js`` resource and drop the now-unused JS files.
      Upgrade step 1039 -> 1040.
      [boulch]

    - OIA-106 : Get the IA service URL and authentication from ``imio.omnia.core``
      (``IOmniaCoreAPIService`` adapter) instead of the local ``IPA_URL`` /
      ``APPLICATION_ID`` / ``PROJECT_ID`` constants, which are removed from
      ``config.py``. Impacts the suggested titles / categorization views and the
      categorization widget.
      [boulch]

    - OIA-106 : Pre-fill the ``imio.omnia.core`` control panel fields
      ``application_id`` and ``organization_id`` from the legacy ``application_id``
      and ``PROJECT_ID`` env vars (on install and via upgrade step 1040 -> 1041),
      unless already set.
      [boulch]

    - OIA-106 : Set the ``imio.omnia.core`` control panel default settings
      (``core_api_url`` and ``enable_proxy``) on install and via upgrade step
      1041 -> 1042. Configuration moved from ``imio.smartweb.policy``.
      [boulch]

- Update to Plone 6.1.5 and buidlout 5-x versions.
  [bsuttor]


1.5.40-quick (2026-06-23)
-------------------------

- Security fixes in plone.app.contenttypes, plone.app.dexterity, plone.app.event,
  plone.app.portlets, RestrictedPython, plone.app.textfield, plone.restapi
  [remdub]


1.5.39 (2026-06-23)
-------------------

- KEYC-77: Remove pas.plugins.imio from dependencies
  [remdub]

- imio.smartweb.common 1.2.55

    - Resolve the directory base URL for the remote entities vocabulary from the
      ``imio.smartweb.common.directory_url`` registry record (falls back to the
      ``DIRECTORY_URL`` env var / default).
      [boulch]

    - Reduce ``@search`` ``b_size`` to 3000.
      [boulch]

- imio.smartweb.core 1.4.52

    - WEB-4448 : Get SSO-APPS credentials instead of authentic
      [boulch, remdub]

    - Move ``imio.smartweb.vocabulary.RemoteDirectoryEntities`` vocabulary to imio.smartweb.common (1.2.55)
      [boulch]

- pas.plugins.kimug 1.8.0

    - WEB-4448 : Add Kimug Authenticated Users role and grant it to plugin-created users
      (new users on creation, existing users via the 1006→1007 upgrade step).
      [boulch, remdub]

- pas.plugins.kimug 1.7.2

    - Add reviewer roles to sso-apps users
      [remdub]

- pas.plugins.kimug 1.7.1

    - Send an explicit `User-Agent` header when fetching Keycloak's JWKS: PyJWT's
      `PyJWKClient` defaults to `Python-urllib/<ver>`, which the production Keycloak
      WAF rejects with `403 Forbidden`, breaking Bearer-token verification. Each
      JWKS client is now built with `User-Agent: pas.plugins.kimug`.
      [bsuttor]


1.5.38 (2026-06-17)
-------------------

- imio.smartweb.core 1.4.51

    - Add post-migration view to move inline images out of SectionText rich text into a SectionGallery
      [boulch]

    - WEB-4434 : Add more class for improved sub-menu et move arian menu position
      [thomlamb]

    - fix(rest): avoid HTTP 500 on directory contact "view" pages when the remote @search by UID returns no items (stale/deleted contact UID hit directly by a crawler or shared link). DirectoryViewView.contact now returns None instead of raising AttributeError (masked as LocationError), and the SEO fallback block is only rendered when a contact is present.
      [boulch]

- imio.smartweb.core 1.4.50

    - WEB-4442 : imio.smartweb.SectionCollection : Increase maximum number of batches to display to 20
      [boulch]

- pas.plugins.kimug 1.7.0

    - Remove pas.plugins.imio and authentic plugin
      [remdub]

    - Restrict the SSO-apps user sync to members of an organisation-specific municipality group: `get_keycloak_users_from_oidc_sso_apps` now only imports access-group members that also belong to one of the groups listed in the `SSO_APPS_MUNICIPALITY_GROUPS` environment variable (e.g. `[pl_belleville_ac]`). When the variable is unset, all access-group members are imported as before. 
      [remdub]

    - Browser view (with run and dry-run buttons in the control panel) and thin `scripts/set_sso_apps_permissions.py` runscript to set roles on authentic sources from sso apps. 
      [remdub]

    - Fix sticky `403 Forbidden` on token authentication: the JWKS signing-key client was a single class-level cache shared by both the `oidc` and `sso-apps` realms. A request would receive a client built for the other realm, whose `kid` is never in the cached keyset, forcing a live JWKS refetch on essentially every request. That fetch storm could trip the Keycloak proxy's rate-limiter into returning 403, and PyJWT clearing its keyset cache on each failed fetch kept it failing until a restart. JWKS clients are now cached per realm. 
      [remdub]

    - Add a per-realm JWKS failure backoff: after a failed signing-key fetch, further fetches for that realm are skipped for a short cooldown, so a transient 403 from the Keycloak proxy can no longer become a self-sustaining retry storm. Authentication for the realm recovers automatically once the endpoint is healthy again, without a restart.
      [remdub]

- pas.plugins.kimug 1.6.3

    - Fix auto-created SSO users having no email or name: `_ensure_user_exists` was reading Keycloak Admin-API field names (`username`, `firstName`, `lastName`, `id`) from the JWT, but tokens carry OIDC claim names (`preferred_username`, `given_name`, `family_name`, `sub`). User properties are now populated from the correct claims, and the `{username}@kimug.be` fallback works again.
      [remdub]

- pas.plugins.kimug 1.6.2

    - Don't crash startup when the `pas.plugins.kimug.log` registry record is missing on a not-yet-upgraded site. The `set_oidc_settings` subscriber now skips writing the record when it isn't registered, instead of raising `InvalidParameterError` and preventing the instance from booting.
      [remdub]


1.5.37 (2026-06-08)
-------------------

- imio.smartweb.core 1.4.49

    - feat(rest): add /ok health-check shortcut on @directory/events/news_request_forwarder endpoints (returns local {"status": "ok"} without forwarding to authentic source)
      [bsuttor]

- imio.smartweb.core 1.4.48

    - WEB-4437 : Make faceted collections batch size respect collection's item_count field
      [boulch]

    - Remove fixing image dimensions detection (width/height=-1) during (LIEGE) migration imports To be reimplemented for future migrations
      [boulch]

    - WEB-4427 : Fix a bug when whole_day for only 1 day
      [boulch]

- pas.plugins.kimug 1.6.1

    - Make the `oidc` plugin handle the interactive login challenge instead of `oidc_sso_apps`. The `oidc_sso_apps` plugin is now removed from `IChallengePlugin` (it only validates Bearer tokens), and upgrade step 1004→1005 fixes already-installed sites.
      [remdub]

- pas.plugins.kimug 1.6.0

    - Refactor the control panel so SSO applications (apps) settings can be configured easily.
      [remdub]

    - Fix control panel action buttons (update OIDC settings, sync Keycloak users) being blocked by plone.protect CSRF protection, which aborted the transaction and redirected to the "Confirming User Action" page. The buttons now include a valid `_authenticator` token.
      [remdub]

- pas.plugins.kimug 1.5.5

    - When creating a new user from an `oidc_sso_apps` token, missing `email` is defaulted to `{username}@kimug.be` and missing `firstName`/`lastName` are defaulted to `{username}` / `"sso-apps"`.
      [remdub]

    - `_decode_token` for `oidc_sso_apps` now reads the JWT audience from `SSO_APPS_AUDIENCE` env var, falling back to `SSO_APPS_CLIENT_ID` and then `"imio-apps-plone"`.
    [remdub]


1.5.36 (2026-06-04)
-------------------

- imio.smartweb.core 1.4.47

    - Add view to fix some (fr) urls after migration
      [boulch]

- pas.plugins.kimug 1.5.4

    - Set log level to info for pas.plugins.kimug logger
      [remdub]

- pas.plugins.kimug 1.5.3

    - Add ``is_log_active`` utility function to check if plugin logging is enabled via the registry.
      [remdub]


1.5.35 (2026-06-03)
-------------------

- imio.smartweb.common 1.2.54

    - CITIBDC-585: Register topics as a Collection criterion
      [boulch]

- imio.smartweb.common 1.2.53

    - WEB-4423 : Use RateLimiter in geocode_object to respect Nominatim's 1 req/s policy and catch GeocoderRateLimited so bulk imports are not aborted on 429.
      [remdub]

- pas.plugins.kimug 1.5.2

    - ``get_keycloak_users_from_oidc_sso_apps`` now includes SSO apps users that are
      missing optional fields: missing email is filled as ``{username}@kimug.be``;
      missing first and last name are filled as the username and ``sso-apps`` respectively.
      [remdub]

- pas.plugins.kimug 1.5.1

    - Add upgrade step (1002→1003) that registers the `oidc_sso_apps` plugin, applies OIDC settings, and syncs SSO Apps users from Keycloak into Plone on existing instances.
      [remdub]

- pas.plugins.kimug 1.5.0

    - Add SSO apps authentication via a second PAS plugin (``oidc_sso_apps``) backed by a dedicated
      ``sso-apps`` Keycloak realm. Bearer tokens are routed to the correct plugin by inspecting the
      ``iss`` claim; Plone users are created automatically on first access. A sync view
      (``/keycloak_sso_apps_users``) lets administrators bulk-import SSO app users. Configure via
      ``SSO_APPS_CLIENT_ID``, ``SSO_APPS_CLIENT_SECRET``, ``SSO_APPS_URL``, ``SSO_APPS_ACCESS_GROUP``.
      [remdub]

    - Security: Kimug bearer-token authentication now verifies JWT signatures against the Keycloak
      realm's JWKS with RS256, and checks ``iss``, ``aud``, ``exp``, ``iat``. Previously
      ``jwt.decode(..., options={"verify_signature": False})`` accepted any JWT — including
      attacker-forged tokens — allowing account takeover. ``_decode_token`` now returns ``None`` on
      any verification failure. Configure ``keycloak_url``, ``keycloak_realm``,
      ``keycloak_issuer`` and ``keycloak_audience`` via environment variables.
      [bsuttor]


1.5.34 (2026-05-29)
-------------------

- imio.smartweb.core 1.4.46

    - Fix : Preserve folder image when moving single page out of folder
      [boulch]

    - Add view to report complete/incomplete SectionSelections after migration
      [boulch]

    - Add dump_site_catalog view to export the site tree as streaming JSON
      [boulch]

    - Add post-migration view to reindex related_quickaccess
      [boulch]

    - Fix image blob cloning in migration import
      [boulch]

- pas.plugins.oidc 2.0.0+imio2

    - WEB-4365: Add french translation
      [remdub]

- imio.smartweb.policy 1.2.18

    - CITI-15 : Add upgrade step to clean TS api URL in registry to keep only base URL.
      [remdub]

- imio.smartweb.core 1.4.45

    - WEB-4418: Filter search results by published state for contacts, events and news in smartweb-search webcomponent
      [remdub]

    - Fix IndexError on EventsView/NewsView/DirectoryView when direct_access UUID points to a missing or unpublished item: return None instead of crashing the page render
      [boulch]

    - WEB-4414: Fix ProcedureViewlet crashing when procedure_ts token is no longer in vocabulary
      [remdub]


1.5.33 (2026-05-04)
-------------------

- WEB-4414 : Add ``scripts/clean_jsons_annotations.py`` to remove accumulated debug JSONS annotations from contact/events/news/publications sections.
  [remdub]


1.5.32 (2026-04-28)
-------------------

- imio.smartweb.core 1.4.44

    - SUP-52828 : Normalize naive start/end dates to Europe/Brussels timezone for event creation
      [boulch]

    - WEB-4422: Refactoring, remove some useless method, adapt tests
      [boulch]


1.5.31 (2026-04-27)
-------------------

- imio.smartweb.core 1.4.43

    - WEB-4422: Add smartweb_url to POST response so IA.Citizen can redirect after content creation
      [boulch]


1.5.30 (2026-04-22)
-------------------

- imio.smartweb.common 1.2.52

    - Add timeouts for requests
      [boulch]

    - Add _has_children_of_type filter to search_from_json
      [boulch]

    - Use WEBSITE_HOSTNAME env var as Host header for BAN requests, falling back to portal.absolute_url() netloc.
      Adapt tests accordingly.
      [remdub]

- imio.smartweb.core 1.4.42

    - SUP-52025 : Ensure we retrieve all imio.news.NewsFolder from entity
      [boulch]

- imio.smartweb.common 1.2.51

    - WEB-4404 : Fix ``ban_physicalpath``: fall back to ``HTTP_HOST`` when ``X-Forwarded-Host``
      is absent (direct Varnish → Plone topology). Add tests for ``caching.py``.
      [rdubois]


1.5.29-quick (2026-04-15)
-------------------------

- imio.smartweb.core 1.4.41

    - Fixed a bug where section text lead image in SVG format failed to display. The issue occurred because the system searched for a specific image scale that is not generated for SVG files.
      [thomlamb]


1.5.28 (2026-04-13)
-------------------

- imio.smartweb.policy 1.2.17

    - WEB-4352 : Switch portal timezone from UTC to Europe/Brussels, available timezones to Europe/Brussels and first weekday to monday
      [boulch]

    - Migrate to Plone 6.1.4
      [boulch]

- imio.smartweb.core 1.4.40

    - Add possibility to set a custom scale for section text lead image
      [thomlamb]

    - Add possibility to set center title in page
      [thomlamb]

    - WEB-4353 : Align React view with Europe/Brussels timezone for agenda
      [boulch]

- imio.smartweb.common 1.2.50

    - WEB-4367 : Add avif to allowed image types
      [thomlamb]

- imio.smartweb.locales 1.1.42

    - Update translation for sections text scale
      [thomlamb]


1.5.27 (2026-04-07)
-------------------

- imio.smartweb.core 1.4.39

    - SUP-52025 : Ensure we retrieve all imio.news.NewsFolder from entity
      [boulch]

- pas.plugins.kimug 1.4.3

    - DEVOPS-339 : Fix ConflictError when multiple Zope instances start simultaneously and commit OIDC settings
      [remdub]

- imio.smartweb.common 1.2.49

    - OIA-109 : OMNIA : Add custom logo for TinyMCE IA Accessible button
      [thomlamb]

- imio.smartweb.common 1.2.48

    - WEB-3859 :  "Instance-level cached" statics vocabularies
      [boulch]

    - Migrate to Plone 6.1.4
      [boulch]

    - OIA-109 : OMNIA : Improve handling of "Not enough content to categorize" message for imio.directory.Contact
      [boulch]

- imio.smartweb.common 1.2.47

    - OIA-109 : OMNIA : Add some fields to check to be able to "CategorizeContent" with imio.directory.Contact
      [boulch]

- imio.smartweb.core 1.4.38

    - Add custom scale for section text
      [thomlamb]


1.5.26 (2026-03-18)
-------------------

- imio.smartweb.core 1.4.37

    - GISR-19 : Forward Authorization header from original request when forwarding requests to authentic sources - again
      [remdub]

- imio.smartweb.core 1.4.36

    - GISR-19 : Forward Authorization header from original request when forwarding requests to authentic sources
      [remdub]


1.5.25-quick (2026-03-17)
-------------------------

- imio.smartweb.core 1.4.35

    - GISR-19 : Remove wca_token from query parameters when forwarding requests to authentic sources
      [remdub]


1.5.24 (2026-03-16)
-------------------

- imio.smartweb.core 1.4.34

    - WEB-4366 : Refactor caching with more specialized endpoints to avoid incorrect/random? entity/newsfolders retrieval from cache
      [boulch]

    - Fix React add button position and style
      [thomlamb]

    - WEB-4371 : Fix issue with ogptags viewlet
      [boulch]

    - Migrate to Plone 6.1.4
      [boulch]

- imio.smartweb.common 1.2.46

    - WEB-4373 : Send JWT Bearer token in all Omnia/IPA API requests
      [remdub]

    - OIA-118 : Consuming the make_accessible endpoint in TinyMCE
      [boulch]

    - WEB-4366 : Add entity_uid to ignored params for search-filters endpoint to avoid catalog warning
      [boulch]

    - CITIBDC-507 : Don't send data to ODWB when in preprod environment
      [remdub]

- Upgrade buildout to Plone 6.1.4
  [boulch]

- imio.smartweb.locales 1.1.41

    - Add/update some translations for section warning
      [thomlamb]


1.5.23 (2026-03-10)
-------------------

- imio.smartweb.core 1.4.33

    - Improve search modale for mobile
      [thomlamb]

    - CITIBDC-461 : Creating a template to have better view on the move_single_page view
      [boulch]

- imio.smartweb.core 1.4.32

    - CITIBDC-461 : Flatten folders containing a single page when it is set as the default view
      [boulch]

    - Adding an interface to indicate that we are in a migration context
      [boulch]

    - WEB-3495 : Improve minisite logo accessibility label
      [thomlamb]


1.5.22-quick (2026-02-24)
-------------------------

- imio.smartweb.core 1.4.31

    - UNDO RAM caching to @search endpoint - too many side effects
      [boulch]


1.5.21 (2026-02-23)
-------------------

- imio.smartweb.core 1.4.30

    - Fix i18n for back to main site link in minisite header
      [thomlamb]

    - WEB-4366 : Fix incorrect/random? entity retrieval from cache and add warning message
      [boulch]

- imio.smartweb.locales 1.1.40

    - Add/update some translations for minisite link
      [thomlamb]

- Add CLAUDE.md
  [thomlamb]

- imio.smartweb.core 1.4.29

    - Fix edit menu style and name
      [thomlamb]

- imio.smartweb.locales 1.1.39

    - Add/update some translations for edit menu and sticky menu choice
      [thomlamb]

- imio.smartweb.core 1.4.28

    - Add icon to section edit bar and improve section edit style
      [thomlamb]

- imio.smartweb.locales 1.1.38

    - Add/update some translations for edit menu
      [thomlamb]

    - Update translations
      [thomlamb]


1.5.20 (2026-02-08)
-------------------

- imio.smartweb.policy 1.2.16

    - WEB-4308 : Update (default) accessibilty text
      [boulch]

- imio.smartweb.core 1.4.27

    - CITIBDC-510 : Better collection portal_types attributes Filtrering + update cateogies labels (naming clearer)
      [boulch]


1.5.19 (2026-02-03)
-------------------

- imio.smartweb.core 1.4.26

    - Fix sticky menu transition issue
      [thomlamb]

- imio.smartweb.locales 1.1.37

    - Add/update some translations for sticky menu choice and ia categorization
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.common 1.2.44

    - Change french text to (default) english
      [boulch]

- imio.smartweb.core 1.4.25

    - Add sticky menu option to control panel and js/css
      [thomlamb]


1.5.18 (2026-01-21)
-------------------

- imio.smartweb.common 1.2.43

    - OIA-109 : Refactor "CategorizeContent" feature from imio.smartweb.core to imio.smartweb.common
      [boulch]

    - OIA-109 : Refactor "suggested titles" feature from imio.smartweb.core to imio.smartweb.common
      Use it as a behavior <element value="imio.smartweb.ia.titles"/> (instead of plone.basic)
      [boulch]

- imio.smartweb.common 1.2.42

    - Add a new type of request in @find endpoint
      [boulch]

- imio.smartweb.core 1.4.24

    - OIA-109 : Refactor "CategorizeContent" feature from imio.smartweb.core to imio.smartweb.common
      [boulch]

    - WEB-4338 : 1. Fix specfic events/news/publications staying in choice field in edit mode
      [boulch]

- imio.smartweb.policy 1.2.15

  - WEB-4332 (fix) : Use WEBSITE_HOSTNAME instead of HOSTNAME_HOST to update i-am folder links on startup
    [remdub]


1.5.17 (2026-01-13)
-------------------

- imio.smartweb.policy 1.2.14

    - WEB-4332 : Update i-am folder links on startup when the environment variable HOSTNAME_HOST changes
      [remdub]

- imio.smartweb.locales 1.1.36

    - SUP-49098 : correct spelling "de" translation
      [boulch]


1.5.16 (2025-12-23)
-------------------

- imio.smartweb.core 1.4.23

    - Improve migration from cpskin.core (Plone4) to smartweb (Plone6)
      [boulch]


1.5.15 (2025-12-10)
-------------------

- pas.plugins.kimug 1.4.2

  - Set administrator role for users in group iA.Smartweb-admin with an imio address.
    [bsuttor]


1.5.14-quick (2025-12-09)
-------------------------

- imio.smartweb.core 1.4.22

    - WEB-4334 : IPA : Fix error when new page is created.
      [thomlamb]


1.5.13 (2025-12-08)
-------------------

- imio.smartweb.core 1.4.21

    - WEB-4336 : Remove hop-by-hop headers and content-encoding when forwarding requests to authentic sources 
      [remdub]


1.5.12 (2025-12-07)
-------------------

- imio.smartweb.core 1.4.20

    - WEB-4334 : IPA : Disable IA categorization button if section text is empty or missing to prevent errors
      [thomlamb]

- imio.smartweb.locales 1.1.35

    - Add some new (fr, de, nl) translations (i.a.)
      [thomlamb]


1.5.11 (2025-11-30)
-------------------

- imio.smartweb.core 1.4.19

    - IAK-77 : IPA : Fix ia categorize if section text is empty
      [thomlamb]

    - IAK-77 : IPA : Add ia omnia icon and styles
      [thomlamb]

    - IAK-77 : IPA : Add new header to js queries (html_snippet_widget.pt)
      [boulch]

    - IAK-77 : IPA : Add new header to queries + some Refactoring
      [boulch]

- imio.smartweb.core 1.4.18

    - IPA : endpoints, categorization helping, titles proposal generation
      [boulch]

    - IPA : Add new bundle to manage I.A. js
      [boulch]

- imio.smartweb.common 1.2.41

    - IAK-77 : IPA : Change icon with omnia set
      [thomlamb]

    - IAK-77 : IPA : Add new header to queries + some Refactoring
      [boulch]

    - IAK-77 : IPA : Add IA buttons to TinyMCE + fix payload
      [boulch]

- pas.plugins.kimug 1.4.1

    - WEB-4331 : Set Allowed Groups with environment variable
      [remdub]

- imio.smartweb.locales 1.1.34

    - Add some new (fr, de, nl) translations (i.a.)
      [boulch]

    - Update translations
      [boulch]

    - WEB-4323: Add translations for warning message when a content could not be geocoded
      [remdub]

    - Add some new translations (seo pages)
      [boulch]

    - Update translations
      [boulch]


1.5.10 (2025-11-13)
-------------------

- imio.smartweb.policy 1.2.13

    - WEB-4325 : Uninstall unused / problematic plone.patternslib
      [boulch]

- imio.smartweb.policy 1.2.12

    - WEB-4325 : Return to a previous version of plone.patternslib (9.9.16). (Avoid an issue with plone.patternslib 9.10.3.1
      [boulch]

    - Migrate to Plone 6.1.3
      [boulch]


1.5.9 (2025-11-05)
------------------

- imio.smartweb.common 1.2.40

    - Catch Exception on geocoding to avoid blocking content creation
      if geopy service is down
      [remdub]

- pas.plugins.kimug 1.4.0

    - Upgrade dev environment to Plone 6.1.3
      [remdub]

    - WEB-4322 : Override views related to user management
      We no longer create or modify users in Plone
      This is now handled by Keycloak
      [remdub]

    - Remove deprecated methods related to redirect uris
      We are not using those methods anymore since 1.3.0
      [remdub]


1.5.8 (2025-11-03)
------------------

- imio.smartweb.core 1.4.17

    - WEB-4216 : Hide herobanner on accessibility and gdpr "page"
      [boulch]

    - Migrate to Plone 6.1.3
      [boulch]

    - WEB-4302 : Add square scale for lead image in section contact
      [thomlamb]

- imio.smartweb.common 1.2.39

    - Migration to Plone 6.1.3
      [boulch]

- Migrate to plone 6.1.3
  [boulch]


1.5.7 (2025-10-20)
------------------

- imio.smartweb.core 1.4.16

    - SUP-47150 : local_category are often in str but previously (04f9a0a) we met a dict : we'll have to dig !
      [boulch]


1.5.6-quick (2025-10-07)
------------------------

- imio.smartweb.core 1.4.15

    - Fix a bug in event section when a specific category is set (again)
      [boulch]


1.5.5 (2025-10-06)
------------------

- imio.smartweb.core 1.4.14

    - SUP-47150 : Fix a bug in event section when a specific category is set
      [boulch]

    - SUP-46788: Update React query to fetch up to 50 images for a single news item
      [boulch]

    - WEB-3838: Move header actions to burger menu under 991px width
      [thomlamb]

    - WEB-4306: Improve Select2: display initial items without requiring user input
      [boulch]

    - WEB-4306: Timestamped publications section : added live filtering of terms
      [boulch]

- imio.smartweb.common 1.2.38

    - @find : Process None value in a field or ["None", "other value"] for agatha stats
      [boulch]

    - Add plone.app.caching include for futur proofing override
      [jchandelle]


1.5.4 (2025-09-30)
------------------

- Do not get imio.smartweb.core from sources
  [remdub]


1.5.3 (2025-09-30)
------------------

- pas.plugins.kimug 1.3.1

    - Do not gave administrator role for users in group iA.Smartweb.
      [bsuttor]

- imio.smartweb.policy 1.2.11

    - Add upgrade step to set allowed_groups to login to Plone from Keycloak groups.
      [bsuttor]

- pas.plugins.kimug 1.3.0

    - Skip OIDC settings configuration when Plone site or OIDC plugin is unavailable
      [remdub]

    - Set "came_from" session variable from HTTP_REFERER instead of came_from request.
      [bsuttor]

    - In controlpanel status, check if the redirect_uris set in Keycloak match the ones set in the OIDC plugin.
      [remdub]

    - Set OIDC settings from environment variables on instance boot
      [remdub, bsuttor]

- pas.plugins.kimug 1.2.0

    - Add controlpanel
      [remdub]

    - Add a view to set OIDC settings
      [remdub]

    - Add a view to import Keycloak users to Plone.
      [bsuttor]


1.5.2 (2025-09-09)
------------------

- pas.plugins.kimug 1.1.5

    - Upgrade-step to clean authentic users
      [remdub]


1.5.1 (2025-09-08)
------------------

- imio.smartweb.common 1.2.37

    - Add new @find endpoint to find content in instance
      [boulch]

- imio.smartweb.core 1.4.13

    - WEB-4249 : Remove sendinblue
      [boulch]

    - WEB-4213 : Translate Swiper aria-label
      [thomlamb]

    - Refactor "find" endpoint (1.4.7) : Move it into imio.smartweb.common
      [boulch]

    - Add title and description for React gallery
      [thomlamb]

    - WEB-4297 : Accessibility : Fix keyboard navigation for taxonomy filter
      [thomlamb]

    - WEB-3835 : Accessibility : replace link with button for better keyboard navigation and adjust js for tabulation close menu
      [thomlamb]

    - WEB-3718 : add h1 in portal page
      [thomlamb]

    - SUP-46144 : Improve contact country translation
      [thomlamb]

- pas.plugins.imio 3.0.0

    - Rename views to legacy
      So we avoid calling them by mistake.
      [remdub]

    - Remove usergroups_useroverview override
      [remdub]


1.5.0 (2025-08-29)
------------------

- imio.smartweb.policy 1.2.10

    - Add upgrade step to install Kimug and migrate user to Keycloak.
      [bsuttor]

    - WEB-4233 : Update GDPR text for new instances only
      [boulch]



1.4.10 (2025-08-25)
-------------------

- imio.smartweb.core 1.4.12

    - WEB-4291 : Improve directory Categories: If only one category, no need to display the first one
      [thomlamb]


1.4.9 (2025-08-20)
------------------

- imio.smartweb.core 1.4.11

    - Changer Itinerary link to plain text in React view
      [thomlamb]

    - Fix whole day date for recurrence event
      [thomlamb]

    - WEB-4165 : SEO : Improve sitemap.xml.gz generation to include new seo_html views and some other seo improvements
      [boulch]


1.4.8 (2025-08-07)
------------------

- imio.smartweb.core 1.4.10

    - WEB-4165 : SEO : Build noscript fallback for React views (Agenda / Directory / News) to improve SEO
      [boulch]


1.4.7 (2025-08-05)
------------------

- imio.smartweb.locales 1.1.33

    - Add some new translations (seo pages)
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.4.9

    - WEB-4165 : SEO : Override the canonical URL in the HTML header for the REST view,
      so that each card (name?u=<uuid>) is considered canonical instead of the default container.
      [boulch]


1.4.6 (2025-08-04)
------------------

- imio.smartweb.core 1.4.8

    - WEB-4165 : SEO : Add new "hidden" view to authentic sources contents which generate href links to the "cards"
      [boulch]

- collective.sendinblue 2.0.4

    - Add uninstall profile (Plone6)
      [boulch]


1.4.5 (2025-07-22)
------------------

- imio.smartweb.core 1.4.7
    
    - WEB-4218 improve cookier banner style. import view.less delete previous commit
      [thomlamb]

    - WEB-4284: Enable section size button by adding htmx_js_header.pt to procedure view
      [thomlamb]

    - Add new endpoint to find content in instance
      [boulch]

    - Fix effective news date
      [thomlamb]

    - SUP-45270 : Fix open_end date display
      [thomlamb]

    - Fix campaign comment url tagert
      [thomlamb]

    - WEB-4256 : Use pat-contentbrowser instead of pat-relateditems for
      Link, QuickAccess, SectionCollection, SectionEvents and SectionNews
      [remdub]


1.4.4 (2025-06-26)
------------------

- imio.smartweb.core 1.4.6
    
    - Change permission to access to site admin control panel
      [boulch]


1.4.3 (2025-06-25)
------------------

- imio.smartweb.locales 1.1.31

    - Add some translations for new smartweb site admin control panel
      [boulch]

- imio.smartweb.common 1.2.36

    - WEB-4278 : Create translated (de) iam vocabulary for e-guichet (citizen project)
      [boulch]

    - WEB-4278 : Create translated (de) topics vocabulary for e-guichet (citizen project)
      [boulch]

    - WEB-4269 : Add Horizontal Rule option to the insert menu in TinyMCE
      [remdub]

- imio.smartweb.core 1.4.5

    - WEB-4276: Fix missing or bad e-guichet api url in smartweb control panel settings
      [boulch]

    - WEB-4271: Refactor procedure button to add specific label to manage job offer or other use-case
      [boulch]

    - SUP-44089 : Fix sitemap. old id was used for some "copied/pasted contacts". Now we are using "real/updated" uid
      [boulch]

    - WEB-4268 : Added imio.smartweb.SectionTimeStampedPublicatons to Page and PortalPage
      [boulch]

- Refactor Makefile to speed up development environment bootstrapping
  [remdub]


1.4.2 (2025-05-26)
------------------

- imio.smartweb.common 1.2.35

    - CITI-7 : Fix retrieving mimeType for some picture files
      [boulch]

- imio.smartweb.common 1.2.34

    - WEB-4258 : Temporary CSS fix to unhide the "External link" tab when adding a new link.
      This a temporary fix while waiting for a new release in imio_smartweb_themes
      [remdub]

- imio.smartweb.core 1.4.4

    - Fix bad catalog query when we get contacts from directory
      [boulch]

    - WEB-4252 : Increase timeout for section events
      [boulch]

- imio.smartweb.locales 1.1.30

    - WEB-4260 : Override default Plone translation for TinyMCE "Insert link"
      We don't allow to upload files through the TinyMCE editor, so we don't need this
      [remdub]


1.4.1 (2025-05-22)
------------------

- imio.smartweb.common 1.2.33

    - WEB-4259 : Override plone.volto summary_serializer_metadata to solve a problem with new
      metadata fields being added to the summary serializer and breaking our search endpoints
      [bsuttor, remdub]

- imio.smartweb.common 1.2.32

    - WEB-4250 : Quick fix : Since Plone 6.1, AjaxSelectWidget is displaying in edit mode even if mode is "display"
      [boulch]


1.4 (2025-05-20)
----------------

- imio.smartweb.core 1.4.3

    - WEB-4218 : move (Fix cookie modal tab index and improve ux) into view.less
      [thomlamb]

- imio.smartweb.core 1.4.2

    - WEB-4242 : Clear scales annotations when we remove lead image from an object
      Avoid scale is still accessible with direct link
      [boulch]

    - WEB-4218 : Fix cookie modal tab index and improve ux
      [thomlamb]

    - WEB-4234 : Avoid using fullobjects when we get events from Agenda authentic sources
      [boulch]

- imio.smartweb.common 1.2.31

    - Dirty css fix to hide the "Upload" button in the new pat-contentbrowser
      [remdub]

- imio.smartweb.common 1.2.30

    - Upgrade missing TinyMCE settings to version 7
      [remdub]

- collective.upgrade (plone61 branch)

    - Portal_properties is no longer a persistent tool (Plone 6.1 compatibility)
      [bsuttor]

- zope.session 5.1

    - Python 3.10, 3.11 compatibility
      For more details, see : https://raw.githubusercontent.com/zopefoundation/zope.session/refs/heads/master/CHANGES.rst

- z3c.unconfigure 2.1

    - Python 3.12, 3.13 compatibility
      For more details, see : https://raw.githubusercontent.com/zopefoundation/z3c.unconfigure/refs/heads/master/CHANGES.rst

- z3c.jbot 2.2

    - Drop support for Python 3.8
      For more details, see : https://raw.githubusercontent.com/zopefoundation/z3c.jbot/refs/heads/master/CHANGES.rst

- RelStorage 4.1.1

    - Python 3.13 compatibility
      For more details, see : https://raw.githubusercontent.com/zodb/relstorage/refs/heads/master/CHANGES.rst

- psycopg2 2.9.10

    - Python 3.13 compatibility
      For more details, see : https://raw.githubusercontent.com/psycopg/psycopg2/refs/heads/master/NEWS

- plone.gallery 1.1.6

   - For more details, see : https://raw.githubusercontent.com/plone/plone.gallery/refs/heads/master/CHANGES.rst

- pas.plugins.authomatic 2.0.0rc3

    - Pinned new version for Plone 6.1 compatibility
      For more details, see : https://raw.githubusercontent.com/collective/pas.plugins.authomatic/refs/heads/main/CHANGELOG.md

- pas.plugins.imio 2.1

    - Plone 6.1 compatibility.
      [remdub]

- imio.smartweb.locales 1.1.29

    - Update dev environment to Plone 6.1-latest
      [remdub]

    - Add Python 3.13
      [remdub]

- imio.smartweb.policy 1.2.9

    - WEB-4240 : Fix 'I am' links when creating instances
      [boulch]

- imio.smartweb.core 1.4.1

    - WEB-4165 : Add the React script to manage og tags in other views (Agenda / News)
      [boulch]

    - WEB-4165 : Refactoring : Don't use react-helmet/react-helmet-async anymore to manage og tags in directory view
      because of duplicated og:tags. Favor for creating og:tags in header viewlet (SSR) and update it thanks to REACT script
      [boulch]

    - WEB-4165 : Add react-helmet package (6.1.0) to manage og tags in directory view
      [boulch]

- imio.smartweb.common 1.2.29

    - Upgrade TinyMCE settings to version 7
      [remdub]

- imio.smartweb.core 1.4

    - Override singlecheckboxtool_hidden.pt to restore the "hidden" type to the hidden checkboxes
      This is a temporary fix, we will issue a PR to fix this en plone.app.z3cform
      See https://github.com/plone/plone.app.z3cform/commit/6351cf60d408d4a76743741db45093c8e5a1c4de
      [remdub]

    - GHA tests on Python 3.10 3.11, 3.12 and 3.13
      [remdub]

    - Update Python classifiers to be compatible with Plone 6.1 and Python 3.13
      [remdub]

    - Remove obsolete and unused portal_properties in view_section template PropertiesTool is removed in Plone 6.1
      [bsuttor, remdub]

- imio.smartweb.common 1.2.28

    - Upgrade dev environment to Plone 6.1-latest
      [remdub]

    - Add tests for Plone 6.1-latest and add Python 3.13
      [remdub]

- imio.smartweb.policy 1.2.8

    - Add plone.app.discussion as a dependency
      It is not installed by default since Plone 6.1
      [remdub]


1.3.24 (2025-04-24)
-------------------

- collective.messagesviewlet 1.0b4

    - Add Plone 6.1 compatibility by replacing pkg_resources with importlib
      [remdub]

- collective.messagesviewlet 1.0b3

    - Add upgrade step : Remove deprecated control panel action
      [boulch]

    - Improve uninstall product
      [boulch, gbastien]

- imio.smartweb.core 1.3.9

    - Ideabox : Add suggestion button text in campaign view
      [thomlamb]

- imio.smartweb.common 1.1.27

    - WEB-4122 : Create adapter/validator to filter valid image mimetype in our solutions
      [boulch]

- imio.smartweb.common 1.1.26

    - WEB-4212: Fixe i18n:domain for skip to content
      [thomlamb]

- imio.smartweb.common 1.1.25

    - WEB-4232 : Fix JQuery.
      Version 1.2.24 contained issues affecting the smooth running of the preventing deletion of a taxonomy term
      [boulch]

- imio.smartweb.common 1.1.24

    - WEB-4232 : Refactoring of the code that prevents the deletion of a taxonomy term if it is used in at least one object
      [boulch]

- imio.smartweb.locales 1.1.28

    - Add some translations for campagin view
      [thomlamb]

    - Add some translations for skip to content viewlet
      [thomlamb]

    - Add some fr translations for ideabox / ia.deliberations features
      [boulch]

    - Update translations
      [boulch]


1.3.23 (2025-04-16)
-------------------

- imio.smartweb.core 1.3.8

    - Fix queries to get zones / topics from e-guichet
      [boulch]

    - Fix json pop to prevent errors when change comme from backoffice
      [thomlamb]

    - Campaign view : Change add comment btn to be visible when there is no comment
      [thomlamb]


1.3.22-quick (2025-04-15)
-------------------------

- imio.smartweb.core 1.3.7

    - Fix base endpoint for imio app (like TS)
      [boulch]


1.3.21 (2025-04-03)
-------------------

- imio.smartweb.core 1.3.6

    - Fix contact template to improve multi-contact display
      [thomlamb]

    - Ideabox : Add red thumbs display choice in campaign view
      [thomlamb]

    - WEB-4237 : Hide unnecessary toolbar entries when rendering a React view
      [boulch]

- imio.smartweb.core 1.3.5

    - Fix : Add are_views_available to @@/search view
      [thomlamb]

- imio.smartweb.core 1.3.4

    - Ideabox : Add search filter in campaign view
      [thomlamb]

    - Ideabox : Add comment in campaign view
      [thomlamb]


1.3.20 (2025-03-31)
-------------------

- imio.smartweb.core 1.3.3

    - WEB-4236 : Ensure that, in the control panel, the already filled passwords are better "informed"
      [boulch]

    - Ideabox : Use the correct workflow statuses to display projects
      [boulch]

    - Prevent unauthorized access: return 403 if request does not originate from the current context
      Prevent some basic stupid and wicked attack
      [boulch]

    - Ideabox : Add status for vote
      [thomlamb]

- Push imio.smartweb.core to staging (React loader and ideabox)
  [thomlamb]


1.3.19 (2025-03-19)
-------------------

- WEB-4226 : Use waitress instead of gunicorn
  The issue leading to a high load with waitress has been fixed in waitress 3.0.1
  See https://github.com/Pylons/waitress/pull/435
  [remdub]

- imio.smartweb.core 1.3.2

    - WEB-4134: Set default_view as table_view for section "Timestamped publications"
      [boulch]

    - WEB-4165: Refactor some code for sitemap (Title, normalized_portal_type, ...)
      [boulch]

- imio.smartweb.core 1.3.1

    - WEB-4165: Refactoring the generation of sitemap.xml.gz for search engines and modifying the site map for user display
      [boulch]

    - WEB-4165 : Fixed sitemap.xml.gz generation with auth sources entries
      [boulch]

    - Display error message in Search results if the default view has been deleted
      [thomlamb]

    - WEB-4231 : Prevent issues in research when default (agenda, news, directory) views objects were removed
      [boulch]

- imio.smartweb.core 1.3

    - TELE-1975 : IDEABOX. Add specific profile, add campaign view content type
      [boulch, thomlamb]

- imio.smartweb.core 1.2.91

    - Accessibility : Added aria-label to subsite-logo link
      [thomlamb]

    - Accessibility : Add title / target attributes to "my account" action link
      [boulch]


1.3.18 (2025-02-24)
-------------------

- imio.smartweb.locales 1.1.27

    - Accessibility Add some fr/de/nl aria-labels translations
      [boulch]

    - Update translations
      [boulch]

    - Correction of a wording mistake
      [boulch]

- imio.smartweb.common 1.2.23

    - WEB-3718 : Accessibility : Add aria-label for consent buttons
      [boulch]

- imio.smartweb.core 1.2.90

    - WEB-4217 : Refactor / Improved target blank links (files, links and so on)
      [boulch]

- imio.smartweb.core 1.2.89

    - WEB-4225 : Added classes to contact sections to differentiate the type of contact (multiple or single)
      [thomlamb]

    - Fix issue : We don't need carousel view in timestamped publications
      [boulch]

- imio.smartweb.locales 1.1.26

    - Add some fr/de/nl translations for timestamped publications in imio.smartweb.core
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.2.88

    - WEB-4134 : Refactor : "Timestamped publications" is a section now (not anymore a content type to store in a section)
      [boulch]

- imio.smartweb.common 1.2.22

    - WEB-4153 : Ruleset plone.stableResource for image scales
      [remdub]

- imio.smartweb.core 1.2.87

    - WEB-4153 : Move and rename the refresh_modification_date action
      [remdub]

- imio.smartweb.locales 1.1.25

    - Update some fr/de/nl translations for imio.smartweb.core
      [remdub]

- imio.smartweb.locales 1.1.24

    - Add some fr/de/nl translations for imio.smartweb.core
      [remdub]

- imio.smartweb.locales 1.1.23

    - Add some fr/de/nl translations for imio.smartweb.core
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.2.86

    - WEB-4153 : Add a refresh_modification_date view to refresh the modification date of SectionEvents and SectionNews
      [remdub]

    - WEB-4153 : Add a cache key on SectionEvents and SectionNews requests to refresh the cache when the section is modified
      [remdub]

- imio.smartweb.core 1.2.85

    - WEB-3538 : Accessibility : Add video source information in title attribute of the iframe
      [boulch]

    - WEB-4217 : Accessibility : Warn the user that the link will open in a new tab (title attribute)
      [boulch]

    - WEB-3872 : Accessibility : Files in "files section" are automaticaly open in a new (target blank) tab
      [boulch]

    - WEB-4211 : Accessibility : Improve behavior of the "alt" attribute for images in a gallery section
      [boulch]


1.3.17 (2025-02-02)
-------------------

- imio.smartweb.common 1.2.21

    - Fix: Updated to align scale behavior with the fix in plone.scale ([commit a352815](https://github.com/plone/plone.scale/commit/a352815#diff-24f46fc714c6d36041bcea7e64a7d5aeceacd929eb802655276a1d8f4b4576f4R209))
      [boulch]

- Set event log level to error in production configuration and debug in dev configuration?
  [bsuttor]

1.3.16 (2025-01-29)
-------------------


- imio.smartweb.core 1.2.83

    - Migrate to Plone 6.0.14
      [boulch]

    - WEB-4206 : Remove wcatoken from query parameters when forwarding requests
      [remdub]

- Migrate to Python 3.12, Plone 6.0.14
  [boulch, remdub]

- imio.smartweb.core 1.2.82

    - WEB-4153 : Add language cookie to python requests to avoid cache problems
      [remdub]

- z3c.jbot 2.1

    - Fix error when Plone site is not yet set as in first index_html call on Zope
      [bsuttor]


1.3.15 (2025-01-20)
-------------------

- imio.smartweb.core 1.2.81

    - SUP-41924 : Fix a bug when there is some "void" urls getting in section Contact (and display "contact_informations")
      [boulch]

- imio.smartweb.core 1.2.80

    - Fix: svg icon refactor
      [thomlamb]

- imio.smartweb.core 1.2.79

    - Fix missing jquery for edit section  after ods_widget fix
      [thomlamb]


1.3.14 (2025-01-06)
-------------------

- imio.smartweb.core 1.2.78

    - WEB-4158 : Missing file in previous release!
      [boulch]

- imio.smartweb.core 1.2.77

    - WEB-4158 : ods_widget (css and js) are not loaded anymore on all pages
      They are only loaded on pages that contains an external content section
      [boulch]


1.3.13 (2025-01-06)
-------------------

- imio.smartweb.core 1.2.76

    - WEB-4199 : Fix missing contacts when there are more contacts than default Plone batching
      [boulch]

    - Replace url by social icon in contact section
      [thomlamb]

    - Add iframe youtube or vimeo in React news view
      [thomlamb]


1.3.12 (2025-01-06)
-------------------

- imio.smartweb.core 1.2.75

    - Reduce queries to directory [boulch, laulaz]

- imio.gdpr 1.2.3

    - Add support of German language for legal gdpr text and cookies policy
      [boulch]


1.3.11 (2024-11-13)
-------------------

- imio.smartweb.core 1.2.74

    - Avoid request for images when gallery block is not visible in Section Contact
      [laulaz]

- imio.smartweb.locales 1.1.21

    - SUP-37238 : Corrected DE translation. Use Öffnungszeiten instead of Zeitplan
      [boulch]


1.3.10 (2024-10-14)
-------------------

- imio.smartweb.core 1.2.73

    - WEB-4156 : Allow to specifiy if a wca token is needed when forwarding requests
      [remdub]


1.3.9 (2024-10-02)
------------------

- imio.smartweb.core 1.2.72

    - WEB-4152 : Add some logs to debug forwarding requests
      [boulch]

    - WEB-4134 : Add default values to some smartweb settings fields
      [boulch]


1.3.8 (2024-10-01)
------------------

- imio.smartweb.core 1.2.71

    - Fix : Increase b_size value to get all institutions from ia.deliberations
      [boulch]

    - WEB-4024 : Add React event files size
      [thomlamb]

    - WEB-4027 : Add linkedin icon and change Twitter icon to X icon
      [thomlamb]

    - WEB-4146 : Replace created by effective date in news cards
      [thomlamb]


1.3.7 (2024-09-18)
------------------

- imio.smartweb.core 1.2.70

    - WEB-4143 : Fix a CSRF bug in section files
      [boulch]

    - WEB-4144 : Set requests timeout to 12 when we populate RemoteContacts vocabulary
      [remdub]


1.3.6-quick (2024-09-10)
------------------------

- imio.smartweb.core 1.2.69

    - WEB-4121 : Fix missing auth for OGP tags
      See commit 381a5e422d8705f86c434d2f0d4bd099938b9cc3
      [laulaz]

    - WEB-3995 : Add temporary debug annotation to verify section hash updates
      [laulaz, remdub]


1.3.5-quick (2024-09-09)
------------------------

- imio.smartweb.core 1.2.68

    - WEB-3995 : Don't reindex section when we receive no JSON (ex: timeout)
      This will reduce ZODB transactions numbers.
      [bsuttor, laulaz, remdub]

    - CITI-4 : Add conditional log to debug WCA token errors
      [laulaz]

    - WEB-4134 : Restrict Publication content type to Manager for now.
      This is to avoid putting the content type to production sites without notice.
      [laulaz, remdub]

- imio.smartweb.core 1.2.67

    - WEB-4134 : Timestamping : code refactoring, fix view , improve some tests
      [boulch]

    - Fix: Replace i tag with svg icon in React view
      [thomlamb]

    - WEB-4134 : Manage timestamping in coordination with ia.deliberations' rest api
      [boulch]


1.3.4 (2024-08-28)
------------------

- imio.smartweb.core 1.2.66

    - Fix: Transform all folder view template to list elements
      [thomlamb]

    - Fix: delete ratio class to external content section
      [thomlamb]

    - WEB-4138 :  Adding link on React elements to edit them
      [thomlamb]


1.3.3 (2024-08-13)
------------------

- imio.smartweb.core 1.2.65

    - WEB-4136 : Authorize 70 sections/page instead of 40
      [boulch]

    - Fix: keep scroll on load more in React view
      [thomlamb]

    - WEB-4132 : In anonymous mode, use remoteUrl instead of internal link url in links sections
      [boulch]

- Sync gunicorn version with Plone 6.0.9
  [remdub]

- imio.smartweb.core 1.2.64

    - SUP-38386 : Fix style for elloha to avoid absolute position
      [boulch]


1.3.2 (2024-07-31)
------------------

- imio.smartweb.core 1.2.63

    - SUP-38386 : Update "elloha" plugin in external content section. Agent can set url field to visitwallonia.elloha.com
      [boulch]

- WEB-3995 : Bump RelStorage to 4.0.0
  [remdub]

- WEB-3995 : Bump psycopg2 to 2.9.9
  [remdub]

- Upgrade to Zope 5.9
  [remdub]


1.3.1 (2024-07-30)
------------------

- imio.smartweb.locales 1.1.20
    - Add missing fr/de translations for imio.smartweb.core
      [thomlamb]

- imio.smartweb.core 1.2.62

    - SUP-36628 : Fix new svg icon name for tradcution
      [thomlamb]

- imio.smartweb.core 1.2.61

    - SUP-36628 : Add scroll context to keep the scroll position when we change the page
      [thomlamb]

    - SUP-37746 : Add new svg icon
      [thomlamb]

- imio.smartweb.core 1.2.60

    - WEB-4125 : Take scale on context leadimage to populate og:image:* tags
      [boulch]

- imio.smartweb.core 1.2.59

    - SUP-36854 : Fix ajax select2 widget when apply a word filtering and populating specific news and specific events
      [boulch]


1.3 (2024-07-02)
----------------

- Upgrade docker image to Ubuntu 22.04
  [remdub]

1.2.19 (2024-07-01)
-------------------

- imio.smartweb.core 1.2.58

    - WEB-4116 : Fix error 500 when forward request from e-guichet (got an unexpected keyword argument 'include_items')
      [boulch]

- imio.smartweb.core 1.2.57

    - WEB-4121 : Correct bad format
      [boulch]

- imio.smartweb.core 1.2.56

    - WEB-4121 : Fix ERROR : imio.events.core.contents.event.serializer, line 28, in get_container_uid
      and fix WARNING : No such index: 'include_items'
      [boulch]

    - GHA tests on Python 3.8 3.9 and 3.10
      [remdub]


1.2.18 (2024-06-13)
-------------------

- imio.smartweb.policy 1.2.6

    - WEB-3763 : Fix Anysurfer controlpanel permission for fresh Smartweb installs
      See upgrade step 1029_to_1030
      [laulaz]


1.2.17 (2024-06-10)
-------------------

- imio.smartweb.core 1.2.55

    - Fix React placeholder color
      [thomlamb]

- imio.smartweb.core 1.2.54

    - WEB-4113 : Add DE and NL translations in page/procedure categories taxonomies
      [laulaz]

- imio.smartweb.common 1.2.17

    - WEB-4113 : Add `TranslatedAjaxSelectFieldWidget` to fix translations of initial
      values in select2 fields
      [laulaz]

- imio.smartweb.core 1.2.53

    - WEB-4113 : Use `TranslatedAjaxSelectWidget` to fix select2 values translation
      [laulaz]

- imio.smartweb.core 1.2.52

    - WEB-4113 : Inherit `getVocabulary` from `imio.smartweb.common` view to handle
      vocabularies translations correctly
      [laulaz]


1.2.16 (2024-06-03)
-------------------

- imio.smartweb.core 1.2.51

    - Fix loaded of sticky filter menu in React view
      [thomlamb]


1.2.15 (2024-05-30)
-------------------

- imio.smartweb.core 1.2.50

    - Fix loaded calcul of sticky filter menu in React view
      [thomlamb]

- imio.smartweb.common 1.2.16

    - WEB-4107 : Update resource registries modification time (used as ETag) at Zope startup
      [laulaz]

- imio.smartweb.policy 1.2.5

    - WEB-4107 : Use resourceRegistries ETag in caching configurations
      [laulaz]

- imio.smartweb.core 1.2.49

    - WEB-4101 : Encode URLs parameters for `search-filters`. This fixes issues with special chars.
      [laulaz]

    - WEB-3802: Fix after testing, complited traduction, optimize code
      [thomlamb]

- imio.smartweb.core 1.2.48

    - WEB-3802: Add grouped filter for category and local category in React filters
      [thomlamb]

    - WEB-4101 : Handle (local) categories translations correctly
      [laulaz]

    - SUP-36937: Add Recurrence dates in React event content view
      [thomlamb]

    - WEB-4104 : When change section size (front-office method), reindexParent to refresh cache
      [boulch]

    - WEB-4105 : Make text section smarter about its lead image format (portrait / landscape)
      [boulch]

- imio.smartweb.locales 1.1.16 => 1.1.18

    - Add missing FR translations
      [laulaz]

- imio.smartweb.common 1.2.15

    - Fix missing ZCML dependency
      [laulaz]

- imio.smartweb.common 1.2.14

    - Fix bundles: Remove obsolete patterns bundle and fix a previous upgrade for
      eea.facetednavigation
      [laulaz]

    - Fix translate call (was causing incorrect string in .po file)
      [laulaz]

    - Fix translation message string
      [laulaz]

- imio.smartweb.common 1.2.13

    - WEB-4088 : Cover use case for sending data in odwb for a staging environment
      [boulch]

    - Ensure translation of vocabularies when used with `AjaxSelectFieldWidget`
      [laulaz]

    - Remove useless `container_uid` from `search-filters` results
      [laulaz]

    - WEB-3864 : Ensure that a taxonomy term that is deleted is not used anywhere
      [boulch]

    - WEB-3862 : Unpatch (restore original) eea.facetednavigation jquery
      [laulaz]

- WEB-3862 : Pinned eea.facetednavigation 16.4
  [boulch]


1.2.14 (2024-05-07)
-------------------

- imio.smartweb.core 1.2.47

    - fix React svg import and delete unused svg
      [thomlamb]

    - add missing React translations
      [thomlamb]

- imio.smartweb.core 1.2.46

    - WEB-4101 : fix React topic display
      [thomlamb]

- imio.smartweb.locales 1.1.16

    - Add missing French translations for `Carre` & categories / topics display on items
      [laulaz]

    - Add missing fr, nl, de translations
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.common 1.2.12

    - WEB-4102 : Add second skip to footer
      [thomlamb]

- imio.smartweb.common 1.2.11

    - WEB-4101 : Fix vocabulary terms translation (for Topics only - for the moment)
      when used with `AjaxSelectFieldWidget`
      [laulaz]

- imio.smartweb.common 1.2.10

    - WEB-4101 : Change Topics field widget to keep value ordering
      [laulaz]

    - WEB-4088 : Implement some odwb utils and generic classes
      [boulch]

- imio.smartweb.core 1.2.45

    - WEB-4101 : Allow to choose to display topic or category on event & news.
      This affects all related content types: SectionNews, SectionEvents, NewsView, EventsView.
      Local category is alway taken before category (1 value).
      Topic is always the first in list (1 value).
      [laulaz, thomlamb]

    - Add end date on event cards
      [thomlamb]

    - Add tradcution for directory timetable
      [thomlamb]

    - SUP-36869 : Fix root ulr on Leaflet Marker.
      [thomlamb]

- imio.smartweb.core 1.2.44

    - WEB-4099 : Fix select name
      [boulch]

- imio.smartweb.core 1.2.43

    - WEB-4099 : Resize sections in front-end thanks to htmx / jquery
      [boulch]

    - WEB-4098 : Add affiche scale for section on table view display and one element by lot
      [thomlamb]

    - WEB-4098 : Add new profile for imio.smartweb.orientation to section files
      [thomlamb]

    - SUP-35100 : Fix sitemap.xml.gz generation. When a "main" rest view was removed, continue to build sitemap for others rest views
      [boulch]


1.2.13 (2024-04-14)
-------------------

- imio.smartweb.core 1.2.42

    - SUP-36564 : Fix arcgis external content plugin
      [boulch]

- Migrate to Plone 6.0.9
  [boulch]


1.2.12 (2024-04-04)
-------------------

- imio.smartweb.core 1.2.41

    - Set higher timeout because retrieving some datas can take some time
      [boulch]

- imio.smartweb.locales 1.1.15

    - Add missing fr, nl, de translations
      [boulch]

- imio.smartweb.core 1.2.40

    - MWEBPM-9 : Add container_uid in rest views to retrieve agenda id/title or news folder id/title
      [boulch]

    - MWEBPM-9 : Retrieve agenda id/title or news folder id/title and display it in "common templates" table
      [boulch]

- imio.smartweb.locales 1.1.14

    - Add missing fr, nl, de translations
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.locales 1.1.13

    - Add missing fr, nl, de translations
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.2.39

    - MWEBPM-9 : Retrieve agenda id/title or news folder id/title and display it in "common templates" carousel
      [boulch]

    - MWEBPM-8 : Add "min" or "max" to queries depending to "only past events"
      [thomlamb]

    - MWEBPM-8 : Add field to manage "only past events" rest view
      [boulch]

- imio.smartweb.core 1.2.38

    - Fix React build
      [thomlamb]

    - Fix spelling mistake and react compilation
      [boulch]

- imio.smartweb.core 1.2.37

    - Add new plugin in external content section / refactor some code in external content section
      [boulch]

    - Add figcaption content in alt attribute for images in section text
      [thomlamb]


1.2.11 (2024-03-05)
-------------------

- imio.smartweb.core 1.2.36

    - WEB-4072, WEB-4073 : Enable solr.fields behavior on some content types
      [remdub]

    - WEB-4001 : Refactoring the generation of sitemap.xml.gz
      [boulch]

- imio.smartweb.core 1.2.35

    - WEB-4006 : Exclude some content types from search results
      [remdub]

- collective.solr 9.3.0

    - Add support of https connections
      [remdub]

    - Add french locales
      [remdub]

- collective.solr 9.2.3

    - Add upgrade step for missing stopwords registry entries
      [remdub]

- WEB-3862 : eea.facetednavigation 16.2
  [boulch]

- imio.smartweb.core 1.2.34

    - MWEBRCHA-13 : Add content rules to notify reviewers (Install via validation profile)
      [laulaz]

    - MWEBRCHA-13 : Fix plone versioning (Work on SectionText / Remove from SectionHTML)
      [boulch]


1.2.10 (2024-02-12)
-------------------

- imio.smartweb.core 1.2.33

    - WEB-4067 : Override plone.app.content.browser.vocabulary.VocabularyView to provide filtering items to AjaxSelectFieldWidget
      [boulch]

    - WEB-4001 : Override sitemap.xml.gz to improve SEO with react views
      [boulch]

    - Change datePicker date format.
      [thomlamb]

    - Add class on section text if there is collapsable
      [thomlamb]

    - WEB-4056 : Refactoring: Removed sha256 encoding (no longer needed)
      [boulch]

    - WEB-3966: Add close navigation menu on focusout to make it more accessible
      [thomlamb]

- imio.smartweb.common 1.2.9

    - WEB-4064 : Reindex SolR because of changes in schema
      [remdub]

- WEB-4064 : Fix : remove copyfields on solr schema
  to avoid loosing SearchableText on an element when updating its parent
  [remdub]


1.2.9 (2024-02-05)
------------------

- imio.smartweb.core 1.2.32

    - Fix : Could not adapt (..interfaces.ITranslationManager) in single-language website when we set language param in url view
      [boulch]

    - Fix : rest_view_obj can be None if react view was removed
      [boulch]

    - Fix: bad condition to display search items number of results
      [thomlamb]

- imio.smartweb.common 1.2.8

    - Fix skip content sr-only
      [thomlamb]

- imio.smartweb.policy 1.2.4

    - Make content types translatable (with `plone.translatable` behavior) in
      multilingual profile.
      [laulaz]

- imio.smartweb.core 1.2.31

    - Add React Context to manage global language
      [thomlamb]

    - WEB-4063 : Create some views that redirect to main rest (directory, agenda, news) views (thank to registered uid) for e-guichet
      [boulch]

    - SUP-34498 : Fix url construction to fix 404 on external tab click on React items
      [thomlamb]

- imio.smartweb.core 1.2.30

    - Quick fix : move date queries in inital component to avoid bad url
      [thomlamb]


1.2.8-quick (2024-01-30)
------------------------

- imio.smartweb.core 1.2.30

    - Quick fix : move date queries in inital component to avoid bad url
      [thomlamb]


1.2.7-quick (2024-01-30)
------------------------

- imio.smartweb.core 1.2.29

    - Quick fix : effective date can be a str type. So the news sections were broken
      [boulch]


1.2.6 (2024-01-29)
------------------

- imio.smartweb.core 1.2.28

    - WEB-3802 : translate datepicker
      [thomlamb]

    - WEB-3802 : add nl traduction for React view.
      [thomlamb]

    - WEB-3802 : Fix datePicker filtre to no load on first date change
      [thomlamb]

- imio.smartweb.locales 1.1.12

    - Add missing translations
      [boulch]

    - Update translations
      [boulch]

    - WEB-4049 : Add missing german / dutch translations
      [boulch]

- imio.smartweb.core 1.2.27

    - WEB-3802 : Adding scss styles for new period filter
      [thomlamb]

    - WEB-3802 : Adding missing traduction for React view.
      [thomlamb]

    - WEB-4029 : Fix issue "invalid date" with pat-display-time and DateTime Zope/Plone format (with Firefox!)
      [boulch]

- imio.smartweb.core 1.2.26

    - WEB-3802 : Fix Axios Serializer to fix key in object request.
      [thomlamb]

- imio.smartweb.core 1.2.25

    - WEB-3802 : Adding perido filter in event React view
      [thomlamb]

- imio.smartweb.core 1.2.24

    - WEB-3802 : Get dates range for events in REST views. Coming from React.
      [boulch]

    - WEB-4050 : Fix : Loosing related_contacts ordering when changing any attributes in section
      [boulch]

    - WEB-4007 : Add Schedule in contact React view
      [thomlamb]

- imio.smartweb.policy 1.2.3

    - WEB-4046 : Add "Skip to content" viewlet in portal top
      [laulaz]

- imio.smartweb.common 1.2.7

    - WEB-4046 : Add css for "Skip to content"
      [thomlamb]

    - WEB-4046 : Add "Skip to content" link for a11y
      [laulaz]

    - WEB-4048 : Put focus on cookies accept button for a11y
      [laulaz]

- imio.smarteb.locales 1.1.11

    - WEB-4049 : Add missing german / dutch translations
      [boulch]

- imio.smartweb.core 1.2.23

    - WEB-4041 : Handle new "carre" scale
      [boulch]

- imio.smartweb.common 1.2.6

    - WEB-4041 : Add new "carre" scale
      [boulch]

- imio.smartweb.core 1.2.22

    - Refactor : Move ContactProperties (to build readable schedule) to imio.smartweb.common
      [boulch]

- imio.smartweb.common 1.2.5

    - WEB-4007 : Get ContactProperties out of imio.smartweb.core to also use it in imio.directory.core and
      simplifying formated schedule displaying in REACT directory view
      [boulch]

    - WEB-4029 : File and Image content types don't have WF so we set effective date equal to created date
      [boulch]


1.2.5 (2023-12-18)
------------------

- imio.smartweb.core 1.2.21

    - WEB-3992 : Fix svg to have base color. Add class for icon in table template
      [thomlamb]

    - SUP-34061 : Fix React Gallery img scales
      [thomlamb]


1.2.4 (2023-12-11)
------------------

- DEVOPS-37 : force upgrade steps on promote
  [remdub,bsuttor]

- imio.smartweb.core 1.2.20

    - WEB-3783 : Update viewlet to set og:tags in rest views
      [boulch]

    - (Re)Activate external section
      [boulch]

- imio.smartweb.common 1.2.4

    - WEB-3783 : Rebuild url with request.form datas (usefull with react views)
      [boulch]

- imio.smartweb.locales 1.1.10

    - Add missing translations (plausible/statistics)
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.2.19

    - WEB-4022 : Fix : Compiled edit.js
      [boulch]

    - WEB-4022 : Fix : bad char in actions.xml (setup/upgrade step)
      [boulch]

- WEB-4028 : Restore `fix-geosearch` fork of `plone.formwidget.geolocation`
  We must wait for https://github.com/Patternslib/pat-leaflet/pull/36

- imio.smartweb.core 1.2.18

    - WEB-4022 : Create a new action menu with an utils view that redirect to stats (browser)view
      [boulch]

    - Change HashRouter to BrowserRouter in React & fix related URLs
      [thomlamb, laulaz]

    - WEB-3783 : Add new header viewlet to manage og:tags in REACT views
      [boulch]

- imio.smartweb.core 1.2.17

    - Refactor / optimize React code and upgrade packages
      [thomlamb]

- imio.smartweb.core 1.2.16

    - Handle single item json responses in request forwarders
      [laulaz]

- imio.smartweb.core 1.2.15

    - Handle empty responses in request forwarders
      [laulaz]

- imio.smartweb.core 1.2.14

    - Fix parameters in `POST` / `PATCH` / `DELETE` requests
      [laulaz]

- imio.smartweb.core 1.2.13

    - Use json for request forwarders body
      [laulaz, boulch]

- imio.smartweb.core 1.2.12

    - Deactivate Plone protect / Add token for queries
      [laulaz, boulch]

    - Handle PATCH & DELETE in request forwarders
      [laulaz]

    - Fix smartweb url and fix metadatas if missing fullobject
      [boulch]

- imio.smartweb.core 1.2.11

    - Add Smartweb related URLs in forwarded json responses
      [laulaz]

    - Transform requests forwarders into REST API Services
      [laulaz]

- imio.smartweb.core 1.2.10

    - Add RequestForwarder views
      [laulaz, boulch]


1.2.3 (2023-11-24)
------------------

- imio.smartweb.core 1.2.9

    - WEB-4021 : Fix lead image displaying with files section
      [boulch]


1.2.2-quick (2023-11-23)
------------------------

- Release to force new docker tag / deploy after incomplete build
  [laulaz]


1.2.1-quick (2023-11-23)
------------------------

- Fix use of bool env vars in `collective.solr`
  [remdub]

- imio.smartweb.core 1.2.8

    - Fix (lead) image sizes URLs for text section & migrate old values
      [boulch, laulaz]


1.2 (2023-11-22)
----------------

- imio.smartweb.core 1.2.7

    - Fix image scales URLs for gallery view thumbnails
      [laulaz]

    - WEB-3992 : Uncheck icon when clincking on checked icon (in edit form of imio.smartweb.BlockLink)
      [boulch]

- imio.smartweb.core 1.2.6

    - Fix tests after scales dimensions change
      [laulaz]

- imio.smartweb.policy 1.2.2

    - Improve collective autoscaling compression quality Also fix missing autoscaling settings for new instances
      [laulaz]

- imio.smartweb.common 1.2.3

    - Improve image compression quality
      [laulaz]

    - Change portrait scales dimensions
      [laulaz]

- imio.smartweb.core 1.2.5

    - Rebuild React to fix js errors
      [thomlamb]

    - WEB-4017 : Add Number 2 for items per batch
      [thomlamb]

    - Fix last upgrade steps: when run from command line, we need to adopt admin user to find private objects
      [laulaz]

    - Fix wrong type name in imio.smartweb.CirkwiView type profile
      [laulaz]

    - WEB-4014 : Display "websites" urls instead of labels (facebook, website, instagram, ...)
      [boulch]

    - WEB-4012 : Restored filter on related contacts field
      [boulch]

- imio.smartweb.common 1.2.2

    - Fix missing values for facilities lists (causing `None` in REST views filters)
      See https://github.com/collective/collective.solr/issues/366
      [laulaz]

    - Fix last upgrade steps: when run from command line, we need to adopt admin
      user to find private objects
      [laulaz]

    - WEB-4003 : Fix missing TextField mimetypes
      [laulaz]

- imio.smartweb.locales 1.1.9

    - WEB-4018 : Add missing French translations (new termes in directory vocabulary)
      [boulch]

- Add "run" script to clear and rebuild instances
  [boulch]

- Use released version of `plone.formwidget.geolocation`
  [laulaz]

- imio.smartweb.core 1.2.4

    - Handle image orientation on faceted map layout
      [laulaz]

    - Remove unused Photo Gallery from collections layouts
      [laulaz]

- Develop collective.solr to implement https connection DEVOPS-3
  [remdub]

- imio.smartweb.policy 1.2.1

    - Restore removed behaviors on Collection type
      [laulaz]

- imio.smartweb.common 1.2.1

    - SUP-33128 : Fix eea.facetednavigation : Hide items with 0 results
      [boulch, laz]

    - Refactor less and js compilation + Add compilations files
      [boulch]

- imio.smartweb.core 1.2.3

    - Migrate deprecated image scales from Section Contact / Gallery
      [laulaz]

    - Migrate "Is in portrait mode" option to orientation behavior for Section Contact
      [laulaz]

    - Handle image orientation on Collection & Foler types
      [laulaz]

    - Remove unused `gallery_view.pt` template
      [laulaz]

    - Change order of orientation options (default first)
      [laulaz]

    - Handle orientation in REST views images & fix galleries
      [laulaz]

    - Change default orientation to landscape
      [laulaz]

- imio.smartweb.core 1.2.2

    - WEB-3985 : Fix condition to load image or logo in contact view
      [thomlamb]

    - WEB-3985 : Fix logo scale URL (no orientation there) for Directory view
      [laulaz]

    - WEB-3985 : Fix React build
      [thomlamb]

- imio.smartweb.core 1.2.1

    - WEB-3985 : Fix traceback when cropping scale information is not present on image change
      [laulaz]

- imio.smartweb.core 1.2

    - WEB-3985 : New portrait / paysage scales & logic.
      We have re-defined the scales & sizes used in smartweb.
      We let the user crop only 2 big portrait / paysage scales and make the calculation behind the scenes for all
      other smaller scales.
      We also fixed the cropping information clearing on images changes.
      A new orientation behavior allow the editor to choose with type of image he wants.
      [boulch, laulaz]

    - Fix css for Event content view
      [thomlamb]

- imio.smartweb.common 1.2

    - WEB-3985 : New portrait / paysage scales & logic.
      We have re-defined the scales & sizes used in smartweb.
      We let the user crop only 2 big portrait / paysage scales and make the calculation behind the scenes for all
      other smaller scales.
      We also fixed the cropping information clearing on images changes.
      [boulch, laulaz]

- imio.smartweb.policy 1.2

    - WEB-3985 : Add orientation behavior on Collection type
      [boulch, laulaz]

- imio.smartweb.locales 1.1.8

    - Add missing French translations
      [laulaz]


1.1.15 (2023-10-24)
-------------------

- imio.smartweb.locales 1.1.7

    - Add missing French translations
      [boulch]

    - Update translations
      [boulch]

- imio.smartweb.core 1.1.30

    - Adaptation of react to show or hide the map
      [thomlamb]

    - WEB-3999 : Keep order of contacts in its view through manualy sorted related_contacts in edit form
      [boulch]

- imio.smartweb.core 1.1.29

    - SUP-32814 : Add new external content plugins : GiveADayPlugin
      see : https://github.com/IMIO/imio.smartweb.core/commit/a4dfca2
      [boulch]

    - WEB-4000 : Add display_map Bool field on directory and events views
      [boulch]

- imio.smartweb.core 1.1.28

    - WEB-3803 : Add upgrade step : collective.pivot.Family content type can be add in an imio.smartweb.Folder
      [boulch]

    - WEB-3998 : Set requests timeout to 8'' when we populate RemoteContacts vocabulary
      [boulch]

- imio.smartweb.policy 1.1.6

    - WEB-3803 : Monkey patch imio/collective.pivot post_install method to create an imio.smartweb.Folder
      to store defaults collective.pivot.Family contents
      [boulch]

- collective.pivot 1.0b2

    - Fix translation function
      [boulch]

    - Fix post_install when the targeted site not allow default Folder on plonesite root
      [boulch]


1.1.14 (2023-10-11)
-------------------

- imio.smartweb.core 1.1.27

    - Add <div> in view_argis.pt template to fix map displaying
      [thomlamb, jhero]


1.1.13 (2023-10-10)
-------------------

- imio.smartweb.locales 1.1.6

    - Add missing French translations (external content section and contact section)
      [boulch]

- imio.smartweb.core 1.1.26

    - Add missing upgrade step to add leadimage behavior on external content section
      [boulch]

    - Fix some translations in external content plugins
      [boulch]

- imio.smartweb.core 1.1.25

    - SUP-32169 : Add new external content plugins : ArcgisPlugin
      [boulch]


1.1.12 (2023-10-09)
-------------------

- imio.smartweb.policy 1.1.5

    - Remove deprecated overrides because we removed picture managing out of Tiny
      [boulch]

- imio.smartweb.core 1.1.24

    - WEB-3986 : Fix : email must be open thank to "mailto:" tag instead of "tel:"
      [boulch]

    - WEB-3984 : Remove deprecated cropping annotations on banner
      [boulch, laulaz]

    - WEB-3984 : Don't get banner scale anymore. Get full banner image directly
      [boulch, laulaz]

    - WEB-3984 : Remove banner field from cropping editor
      [laulaz]

- imio.smartweb.core 1.1.23

    - WEB-3983 : Fix contacts bootstrap grid
      [boulch]

    - WEB-3980 : Fix help and authentic sources menus double displaying in folder_contents view
      [boulch]

    - fix calculating image size on loading (add async in useEffect)
      [thomlamb]

    - WEB-3981 : Add Cognitoforms as an external section
      [boulch]

    - WEB-3932 : Transform contact section to contactS section
      [laulaz, boulch]


1.1.11 (2023-08-31)
-------------------

- pas.plugins.imio 2.0.9

    - Fix login could be id of user.
      [bsuttor]

    - Fix byte convertion error on python3.
      [bsuttor]


1.1.10-quick (2023-08-31)
-------------------------

- Pinned elder 2.0.7 version of pas.plugins.imio to test in staging (2.0.8 have some issues)
  [boulch]


1.1.9 (2023-08-29)
------------------

- imio.smartweb.core 1.1.22

    - Add smartweb content types icons (Message, MessagesConfig)
      [boulch]

    - Delete useless css for edition
      [thomlamb]

- imio.smartweb.core 1.1.21

    - Add smartweb content types icons
      [laulaz, boulch]

    - Show help & authentic sources menus only if product is installed
      [laulaz, boulch]

    - Update compiled resources to fix help menu
      [boulch]

    - Refactor Plausible
      [remdub]

- imio.smartweb.locales 1.1.5

    - Add missing translations
      [boulch]

- imio.smartweb.common 1.1.9

    - WEB-3974 : Add new registry key (imio.smartweb.common.log) to activate logging in smartweb / auth sources products
      [boulch]

    - Fix AttributeError in case of instance behaviors attributes that are not on all objects
      [boulch]

- imio.smartweb.core 1.1.20

    - Fix display of hours on events react view
      [thomlamb]

    - Refactor React contact view
      [thomlamb]

    - Refactor section text : image_size field is no more required because field is now hidden!
      [boulch]

    - WEB-3957 : Add new "Please help!" menu in Plone toolbar
      [boulch]

    - Display logo if no image in react contact card.
      Display blurry background if image is in portrait
      [thomlamb]

    - Fix of the calculation of the batch zise, ​​addition instead of concatenation
      [thomlamb]

    - WEB-3972 : Add "elloha" plugin in external content section
      [boulch]

- WEB-3781 : Upgrade `pas.plugins.imio` to fix issue with admin user
  [laulaz]

- imio.smartweb.common 1.1.8

    - WEB-3960 : Clean unhautorized xml chars out of text when added or modified contents Temporary patch.
      Waiting for this fix : plone/plone.app.z3cform#167
      [boulch]

    - WEB-3955 : Authentic sources : Crop view on Image type should not return scales
      [boulch]

- imio.smartweb.core 1.1.19

    - WEB-3956 : Update folder modification date when its layout changed to fix cache
      [boulch]

    - WEB-3934 : Hide image_size field
      [boulch]

    - WEB-3953 : Remove cropping from background_image field
      [boulch]

    - WEB-3952 : Disable image cropping on section text
      [laulaz, boulch]

    - Make "Image cropping" link conditional
      [laulaz]

    - Disable image cropping on Slide content type
      [laulaz]

    - Fix condition for image placeholder on React vue
      [thomlamb]

- imio.smartweb.core 1.1.18

    - Removal of unnecessary css in sections contact and gallery
      [thomlamb]

    - Add new browserview for Plausible
      [remdub, boulch]

    - Change some icons : SectionHTML and SectionExternalContent
      [boulch]

    - MWEBTUBA : Add new section : imio.smartweb.SectionExternalContent (Manage embeded contents)
      [boulch]


1.1.8 (2023-05-31)
------------------

- imio.smartweb.core 1.1.17

    - New React build
      [thomlamb]

    - Use hash in gallery images URL for directory, events and news rest views
      (based on modification date) to allow strong caching.
      [boulch, laulaz]


1.1.7 (2023-05-30)
------------------

- imio.smartweb.policy 1.1.4

    - Migrate to Plone 6.0.4
      [boulch]

    - Migrate to Plone 6.0.2
      [boulch]

    - WEB-3763 : Add new permission to manage configlets in control panel
      [boulch]

- imio.smartweb.locales 1.1.4

    - Add missing French translation (folder_contents properties)
      [laulaz]

    - Migrate to Plone 6.0.4
      [boulch]

- imio.smartweb.core 1.1.16

    - Fix faceted map size after page loading.
      [thomlamb]

    - Adapt `@search` endpoint to handle multilingual
      [mpeeters]

- imio.smartweb.core 1.1.15

    - Fixed console error following unnecessary loading of js for swiper
      [thomlamb]

    - Avoid image cropping for banner scale (will have infinite height)
      [laulaz]

    - Cleanup folder_contents properties & add warning about Sections
      [laulaz]

    - Store hash in an annotation to refresh "dynamic" sections
      [boulch, laulaz]

    - WEB-3868 : Remove useless code (included in Plone 6.0.4) See plone/plone.base#37
      [laulaz]

    - Migrate to Plone 6.0.4
      [boulch]

    - Update static icon for better css implements
      [thomlamb]

    - SUP-30074 : Fix broken RelationValue "AttributeError: 'NoneType' object has no attribute 'UID'
      [boulch]

- imio.smartweb.common 1.1.7

    - Change banner scale to have infinite height
      [laulaz]

    - Migrate to Plone 6.0.4
      [boulch]

- Rollback to Zope 5.8 for now because of a bug in POST requests with gunicorn
  [boulch]

- WEB-3781 : Add autopublish script
  [remdub]

- Migrate to Plone 6.0.4
  [boulch]


1.1.6 (2023-04-25)
------------------

- imio.smartweb.core 1.1.14

    - Fix image display condition
      [thomlamb]

    - Fix json attributes to get the scaling pictures of news
      [boulch]

- imio.smartweb.core 1.1.13

    - compile resources
      [boulch]

- imio.smartweb.common 1.1.6

    - Don't use image_scales metadata anymore (Fix faceted)
      [boulch, laulaz]

    - Update object modification date if cropping was removed/updated
      [boulch, laulaz]

- imio.smartweb.core 1.1.12

    - WEB-3868 : Forbid creating content with same id as a parent field
      [laulaz]

    - Don't use image_scales metadata anymore to get images scales URLs because we
      had problems with cropped scales (they were not indexed).
      We now use a hash in URL (based on modification date) to allow strong caching.
      See collective/plone.app.imagecropping#129
      [laulaz, boulch]

- imio.smartweb.core 1.1.11

    - WEB-3913 : Leadimages should not appear on rest views
      [boulch]


1.1.5 (2023-04-02)
------------------

- imio.smartweb.core 1.1.10

    - WEB-3901 : Get fullsize picture if scale is not present (section collection)
      [boulch]

    - WEB-3908 : Call new @events endpoint to get events occurrences
      [boulch]


1.1.4-quick (2023-03-20)
------------------------

- Push images to prod registry.
  [bsuttor]



1.1.3 (2023-03-19)
------------------

- imio.smartweb.core 1.1.9

    - WEB-3898 : Prevent error (error while rendering imio.smartweb.banner) if a content has his id = "banner"
      [boulch]

- imio.smartweb.core 1.1.8

    - WEB-3888 : We overrided link_input template widget to allow any link format in external tab (without browser blocking)
      [boulch]

    - WEB-3769 : Get fullsize picture if scale is not present (ex: picture too small)
      [boulch]

    - SUP-27477 : Fix internal link in herobanner
      [boulch]

- imio.smartweb.locales 1.1.3

    - Add missing French translations (Cirkwi & image dimensions warning)
      [laulaz]

    - Migrate to Plone 6.0.2
      [boulch]

- imio.smartweb.common 1.1.5

    - WEB-3862 : Patch (Remove select2) eea.facetednavigation jquery
      [laulaz, boulch]

- imio.smartweb.common 1.1.4

    - Allow to add portal messages when content images are too small for cropping. This can be done dynamically on a view call with a single line of code: show_warning_for_scales(self.context, self.request)
      [laulaz]

    - Migrate to Plone 6.0.2
      [boulch]

- Upgrade collective.solr to `9.1.1` to include the latest fix for image_scales metadata
  [mpeeters]


1.1.2-quick (2023-03-08)
------------------------

- Develop collective.solr to fix an issue with image_scales metadata
  [mpeeters]


1.1.1 (2023-03-07)
------------------

- imio.smartweb.core 1.1.7

    - Improved react views to better match bootstrap media queries and fix no wrap buttons
      [thomlamb]

    - Fix no display img in news view
      [thomlamb]

    - Migrate to Plone 6.0.2
      [boulch]

    - WEB-3865 : Ordering news section and events section in their views thanks to a manualy order in their widgets
      [boulch]

    - Avoid auto-appending new lines to Datagrid fields when clicked
      [laulaz]

    - Fix annuaire, agenda, news sections with current language
      [boulch]

- Migrate to Plone 6.0.2
  [boulch]


1.1.0 (2023-02-22)
------------------

- imio.smartweb.core 1.1.6

    - WEB-3863 : Fix some dates displaying
      [boulch]

    - WEB-3858 : Fix displaying of authentic sources menu
      [boulch]

- imio.smartweb.locales 1.1.2

    - WEB-3848 : Add missing translations
      [boulch]

- imio.smartweb.common 1.1.3

    - WEB-3852 : Fix atom/syndication registry keys
      [boulch]

- Remove hack for overview-controlpanel from Dockerfile.
  [bsuttor]


1.1 (2023-02-20)
----------------

- imio.smartweb.locales 1.1.1

    - Add some new French translations (Cirkwi)
      [boulch]

- imio.smartweb.core 1.1.5

    - Delete lorem in React vue
      [thomlamb]

    - Fixed accessibility nav attribute
      [thomlamb]

    - Fixed faceted map
      [boulch]

    - WEB-3837 : Can define specific news to get (instead of all news from news folders)
      [boulch]

    - Adding display block on active dropdown
      [thomlamb]

    - Fix traduction ID for React
      [thomlamb]

- imio.smartweb.policy 1.1.3

    - WEB-3820 : Added collective.geotransform but we don't deploy it automaticaly
      [boulch]

    - WEB-3833 : Hide plone.app.multilingual in control panel installable products
      [boulch]

- plone.formwidget.geolocation > fix-geosearch

    - Fix usage of default location from configuration
      [mpeeters]

    - Ensure that the marker is the main marker to fix geosearch
      [mpeeters]

- collective.faceted.map 1.0.0

    - Improve code to avoid to many refresh of the map
      [mpeeters]

- collective.geotransform 3.0

    - Add Plone 6 compatibility, drop Plone 5 support
      [boulch]

- imio.smartweb.core 1.1.4

    - Fix loader on React vue + add visual loader
      [thomlamb]

- imio.smartweb.common 1.1.2

    - Call @@consent-json view on navigation root (instead of context)
      [laulaz]

    - Ensure Ajax requests are always uncached
      [laulaz]

- imio.smartweb.core 1.1.3

    - WEB-3819 : Update permission : local manager can manage their subsites
      [boulch]

- imio.smartweb.core 1.1.2

    - Adding react-translated and translate static React txt
      [thomlamb]

    - Fix "zope.schema._bootstrapinterfaces.ConstraintNotSatisfied" in smartweb settings
      [boulch]

    - Add new content type : imio.smartweb.CirkwiView
      [boulch, laulaz]

    - Add authentic sources menu in toolbar
      [boulch, laulaz]

    - WEB-3755 : Adapt empty (without section) procedure message
      [boulch, laulaz]

    - Bring current-language attribute in rest views templates (useful for translations in JS)
      [boulch]

    - Handle search result types depending on available authentic sources for site
      [Julien]

    - Replacement of hard coded urls for images
      [thomlamb]

- imio.smartweb.policy 1.1.2

    - By default authorize_local_message and show_local_message in messagesviewlet must be True in smartweb
      [boulch]

- Update to Plone 6.0.0.2
  [laulaz]

- imio.smartweb.locales 1.1

    - Add DE translations (with copied French sentences for now)
      [laulaz]

    - Update buildout to Plone 6.0.0 final
      [laulaz]

- imio.smartweb.policy 1.1.1

    - Fix missing Plone icons (plone.staticresources)
      [laulaz]

    - Install and configure autopublishing (with 15 min tick subscriber)
      [laulaz]

    - Multilingual: add setup profile with content / default page migration to LRF
      and navigation links creation, fix selector viewlet
      [laulaz]

    - Remove obsolete TinyMCE override
      [laulaz]

- imio.smartweb.core 1.1.1

    - Use generated image scale urls to increase image caching
      [boulch, laulaz]

    - Forbid minisite to be copied / moved inside another minisite
      [laulaz]

    - Allow querying contact category with React filter (A) while also querying
      multiple categories defined in directory REST endpoint (B, C): A and (B or C)
      [laulaz]

    - Enable autopublishing behavior on all types
      [laulaz]

    - Handle events occurences in REST endpoint
      [laulaz]

    - Multilingual: handle language in requests for REST views, handle LRF navigation
      roots (minisites, footers, default pages, vocabularies), fix language selector
      viewlet
      [laulaz]

    - Add upgrade step to change content types icons
      [laulaz]

    - Fix JS / CSS bundles names (restore old names : '-' instead of '.' separator)
      [laulaz]

- imio.smartweb.common 1.1.1

    - Allow to choose language for vocabulary term translation
      [laulaz]

    - Use bootstrap dropdown-toggle for fieldsets collapse icon on edit forms
      [laulaz]

    - Fix TinyMCE menu bar and format menu
      [laulaz]

    - Update `widget.pt` override from `plone.app.z3cform.templates`
      [laulaz]

    - Improve monkeypatch to fix TTW resource calling
      [laulaz]

    - Update buildout to get Plone 6.0.0 final
      [laulaz]

- collective.messagesviewlet 1.0b2

    - Fix bundle registry upgrade step
      [laulaz]

- imio.smartweb.core 1.1

    - Update to Plone 6.0.0 final
      [boulch]

    - WEB-3795 : Add Proactive trigger code to chatbot.
      [remdub]

- imio.smartweb.common 1.1

    - Add monkeypatch to fix TTW resource calling See plone/Products.CMFPlone#3705
      [laulaz]

    - Uninstall collective.js.jqueryui
      [boulch]

    - Remove faceted deprecated bundles
      [boulch]

    - Migrate to Plone 6 : remove dexteritytextindexer, use new simplified
      resources registry, fix TinyMCE configuration and images scales,
      manual minimized js
      [laulaz, boulch]

- imio.smartweb.policy 1.1

    - Update to Plone 6.0.0 final
      [boulch]

    - WEB-3798 : Update caching profile (add lastModified to etags)
      [sverbois, remdub, boulch]

- collective.messagesviewlet 1.0b1

    - Migrate to Plone 6.0.0: remove dexteritytextindexer, use new simplified resources registry, fix styles, fix icons, ...
      [boulch, laulaz]

    - Add local messages feature. Local messages can be added in any folderish content types and you can choose if / on which levels they display.
      [boulch]

    - Protect messages-config folder with one-state private workflow.
      [boulch]

    - Add control panel (with messages-config folder link).
      [boulch]

    - Use JS to show/hide messages when closed, to avoid caching problems (#12).
      [laulaz]

    - Update / improve translations.
      [boulch, laulaz]

- Migrate to Plone 6.0.0 final and clean useless auto-checkout
  [boulch]


1.0.26 (2023-01-09)
-------------------

- Fix messagesviewlet source
  [boulch]


1.0.25 (2023-01-09)
-------------------

- imio.smartweb.locales 1.1

    - Add DE translations (with copied French sentences for now)
      [laulaz]

    - Update buildout to Plone 6.0.0 final
      [laulaz]


1.0.24-quick (2022-11-24)
-------------------------

- imio.smartweb.core 1.0.27

    - Add check for multiple categories directory views This is used to decide if the field will be changed to single category
      [laulaz]

- imio.smartweb.core 1.0.26

    - WEB-3729 : Add site admin permission on action for managing taxonomies on specific contents
      [boulch]

    - WEB-3777: Make nb_results field work on React views (as batch size)
      [laulaz, thomlamb]

- imio.smartweb.common 1.0.10

    - Ignore batch related query parameters for search-filters endpoint
      [laulaz]

- imio.smartweb.common 1.0.9

    - Add helper method to get language from smartweb REST requests
      This is needed for multilingual authentic sources
      [laulaz]

    - Allow to translate vocabulary terms titles in search-filters endpoint
      This is needed for multilingual authentic sources
      [laulaz]

- imio.smartweb.locales 1.0.8

    - Add missing French translations (Sendinblue, multilingual)
      [laulaz]


1.0.23 (2022-10-30)
-------------------

- imio.smartweb.locales 1.0.7

  - Add some directory fields translations
    [boulch]

  - Exclude profiles.zcml from translations
    [laulaz]

- imio.smartweb.core 1.0.25

  - WEB-3771 : Harmonize procedure button label
    [boulch]

  - WEB-3777 : Fix DirectoryEndpoint filter by category
    [boulch, laulaz]

  - WEB-3759 : Add portrait class even if there is no lead image to set placeholder with a good size
    [boulch]

- imio.smartweb.policy 1.0.10

  - Remove unneeded caching patches for 304 NOT MODIFIED requests Those are not needed anymore with the new cache configuration
    [laulaz]

- collective.sendinblue 2.0.3

  - Handle double opt-in
    [boulch, laz]

  - Fix typo in French
    [remdub]


1.0.22 (2022-10-21)
-------------------

- imio.smartweb.core 1.0.24

  - Fix problem with images url in logo
    [boulch]


1.0.21-quick (2022-10-20)
-------------------------

- imio.smartweb.core 1.0.23

  - Fix problem with images urls in collections
    [boulch]


1.0.20 (2022-10-18)
-------------------

- imio.smartweb.core 1.0.22

  - Fix problem with images urls in faceted navigation
    [laulaz]

  - WEB-3766 : Ensure displaying pages / footers even if sections in error (+ display section in error)
    [boulch, laulaz]

  - WEB-3764 : Fix : We Ensure we always compare Decimal
    [boulch]

- collective.anysurfer 1.4.7

  - Change permissions : By default, configlet should be accessible for Manager AND Site Administrator
    [boulch]

- collective.anysurfer 1.4.6

  - Fix import error for ILanguageSchema on Plone 5.2 / 6
    [laulaz]


1.0.19 (2022-10-17)
-------------------

- imio.smartweb.core 1.0.21
    - Waiting for authentics sources Plone6betaX to get automaticaly images scale hash on objects
      [boulch]

- imio.smartweb.policy 1.0.9

    - WEB-3733 : Restrict permissions for "site admin" in control panel. Some options are only available for manager
      [boulch]

    - Change s-maxage for new Varnish strategy based on grace
      [sverbois]

- imio.smartweb.core 1.0.20

    - Fix React-moment: replace 'day' by 'minute' in sratOf fuction to fix bad hours display in news view
      [thomlamb]

    - Add fullobjects=1 to get inner events and inner directory contents
      [boulch]

    - Adding section files download and gallery in react content view
      [thomlamb]

    - Update svg plone-icon for better compatibility with color css
      [thomlamb]

    - Use unique scale path (with hash) for better cache management
      [boulch, laz]

    - Memoize EventsTypesVocabulary because that almost never change !
      [boulch]

    - WEB-3684 : Add fullobjects=1 to get inner news contents
      [boulch]


1.0.18-quick (2022-09-08)
-------------------------

- imio.smartweb.core 1.0.19

    - WEB-3750 : Fix topics, categories and facilities items in selectboxes view when there is no preset selected categories
      [boulch]



1.0.17-quick (2022-09-06)
-------------------------

- imio.smartweb.core 1.0.18

    - Fix css to display none accueil item in nav
      [thomlamb]


1.0.16 (2022-09-04)
-------------------

- imio.smartweb.core 1.0.17

    - WEB-3741 : Fix items in selectbox contact categories in rest view @search-filters endpoint ("match" with items in edit selectbox)
      Fix contacts results depends of selected category in rest view (@search endpoint)
      [boulch]

    - WEB-3732 : Add smartweb settings to customize sendinblue subscribing button (text and position)
      [boulch]

    - Fix bad position for swipper-button in herobanner
      [thomlamb]

    - Ensure navigation elements don't use an already reserved/existing css Class
      [boulch]

    - WEB-3730 : By default, Plone open external (Section text / Tiny) links in new tab
      [boulch]

- imio.smartweb.policy 1.0.8

    - WEB-3731 : Automatically publish GDPR article
      [boulch]

- imio.smartweb.common 1.0.8

    - MWEB-54 : Update TinyMCE : Add non breaking space option
      [boulch]


1.0.15 (2022-08-02)
-------------------

- imio.smartweb.core 1.0.16

    - Fix rich description display on contact section
      [laulaz]

- imio.smartweb.core 1.0.15

    - WEB-3687: Add botpress viewlet in footer
      [remdub]

    - Change class and css to make herobanner slider work
      [thomlamb]


1.0.14-quick (2022-07-18)
-------------------------

- pas.plugins.imio 2.0.6

    - Do not verify_signature for jwt call because of error: "Could not deserialize key data".
      [bsuttor]


1.0.13 (2022-07-14)
-------------------

- imio.smartweb.core 1.0.14

    - Avoid error on broken objects (reindex_all_pages upgrade step)
      [laulaz]


1.0.12-quick (2022-07-14)
-------------------------

- imio.smartweb.core 1.0.13

    - Adding button for add news,events,contacts
      [thomlamb]

    - Avoid traceback if a selection item relation is broken
      [laulaz]

    - Use rich description on contact sections
      [laulaz]

    - [WEB-3674]Fix itinerary links
      [remdub]

    - [WEB-3661]Set b_size to 100 on search results
      [remdub]

    - Add collective.faceted.map with custom template & markers popups
      [boulch, laulaz]

    - Allow pages to be geolocalized (latitude/longitude indexes) via their first map section
      [laulaz]

    - Use new registry settings to store URL of news/events/contact proposal form
      [laulaz]

- imio.smartweb.locales 1.0.6

    - Add Dutch translations files
      [laulaz]

    - Add faceted map translation
      [laulaz]

    - Add propose URLs translations
      [laulaz]


1.0.11 (2022-07-13)
-------------------

- pas.plugins.imio 2.0.5

    - Keep old roles on migration of users.
      [bsuttor]

    - Temporary remove pas.app.users override because it do not work on Plone 6.
      [bsuttor]

    - Add possibility to remove old user (without login).
      [bsuttor]


1.0.10 (2022-07-13)
-------------------

- Upgrade collective.taxonomy to 2.2.2 (to allow edition for site administrators)
  [laulaz]

- pas.plugins.imio 2.0.3

    - Migration code refactoring & add tests
      [laulaz]

    - Add migration code (to new userid) for local roles / ownership
      [laulaz]


1.0.9 (2022-06-13)
------------------

- imio.smartweb.locales 1.0.5

    - Add translation for Agent connection
      [laulaz]

- imio.smartweb.common 1.0.7

    - Add connection link in colophon
      [laulaz]

- imio.smartweb.core 1.0.12

    - [WEB-3663] Fix contact schedule. Use Decimal instead of float. ( float("8.30") = 8.3. 8h03 != 8h30 )
      [boulch]

    - Update static css for edit view
      [thomlamb]

    - Fix NaN value for batchsize in swiper
      [thomlamb]

    - Ban required URL when Footer or HeroBanner modified
      [boulch, laulaz]

    - Omit some fields in slide section layout fieldset
      [boulch]

- imio.smartweb.policy 1.0.7

    - Adapt SolR config to use tika for file indexing
      [mpeeters]

    - Move/adapt ban_physicalpath method into imio.smartweb.common
      [boulch, laulaz]

- imio.smartweb.common 1.0.6

    - Add ban_physicalpath method (taken from policy)
      [boulch, laulaz]

- pas.plugins.imio 2.0

    - Get userid and user login for user connected by JWT.
      [bsuttor]

    - Allow user search on any parts of id/login/email (not just the start)
      [laulaz]

    - Use uuid as plone user.id instead of username.
      [bsuttor, laulaz]

    - Be aware of next url when you call auhentic users api.
      [bsuttor]

    - Add zmi view of users.
      [bsuttor]


1.0.8 (2022-05-30)
------------------

- Upgrade collective.taxonomy to 2.2.1
  [laulaz]

- Update buildout and setuptools.
  [bsuttor]

- Change p.a.imagecropping source to stay at the same rev (waiting for Plone next release)
  [laulaz]


1.0.7 (2022-05-17)
------------------

- imio.smartweb.core 1.0.11

    - Update display for date in news view
      [thomlamb]

    - Add video,social,web url for news view
      [thomlamb]

    - Update regex for routing items
      [thomlamb]

    - Add carousel and gallery in contact view
      [boulch]

    - Fix batch size (40) for pages pagination
      [laulaz]

    - Add new content type : imio.smartweb.SectionPostit
      [boulch, laulaz]

- imio.smartweb.locales 1.0.4

    - Add translations for contact gallery
      [laulaz]

    - Add translations for post-it section
      [laulaz]


1.0.6 (2022-05-16)
------------------

- imio.smartweb.common 1.0.5

    - Refactor rich description to retrieve html on a any description (from context or from other ways)
      [boulch]

- imio.smartweb.common 1.0.4

    - Limit uploaded files sizes to 20Mo with JS (without reaching the server)
      [laulaz]

    - Add help text on lead image field also on edit forms
      [laulaz]

- imio.smartweb.core 1.0.10

    - Add description for directory items
      [thomlamb]

    - Fix css for react items
      [thomlamb]

    - Adaptation of the jsx to be able to render the markdown to html
      [thomlamb]

    - Adapt `@search` endpoint to exclude expired elements and events in the past
      [mpeeters]

    - Remove forced placeholder for image in react pages
      [thomlamb]


1.0.5-quick (2022-05-02)
------------------------

- imio.smartweb.core 1.0.9

    - Remove duplicate / useless new icons & change default workinfos icon
      [laulaz]

- imio.smartweb.core 1.0.8

    - Add new icons
      [boulch]

    - Fix section edition display for herobanner / content-core / footer
      [laulaz]

    - HeroBanner can't be a folder default view
      [boulch]

- imio.smartweb.common 1.0.3

    - Hide faceted actions
      [boulch]

- imio.smartweb.policy 1.0.6

    - Remove collective.z3cform.select2. We don't use full product anymore
      [boulch]

- imio.smartweb.locales 1.0.3

    - Add translation for image upload
      [laulaz]

    - Add translations for new icons
      [laulaz]

- imio.smartweb.locales 1.0.2

    - Add Hero banner related translations
      [laulaz]


1.0.4-quick (2022-04-25)
------------------------

- imio.smartweb.policy 1.0.5

    - Uninstall collective.z3cform.select2, not needed anymore for faceted
      [laulaz]

    - Hide unwanted upgrades from site-creation and quickinstaller
      [boulch]

    - Add missing viewlet + reorder viewlets
      [boulch]

- imio.smartweb.common 1.0.2

    - Hide unwanted upgrades from site-creation and quickinstaller
      [boulch]

    - Add local manager role and sharing permissions rolemap
      [boulch]

    - Add help text on lead image fields
      [boulch]

    - Fix privacy views JS calls (sometimes called on Zope root instead of Plone root)
      [laulaz]

    - Add Subject keywords to SearchableText index
      [laulaz]


1.0.3-quick (2022-04-25)
------------------------

- imio.smartweb.core 1.0.7

    - Improve slide view html
      [thomlamb]

    - Clean core css
      [thomlamb]

    - Fix herobanner when there is a default (portal)page on site root or on partner sites
      [boulch]

    - Hide unwanted upgrades from site-creation and quickinstaller
      [boulch]

    - Move local manager role and sharing permissions to imio.smartweb.common
      Use new common.interfaces.ILocalManagerAware to mark a locally manageable content
      [boulch]

    - Add hero banner feature
      [boulch]

- Use released version for collective.z3cform.select2
  [laulaz]


1.0.2-quick (2022-03-29)
------------------------

- imio.smartweb.core 1.0.6

    - Fix: Change Leaflet Tilelayer map for fix bad attribution url
      [thomlamb]

- Remove gunicorn timeout to allow long requests
  [laulaz]

- imio.smartweb.policy 1.0.4

    - Add etags userid and roles in caching configuration
      [sverbois, boulch]

    - Adapt ban_for_message to cover multi varnish servers and add http to correctly ban
      [boulch]

    - Allow some Python modules in RestrictedPython (code moved from smartweb.core)
      This is useful for collective.themefragments fragments
      [boulch]

- imio.smartweb.core 1.0.5

    - Add local permissions and a "Local Manager" role.
      Permissions : imio.smartweb.core.CanEditMinisiteLogo, imio.smartweb.core.CanManageSectionHTML
      [boulch]

    - Updated queries for search to only run with specific filters
      [thomlamb]

    - Handle inline SVG images for portal logo and minisite logo
      [laulaz]

    - Add show_items_lead_image attributes on files section.
      Add no-image css class in table template when there is no image to display
      [boulch]

    - Add sections to procedure content type to be similar as page content type
      [boulch]

    - Add a portrait mode on section contact leadimage
      [boulch]

    - Exclude parents (folders) messages to traverse into partners sites
      [boulch]

    - Exclude Footers from parent listings by default
      [laulaz]

- imio.smartweb.locales 1.0.1

    - Add missing translation for Local Manager & lead image portrait mode
      [laulaz]

- imio.smartweb.core 1.0.4

    - Improve leaflet css
      [thomlamb]

    - Change leaflet tilelayer style
      [thomlamb]

- imio.smartweb.policy 1.0.3

    - add logger to get some informations about BAN with Varnish
      [boulch]

    - Fix collective autoscaling default values
      [boulch]

- Switch collective.solr from auto-checkout to 9.0.0a6 pinned version
  [boulch]

- imio.gdpr 1.2.2

    - Remove plone.app.registry template override as it is now released:
      Plone 6.0.0a3 / plone.app.registry 2.0.0a7
      [laulaz]

    - Add specific controlpanel permission and give this permission to site administrator
      [boulch]


1.0.1-quick (2022-03-16)
------------------------

- imio.smartweb.common 1.0.1

    - Allow readers, editors and reviewers to see inactive (expired) contents
      [laulaz]

- Update collective.solr checkout revision to include inactive content fix
  [laulaz]

- Use https:// instead of git:// protocol
  See https://github.blog/2021-09-01-improving-git-protocol-security-github/
  [laulaz]

- imio.smartweb.core 1.0.3

    - Change leaflet style
      [thomlamb]

    - Adding info popup on leaflet marker
      [thomlamb]

    - Add correct href on search link for tab navigation
      [thomlamb]

- imio.smartweb.locales 1.0

    - Change 'minisite' to 'site partenaire' in French
      [laulaz]

    - Add icon field related translations
      [laulaz]

- imio.smartweb.common 1.0

    - Avoid traceback if @@get_analytics is called outside Plone site
      [laulaz]

- imio.smartweb.core 1.0.2

    - Add missing init file for faceted widgets
      [laulaz]

- imio.smartweb.policy 1.0.2

    - Add/install select2 widget for faceted
      [boulch]

    - Fix BAN request when we change a message
      [boulch, laulaz]

- Add pytest to verify policy is installed.
  [bsuttor]

- imio.smartweb.policy 1.0.1

    - Add missing zcml include of collective.autoscaling
      [laulaz]

    - Fix faceted criteria update when installing from code (without browser request)
      [laulaz]

- Use collective.recipe.template 2.2 to avoid use_2to3 errors on Github
  [laulaz]

- imio.smartweb.core 1.0.1

    - Removal of the pointer if it is located at Imio (event and library view)
      [thomlamb]

    - Added times and fixed date display for event views
      [thomlamb]

    - Override eea.facetednavigation select widget template.
      Display label as first value in select fields
      [boulch]

    - Add placeholder to faceted text search (xml) + upgrade step
      [boulch]

    - Fix : Add a missing tal instruction
      [boulch]

    - Use new icons radio widget to select SVG icon for links
      [laulaz]

    - Avoid problems with minisite & subsite simultaneous activation (for example,
      through a cached action)
      [laulaz]

- Improve docker HEALTHCHECK.
  [bsuttor]


1.0-quick (2022-02-23)
----------------------

- imio.smartweb.core 1.0

    - Add description in sendinblue section
      [boulch]

    - Add conditions on faceted and folder view (with images).
      When we select one of this view and if a content hasn't image we display a no-image class
      [boulch]

    - Fix css for news items
      [thomlamb]

    - Change event contact icon
      [thomlamb]

    - Override social tags generation to get scaled images instead of full size.
      We didn't override syndication to avoid any side effects in RSS / Atom
      [laulaz]

- imio.smartweb.policy 1.0

    - Install and set collective autoscaling with some default values
      [boulch]

- imio.smartweb.locales 1.0a16

    - Fix translation
      [laulaz]

- imio.smartweb.core 1.0a43

    - Limitate usage of site search settings to current website search
      [mpeeters]

- imio.smartweb.common 1.0a11

    - Load Analytics via JS call to avoid non-privacy aware caching
      [laulaz]

    - Change privacy views permissions to zope.Public
      [laulaz]

- imio.smartweb.core 1.0a42

    - Fix bad html link for news items
      [thomlamb]

    - Fix removed section subscriber. if we removed a folder, pages with sections stayed in catalog
      [boulch]

- imio.smartweb.core 1.0a41

    - Fix loadmore react views
      [thomlamb]

    - Update Axios module to 26.0
      [thomlamb]

    - Add AbortController to prevent unnecessary requests
      [thomlamb]

    - Use `use_site_search_settings` parameters by default to inherit query parameters from site search settings
      for `@search` endpoint
      [mpeeters]


1.0a19-quick (2022-02-14)
-------------------------

- imio.smartweb.core 1.0a40

    - Fix bug with react import img
      [thomlamb]


1.0a18-quick (2022-02-14)
-------------------------

- imio.smartweb.core 1.0a39

    - Fix missing value for placeholder
      [thomlamb]


1.0a17-quick (2022-02-14)
-------------------------

- imio.smartweb.core 1.0a38

    - Fix condition to display search items img
      [thomlamb]

- imio.smartweb.core 1.0a37

    - Fix problem with react event map
      [thomlamb]

    - Add background image for result search items
      [thomlamb]

    - Refactor all js indent
      [thomlamb]

    - Add placeholder class on contact logo & leadimage when they are empty
      [laulaz]

    - Change/fix max number (30) of possible sections in pages before paging
      [boulch]

    - Add new div with a nb-items-batch-[N] class
      to ease stylizing multi items templates (table, carousel)
      [boulch]

    - Fix bad css value
      [thomlamb]

- Fix some auto-checkout to revisions instead of branches
  [boulch]


1.0a16-quick (2022-02-11)
-------------------------

- imio.smartweb.core 1.0a36

    - Update e-guichet icon file & add new shopping icon
      [laulaz]

    - Change default value for batch size in files section
      [laulaz]

    - Improve css
      [thomlamb]

    - Avoid fetching contact from authentic source multiple times on the same view
      [laulaz]

- imio.smartweb.policy 1.0a17

    - Send BAN request after a messageviewlet creation / modification / removal
      [laulaz]

- imio.smartweb.locales 1.0a15

    - Add new icons translations (e-guichet & shopping)
      [laulaz]


1.0a15 (2022-02-10)
-------------------

- imio.smartweb.core 1.0a35

    - Use css class & background style also on footers sections
      [laulaz]

    - Correction of spelling mistakes
      [thomlamb]

    - Get events with new event_dates index
      [laulaz]

    - Change footer markup to have only one row
      [laulaz]

    - Add new e-guichet icon
      [laulaz]

    - Remove GDPR link from footer (it is already in colophon)
      [laulaz]

    - Restore removed class to help styling carousel by batch size
      [laulaz]

- imio.smartweb.common 1.0a10

    - Hide ical import related actions
      [laulaz]


1.0a14-quick (2022-02-10)
-------------------------

- imio.smartweb.policy 1.0a16

    - Add imio.prometheus dependency to get metrics view.
      [bsuttor]

- Up RelStorage to 3.4.5
  [laulaz]


1.0a13 (2022-02-09)
-------------------

- imio.smartweb.core 1.0a34

    - Fix missing permissions to add footer
      [laulaz]

    - Fix default item view for a collection when anonymous
      [laulaz]

    - Fix double escaped navigation items in quick accesses
      See https://github.com/plone/plone.app.layout/issues/280
      [laulaz]


1.0a12-quick (2022-02-08)
-------------------------

- imio.smartweb.core 1.0a33

    - Fix search axios to not fetch with no filter set
      [thomlamb]

- imio.smartweb.core 1.0a32

    - Change Youtube & Parking base icons, and add Twitter
      [laulaz]

    - Add id on sections containers to ease styling
      [laulaz]

    - Be sure to reindex the container (& change modification date for cachinig) when
      a page has been modified
      [laulaz]

    - Reorder SectionContact template + modify some translations
      [boulch]

    - Fix generated url for search results
      [thomlamb]

    - Unauthorize to add imio.smartweb.SectionSendinblue on a Page but authorize it on PortalPage.
      [boulch]

    - Include source item url for `@search` service results
      [mpeeters]

    - Enforce using SolR for `@search` service
      [mpeeters]

    - Fix translation domain for event macro
      [laulaz]

- imio.smartweb.locales 1.0a14

    - Add social network translation
      [laulaz]


1.0a11-quick (2022-02-04)
-------------------------

- imio.smartweb.policy 1.0a15

    - Activate plone.app.caching.moderateCaching.lastModified
      [sverbois, laulaz]

    - Use auto-checkout for collective.z3cform.select2 (Plone 6)
      [laulaz]

- imio.smartweb.locales 1.0a13

    - Add event dates related translations
      [laulaz]

- imio.smartweb.core 1.0a31

    - Disable sticky map on mobile
      [thomlamb]

    - Refactor : Displaying dates from section event is now in a macro to have more html flexibility
      [boulch, laulaz]

- imio.smartweb.locales 1.0a12

    - Add e_guichet view and taxonomies instance behaviors translations
      [laulaz]

- imio.smartweb.policy 1.0a14

    - Add collective.z3cform.select2 as a dependency
      [boulch]

- imio.smartweb.core 1.0a30

    - Allow to set instance behaviors on page or on procedure objects
      [boulch, laulaz]

    - Improve react vue for mobile
      [thomlamb]

    - Change static js and css for mobile responsive search
      [thomlamb]

    - Simplifying faceted macros
      [boulch]

- imio.smartweb.core 1.0a29

    - Fix error in navigation when filtering on workflow state
      [laulaz]

    - Adapt faceted macros to discern section video and other contents. Fix video redirect link thanks to css.
      [boulch]

- imio.smartweb.policy 1.0a13

    - Upgrade step : Reload portal types to add imio.smartweb.listing behavior on links
      [boulch]

    - Patch ALL caching operations to add Cache-Control header even when
      intercepting a 304 NOT MODIFIED
      [laulaz]

    - Update buildout to use Plone 6.0.0a3 packages versions
      [boulch]

- Update Sendinblue packages to use v3 API key
  [laulaz]

- imio.smartweb.common 1.0a9

    - Update buildout to use Plone 6.0.0a3 packages versions
      [boulch]

    - Remove unneeded override: it has been included in plone.app.z3c.form
      See https://github.com/plone/plone.app.z3cform/issues/138
      [laulaz]

- imio.smarweb.core 1.0a28

    - Fix navigation in subsites after navtree_depth property removal
      See https://github.com/plone/plone.app.layout/commit/7e2178d2ae11780d9211c71d8c97e4f81cd27620
      [laulaz]

    - Update buildout to use Plone 6.0.0a3 packages versions
      [boulch]

    - Allow collections as folders default view
      [laulaz]

    - Add links on folder titles in navigation
      [laulaz]

    - Fix double escaped navigation items
      See https://github.com/plone/plone.app.layout/issues/280
      [laulaz]

- Update Dockerfile to match Plone6 buildout
  PIP=21.3.1, ZC_BUILDOUT=3.0.0rc1, SETUPTOOLS=59.6.0, PLONE_MAJOR=6.0, PLONE_VERSION=6.0.0a3
  [boulch]

- By default, comment debug-products to avoid many pdb with solr
  [boulch]

- imio.smartweb.core 1.0a27

    - Add upgrade step to check contact itinerary if address is in visible blocks
      [boulch]

    - Contact itinerary go out of contact address. Itinerary is displaying thanks to a new visible_blocks option value
      [boulch]

    - Improve and resolv bug in load more in react vue
      [thomlamb]

    - Add new Sendinblue newsletter subscription section
      [laulaz]

    - disabling filter resets on search load (important, to settle a conflict with other react views)
      [thomlamb]

    - Precision so that the css of the search is unique to itself
      [thomlamb]

- imio.smartweb.policy 1.0a12

    - Patch terse caching operation to add Cache-Control header even when
      intercepting a 304 NOT MODIFIED
      [laulaz]

    - Fix client caching value in terseCaching (was different in upgrade step)
      [laulaz]

- imio.smartweb.locales 1.0a11

    - Add Sendinblue related translations
      [laulaz]

    - Change translation for short name
      [laulaz]

- Update buildout to use Plone 6.0.0a3 packages versions
  [boulch]

- Set zodb-cache-size and zeo-client-cache-size from env variables.
  [bsuttor]

- imio.smartweb.policy 1.0a11

    - Fix Plone translations override
      [laulaz]

- imio.smartweb.core 1.0a26

    - Disable input search limit
      [thomlamb]

    - Small correction of rendered data in views and scss
      [thomlamb]

    - Fix local search when no text in input
      [thomlamb]

- imio.smartweb.core 1.0a25

    - Avoid page reload after gallery spolight close
      [laulaz]

    - Fix default value for search filters
      [thomlamb]

    - Fix open_in_new_tab option for BlockLinks
      [laulaz]

    - Allow some python modules in restricted python (Usefull for collective.themefragments modules)
      [boulch]

    - Add offcanvas bootstrap component in a viewlet and inherit from search browserview
      [boulch, thomlamb]

    - Always keep (empty) placeholder div in carousel/table templates even if item has no image
      [laulaz]

    - Fix traceback when section selection target has no description
      [laulaz]

- Add products : collective.themefragments = 2.12
  [boulch]


1.0a10 (2022-01-26)
-------------------

- imio.smartweb.core 1.0a24

    - New react build
      [thomlamb]

    - Adding loadmore for react vue
      [thomlamb]

    - Improved query for search filters
      [thomlamb]

    - Link changes for search results.
      [thomlamb]

    - Update generated url for search items to match with react vue.
      [thomlamb]

    - Fix street address formatting (number after street name)
      [laulaz]

    - Add new css class in text section to stylize figure based on their size
      [boulch]

    - Add @@is_eguichet_aware view to get e-guichet configuration/connexion status
      [boulch]

- Update Dockerfile to match Plone6 buildout
  PIP=21.0.1, ZC_BUILDOUT=3.0.0b2, SETUPTOOLS=54.0.0A, PLONE_MAJOR=6.0, PLONE_VERSION=6.0.0a2
  [boulch]

- Use released version for pas.plugins.authomatic
  [laulaz]

- imio.gdpr 1.2.1

    - Add icons for control panel settings (Plone5 / 6 size)
      [boulch]

    - Override a plone.app.registry template to have structured (html) description
      [boulch]

- imio.smartweb.locales 1.0a10

    - Add / change cookies related translations
      [laulaz]

    - Update buildout to use Plone 6.0.0a2 packages versions
      [laulaz]

- imio.smartweb.common 1.0a8

    - Change colophon copyright position
      [laulaz]

    - Change cookies viewlet / overlay logic. We now show (simplified) overlay only
      to see detailed options about cookies because viewlet allows to Accept / Refuse
      all cookies directly
      [laulaz]

    - Add Cookies preferences link in colophon
      [laulaz]

    - Change some cookies-related texts
      [laulaz]

    - Fix iframes transform with existing classes or when there are several iframes
      [laulaz]

- iaweb.privacy 1.0a2

    - SUP-21477: Change default cookies texts
      [laulaz]

- imio.smartweb.policy 1.0a10

    - Update buildout to use Plone 6.0.0a2 released version
      [laulaz]

    - Get some missing upgrades steps from plone6 dev to plone6 released
      [boulch]

    - Load/register caching configuration + move upgrades steps in an upgrades folder.
      [boulch]

    - Remove client caching in terseCaching
      [sverbois]

- imio.smartweb.core 1.0a23

    - Update buildout to use Plone 6.0.0a2 released version
      [laulaz]

    - Avoid traceback when trying to display an empty schedule
      [laulaz]

    - Add breadcrumb to some select box in smartweb settings.
      [boulch]

- imio.smartweb.common 1.0a7

    - Update buildout to use Plone 6.0.0a2 released version
      [laulaz]

    - Remove portal messages from cookies settings overlay
      [laulaz]

- Use released version for collective.anysurfer & pas.plugins.imio
  [laulaz]

- Update buildout & packages to use Plone 6.0.0a2 released version
  [laulaz]


1.0a9-quick (2022-01-14)
------------------------

- imio.smartweb.common 1.0a6

    - Add cookies opt-in support for analytics and iframes
      [laulaz]

    - Override colophon viewlet to display legal mention, accessibility info and
      copyright links (dependency on imio.gdpr)
      [laulaz]


- imio.smartweb.core 1.0a22

    - Add dynamic style for leaflet. + general styles
      [thomlamb]


- imio.smartweb.locales 1.0a9

    - Add missing translations
      [laulaz]


- imio.smartweb.policy 1.0a9

    - Restore Plone colophon viewlet in footer
      [laulaz]


- Use released version for collective.complexrecordsproxy
  [laulaz]


- Switch collective.anysurfer & collective.autopublishing to master
  [boulch, laulaz]


1.0a8 (2021-12-16)
------------------

- imio.smartweb.common 1.0a5

    - Fix vocabulary term translation (missing lang)
      [laulaz]


- imio.smartweb.policy 1.0a8

    - Add caching configuration
      [sverbois]


- imio.smartweb.core 1.0a21

    - Adding load more button for react list element
      [thomlamb]

    - Improvement js of the Schedule popup
      [thomlamb]

    - Change image size scales (that were too small)
      [laulaz]

    - Add events dates in events section
      [laulaz]

    - Make HTML section folderish (can contain Images and Files)
      [laulaz]

    - Add description on HTML section
      [laulaz]

    - Section contact : Share address into 3 parts (street, entity, country) and display these parts into span
      [boulch]

    - Javascript refactoring
      [thomlamb]

    - Distribution of css in the global file
      [thomlamb]

    - Add global style for all component.
      [thomlamb]

    - Add removeAccents js for string url
      [thomlamb]

    - Add "with-background" css class on sections that have a background image
      [laulaz]

    - Add items category in news / events section
      [laulaz]

    - Add news items publication date in news section
      [laulaz]

    - Add option to display items descriptions in news / events / selection sections
      [laulaz]


1.0a7 (2021-12-08)
------------------

- Set threads to 2 to decrease connections to postgres cluster #WEB-3578.
  [bsuttor]


1.0a6 (2021-12-06)
------------------

- imio.smartweb.core 1.0a20

    - Change markup and css classes for carousel / table templates
      [laulaz]

    - Set SolR connections for external sources
      [mpeeters]

    - Add routing for react search vue.
      [thomamb]


1.0a5 (2021-12-01)
------------------

- imio.smartweb.core 1.0a19

    - Avoid an unwanted behavior with path index combined with SolR and virtual host
      [mpeeters]


- imio.smartweb.core 1.0a18

    - Avoid batching on vocabularies : contact categories and entity events
      [laulaz]

    - Add plone.shortname behavior on all sections
      [laulaz]

    - Restrict search inside minisites
      [laulaz]

    - Fix footer viewlet markup to be included in Plone footer
      [laulaz]

    - Add faceted layout class to body if a faceted layout is define.
      [boulch]


- imio.smartweb.core 1.0a17

    - Move background_style (img background) out of sections (section-container div) and put it in pages view (sortable-section div). This simplifying css styling.
      [boulch]

    - Split section macros to "manage macros" to manage sections and "title macros" to print sections title + add default Plone "container" css class.
      [boulch]

    - Change generated url for the news and event sections for compatibility with react router
      [thomamb]


1.0a4-quick (2021-11-26)
------------------------

- imio.smartweb.core 1.0a16

    - Add profile to handle bundles last_compilation dates
      [laulaz]

    - Add new css styles
      [thomlamb]

    - Udpate data for content items view
      [thomlamb]

    - Refactor css className
      [thomlamb]

    - Add moment js to parsed date
      [thomlamb]

    - New build of react vue
      [thomlamb]

    - Disallow hiding title on a collapsable section
      [laulaz]

    - Fix bootstrap classes for table batches
      [laulaz]

    - Can define specific events to get (instead of all events from an agenda)
      [boulch]

    - Use Swiper instead of Bootstrap carousel
      [thomlamb, laulaz]


- imio.smartweb.policy 1.0a7

    - Restore Default workflow on Link type
      [laulaz]

    - Change 'en-un-click' to ifind folder and add iam folder with some links + upgrade steps.
      [boulch]


- imio.smartweb.locales 1.0a8

    - Add missing translations
      [laulaz]


1.0a3 (2021-11-24)
------------------

- imio.smartweb.policy 1.0a6

    - Add upgrade to restrict collections views (will always be faceted layouts)
      [laulaz]


- imio.smartweb.locales 1.0a7

    - Add missing translations
      [laulaz]


- imio.smartweb.common 1.0a4

    - Add utility to get a vocabulary
      [boulch]


- imio.smartweb.core 1.0a15

    - Allow to override / limit icons TTW (portal_resources)
      [laulaz]

    - React Routge improvement
      [thomlamb]

    - Refactor css className
      [thomlamb]

    - fix a problem or react call the endpoint several times
      [thomlamb]

    - New react build
      [thomlamb]

    - Allow from 1 to 8 links per batch in links section
      [laulaz]

    - Add more icons and use English names and titles for icons
      [laulaz]

    - Change HTML field help to describe how to use it
      [laulaz]

    - Hide icons profile from installer
      [laulaz]

    - Fix banner not displaying in minisites
      [laulaz]

    - Remove "Hide/Display banner from this item" link on banner in Preview mode
      [laulaz]


- imio.smartweb.core 1.0a14

    - Force endpoints returning values as JSON
      [laulaz]

    - Update news root and refactor code
      [thomlamb]

    - prettify code and delete useless state
      [thomlamb]

    - Add responsible 16:9 ratio on embed videos
      [laulaz]

    - Add collapsable option for sections (click on section title opens section body)
      [laulaz]

    - Add SVG icon option for block links, with icon resolver and basic icons set
      [laulaz]

    - Cleanup useless code
      [laulaz]


- imio.smartweb.core 1.0a13

    - Change url for fetch search filters data.
      [thomlamb]


1.0a2 (2021-11-16)
------------------

- imio.smartweb.core 1.0a12

    - Add blocks / list faceted layouts and (automatic) criteria configuration for
      collections
      [laulaz]

    - Add new fields on rest views (event types, contact categories) to filter
      results and adapt endpoints
      [boulch]

    - Refactor folder views html code to simplify it & make it more efficient (no
      more waking up of objects)
      [laulaz]

    - Remove e_guichet action (replaced by generic account action) and add css class
      on all header actions
      [laulaz]

    - Add text on search link for acessibility
      [laulaz]

    - Adapt `@search` endpoint to be context based for SolR searches
      [mpeeters]

    - Change max results logic for a number of batches (collection / events / news)
      [laulaz]

    - Add React search view
      [tlambert]

    - Fix SearchableText indexing for links / video sections (new) descriptions
      [laulaz]

    - Define cropping scales for all contents / fields
      [laulaz]

    - Add/fix bootstrap classes on table / carousel views for batches
      [laulaz]

    - Change image scales for listing (liste) / blocks (vignette) view and table
      view (liste / vignette), depending on batch size
      [laulaz]

    - Change image scale (affiche) for sections background images
      [laulaz]

    - Use background images (instead of `<img>`) in table template
      [laulaz]

    - Add (rich) description on Video section
      [laulaz]

    - Change some fields titles
      [laulaz]

    - Fix @@search view (use ours instead of collective.solr)
      [laulaz]


- imio.smartweb.policy 1.0a5

    - Add cropping support on File content type
      [laulaz]


- imio.smartweb.common 1.0a3

    - Avoid traceback if configure_faceted is called on non-configured type (ex: on
      default collections at Plone install)
      [laulaz]


- imio.smartweb.locales 1.0a6

    - Add missing translations
      [laulaz]


1.0a1 (2021-11-05)
------------------

- Initial release
  [boulch]
