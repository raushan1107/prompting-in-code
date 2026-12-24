# Practice files

All names, companies, figures, IDs, hostnames, email addresses and scenarios in this folder are fictional and created for training (Ledgerly, PayRail and Project Atlas do not exist). The files contain no real production code, credentials or customer data, and are safe for practice in any approved tool. They do not represent company policy or legal advice.

| File | What it is | Used in |
|---|---|---|
| `incident-review-notes.txt` | Incident review notes with a guess, a "maybe" date and an undated claim | Lab 01 · 1.1, Lab 02 · 2.1, Lab 04 · 4.3 |
| `incident-thread.txt` | Five emails with PayRail about late webhooks | Lab 01 · 1.3, Lab 02 · 2.2 |
| `release-commits.txt` | git log for v2.15.0 with internal and customer-facing commits | Lab 02 · 2.3 |
| `api-spec.yaml` | OpenAPI excerpt for the Invoices API | Lab 02 · 2.4, Lab 04 · 4.4 |
| `legacy_invoice.py` | 2019 invoice-total function with smells and hidden rules | Lab 02 · 2.5, Lab 04 · 4.1 and 4.3 |
| `bug-reports.csv` | Ten bug reports to triage, one carrying a prompt injection | Lab 03 · 3.1, Lab 04 · 4.6 |
| `latency-metrics.csv` | Five days of endpoint latency, cache hit rate and releases | Lab 03 · 3.2 and 3.4 |
| `migration-plan.md` | Project Atlas database migration plan with hidden risks | Lab 03 · 3.3 |
| `feature-brief.txt` | Late-payment reminders brief with open questions | Lab 03 · 3.5 |
| `coding-standards.md` | Engineering standards excerpt (logging, dependencies, AI-assisted code, testing) | Lab 03 · 3.6, Lab 04 · 4.2 |
| `error-log.txt` | Logs and a traceback for the PDF export failures | Lab 04 · 4.3 |
| `pr-diff.patch` | PR #412 "Add invoice search" with planted problems | Lab 04 · 4.2 |
| `schema.sql` | customers, invoices, payments tables | Lab 04 · 4.5 |

Tip: copy the folder into an empty scratch repository to practise with `#file` in GitHub Copilot Chat or with a coding agent, away from any real codebase. For the Python labs, put `legacy_invoice.py` in a `billing/` folder with an empty `__init__.py`, and run tests with `python -m pytest -q` from the repository root so the `billing` package imports (a bare `pytest -q` can fail with `ModuleNotFoundError`). On Windows, Lab 03 · 3.5 also needs `python -m pip install tzdata`.
