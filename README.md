# Prompting in Code: The Prompt Engineering Handbook for Developers

**Read it online: https://raushan1107.github.io/prompting-in-code/**

A free, practical prompt engineering handbook for getting reliable, review-ready output from ChatGPT, Claude, GitHub Copilot, coding agents (Copilot agent mode, Claude Code and others) and the LLM APIs. It covers the RTF, CO-STAR, Microsoft four-part, RISEN and CRIT prompt frameworks, few-shot prompting, prompt chaining, structured output, system prompts, agent loops, prompt injection and verification of AI-generated code, with hands-on labs and expected outputs.

Written by **Raushan Ranjan (MCT)**: [LinkedIn](https://www.linkedin.com/in/raushanranjan/) · [GitHub](https://github.com/raushan1107)

It is for people who build, test and run software: backend and frontend developers, testers and QA engineers, DevOps and SRE engineers, data engineers, tech leads and engineers starting to build LLM features. The core idea: write prompts like specs, not wishes. AI drafts, you review and merge.

Companion edition for non-technical colleagues: [Prompting at Work](https://raushan1107.github.io/prompt-engineering-handbook/).

## How the handbook is organised

| Part | What it holds |
| --- | --- |
| **I · Read** | Before You Begin, then four modules of explanation with diagrams, definitions, developer examples and a self-check |
| **II · Practise** | A workbook lab for each module. Every exercise gives the problem, the file, how to give it to the assistant (paste it in chat, attach it in the IDE with `#file`, or brief a coding agent or the API), the prompt, and the expected output |
| **III · Keep** | Concept map (expandable tree of every idea), prompt library, prompt packs, frameworks card, safe-use and verification card, thirty-day practice plan, glossary, references and facilitator notes |

The modules:

1. Foundations of Generative AI and the Developer's AI Toolkit
2. Anatomy of an Effective Prompt (RTF, CO-STAR, Microsoft's four parts, RISEN, CRIT)
3. Prompting Techniques, Patterns and Limitations (few-shot, chaining, structured output, agents, prompt injection, verification)
4. AI in Action: The Developer Workflow and Capstone

Each module and its lab can be used on its own, so a trainer can cover any part of the path in any sitting. All examples follow one fictional team: the payments platform team at Ledgerly, an invoicing SaaS.

## Run locally

No build step or package install is needed. Serve the folder with any static server so the copy buttons and downloads work:

```bash
cd prompting-in-code
python -m http.server 8000      # or: npx serve .
```

Open <http://localhost:8000>.

## Publish with GitHub Pages

1. Create a repository and copy all files in this folder to its root.
2. Commit and push to `main`.
3. In **Settings → Pages**, choose **Deploy from a branch**, then `main` and `/ (root)`.

## Folder map

```text
.
├── index.html                   # home: map of the handbook
├── modules/                     # Part I · Read
│   ├── 00-before-you-begin.html
│   ├── 01-foundations.html
│   ├── 02-prompt-anatomy.html
│   ├── 02b-input-and-iteration.html
│   ├── 03-techniques.html
│   ├── 03b-agents-and-injection.html
│   ├── 03c-verification-and-practice.html
│   └── 04-ai-in-action.html
├── labs/                        # Part II · Practise
│   ├── lab-01.html … lab-04.html
├── practice-files/              # fictional Ledgerly files used in the labs
│   ├── incident-review-notes.txt        # incident review notes (guesses, a "maybe" date)
│   ├── incident-thread.txt      # email thread with PayRail about late webhooks
│   ├── release-commits.txt      # git log for v2.15.0
│   ├── api-spec.yaml            # OpenAPI excerpt for the Invoices API
│   ├── legacy_invoice.py        # 2019 invoice-total function with hidden rules
│   ├── bug-reports.csv          # ten bug reports, one carrying a prompt injection
│   ├── latency-metrics.csv      # five days of endpoint latency and cache hit rate
│   ├── migration-plan.md        # Project Atlas database migration plan
│   ├── feature-brief.txt        # late-payment reminders brief
│   ├── coding-standards.md      # engineering standards excerpt
│   ├── error-log.txt            # logs and a traceback for PDF export failures
│   ├── pr-diff.patch            # PR #412 "Add invoice search"
│   └── schema.sql               # customers, invoices, payments tables
├── practice-files.html
├── concept-map.html             # Part III · Keep: expandable concept tree
├── prompt-library.html
├── prompt-packs/                # copy-ready prompt text files
│   ├── quick-prompts.txt        # RTF prompts for everyday checkable tasks
│   ├── copilot-prompts.txt      # GitHub Copilot Chat prompts with #file, #selection, slash commands
│   ├── agent-briefs.txt         # RISEN briefs for coding agents
│   └── high-stakes-prompts.txt  # CRIT prompts for design, security and incidents
├── checklists/                  # printable frameworks card and safety card
├── glossary.html
├── references.html
├── facilitator-notes.html
├── sitemap.xml, robots.txt, llms.txt   # search and AI-crawler discovery
└── assets/
    ├── css/site.css
    ├── img/{og-card.png, favicon.svg}
    └── js/{site.js, prompts.js}
```

## Safety note

All practice data is fictional. When working on real tasks, use only approved tools on work accounts and follow your organisation's policy. Never paste secrets (API keys, tokens, passwords, connection strings, `.env` files, private keys), customer personal data, production logs containing personal data, database exports, or code under a licence or NDA that forbids sharing into an unapproved AI service. Never let an agent run with production credentials, review every command it proposes, and confirm every package it suggests exists and is the real one. The person who merges is accountable.

## Licence and citation

Cite as: Ranjan, R. (2026). *Prompting in Code: The Prompt Engineering Handbook for Developers.* https://raushan1107.github.io/prompting-in-code/

Product names are trademarks of their owners. This handbook is not affiliated with Microsoft, GitHub, OpenAI or Anthropic.
