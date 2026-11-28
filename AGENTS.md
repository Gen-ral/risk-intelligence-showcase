# Agent Instructions

## Project context

This repository is being rebuilt as a credit risk intelligence project. Python is the primary environment for data ingestion, validation, cleaning, feature engineering, and analysis. Power BI is the primary tool for data visualisation and business-facing reporting.

The dataset is synthetic and intended for educational and portfolio purposes only. Do not present outputs as real-world lending decisions or production credit assessments.

## Working principles

- Understand the existing project structure and requirements before changing files.
- Ask clarifying questions when business definitions, assumptions, or acceptance criteria are unclear.
- Prefer reproducible, documented Python workflows over manual data transformations.
- Keep analytical logic separate from visualisation and presentation logic.
- Validate data and explain material assumptions before interpreting results.
- Do not invent findings, business rules, or dataset properties.
- Add or update tests when changing analytical or data-processing logic.
- Keep changes focused, explain trade-offs, and document significant architectural decisions.
- Never commit secrets, credentials, personal data, or generated files unless explicitly required.

## Agent skills

### Issue tracker

Use GitHub Issues to capture project requirements, bugs, technical tasks, and decisions. See `docs/agents/issue-tracker.md`.

### Domain docs

This repository uses a single shared domain context. Consult `GLOSSARY.md` for terminology and `docs/adr/` for architectural decisions. See `docs/agents/domain.md`.
