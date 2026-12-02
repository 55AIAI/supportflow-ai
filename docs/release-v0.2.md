# Portfolio release v0.2

Local verification: 2026-12-02, Windows, Python 3.13, Node.js 24, installed Chrome.

## Included changes

- Search resolves linked order references and products, customer names and codes;
  surrounding whitespace is ignored. Status filters include review and failed tickets.
- Owners create and edit all three knowledge categories in the UI, including a newly
  registered empty organization. Concurrent edits use document versions.
- Edited ticket replies survive navigation within the current app session. Unsent
  edits trigger an unload warning and an explicit logout confirmation. Reloading
  clears these memory-only drafts; no customer text is written to browser storage.
- Reply submission requires the observed ticket version, rejects stale/duplicate
  submissions, clears the sent draft and supersedes pending jobs and proposals.
- Proposal confirmation resets for each new proposal; expiry is displayed and enforced
  in the UI as well as by the existing server validation.
- Dialogs use the native modal layer, explicit initial focus, a keyboard focus loop,
  Escape handling and focus restoration. Form errors appear inside the dialog.
- The assistant displays the configured provider. The browser preview supports the
  new rules and reply flows while remaining explicitly simulated.
- A Windows demo launcher builds the UI and starts a local SQLite/inline-worker sandbox.

## Results

| Check | Result |
|---|---|
| Python unittest suite | 32 passed, 1 PostgreSQL integration test skipped |
| TypeScript + Vite production build | Passed |
| Alembic upgrade on a fresh SQLite database | Passed |
| Alembic metadata comparison | No new upgrade operations detected |
| pip dependency consistency | No broken requirements |
| npm audit for production dependencies | 0 vulnerabilities reported |
| Windows launcher (existing dependencies) | Built the UI and started the demo on port 5080 |
| Chrome desktop (1536×1024) and mobile (390×844) | Passed |
| Browser JavaScript/console errors | None in the checked scenarios |

Chrome exercised search, retention of manual drafts, analysis, source display,
confirmation reset after reanalysis, approval, reply, status filters, audit, all
12 deterministic policy scenarios, organization switching, viewer restrictions,
keyboard dialogs, literal HTML, mobile profile/logout, new account registration
and first rule creation/editing. The browser ran against the real FastAPI backend,
SQLite and the inline SQL worker, using the deterministic provider.

Local machine evidence is in ignored `qa/release-v0.2/` (result JSON and screenshots).
The committed screenshots show synthetic data. The existing CI browser script has
also been extended for search, draft retention, confirmation reset and keyboard focus.
It includes new-account registration and first rule creation/editing as well.

## Scope of readiness

This is a runnable portfolio/demo release. Docker was not running on the verification
machine, so PostgreSQL/Redis/Celery and the Docker build were not revalidated locally.
The CI workflow retains those checks; its current result must be observed after pushing
these changes. Live Ollama inference was not run. Existing deployment requirements,
including shared limits, demo retention, HTTPS and operational monitoring, still apply
before exposing a production service publicly.

## Publication

The interactive browser-only demo is published from the repository at
https://55aiai.github.io/supportflow-ai/. Its GitHub Pages workflow waits for
the full SupportFlow checks workflow. It contains only synthetic browser-local data;
the FastAPI/PostgreSQL application is available through the repository setup.
The former Sites project was unavailable in the currently connected account,
so this release uses GitHub Pages for the employer-facing link.
