# Domain Documentation

This repository uses a single shared domain context.

## Sources of truth

- `GLOSSARY.md`: definitions of business, credit risk, and technical terms.
- `docs/adr/`: accepted architectural decisions and their rationale.

## Working rules

- Check existing terminology before introducing new domain language.
- Keep business definitions consistent across Python, data models, and Power BI.
- Record significant architectural decisions as ADRs.
- Do not silently change an established business definition.
- Update the glossary when new agreed terminology is introduced.
- Distinguish business assumptions from facts established by the data.
