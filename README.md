# SLM

A small language model built from scratch, to understand how LLMs are made.

| Folder | Content |
|---|---|
| `plan/` | Roadmap, workflow, progress and chapter primers |
| `notes/` | My study notes, with glossary and bibliography |
| `textbook/` | The book made from the notes: [read the PDF](textbook/textbook.pdf), or [build it](textbook/README.md) from its LaTeX source. Its commands, with examples: [design.pdf](textbook/design.pdf) |
| `exercises/` | Small self-contained exercises, one folder each |
| `project/` | The actual model (from Chapter 4) |

## Setup (Windows)

Install [uv](https://docs.astral.sh/uv/), which manages both Python and the
libraries, then open a new terminal:

```powershell
winget install --id=astral-sh.uv -e
```

From the repository root:

```powershell
uv sync            # install Python and the exact library versions in uv.lock
uv run pytest      # run the tests
uv run jupyter lab # open notebooks
```

Until the first exercise exists, pytest reports "no tests ran". That is expected.

## Licences

| Content | Licence |
|---|---|
| Code: `exercises/`, `project/`, `textbook/exercises/` | [GNU GPL v3](LICENSE) |
| The rest of `textbook/` | [CC BY-SA 4.0](textbook/LICENSE) |
| `notes/`, `plan/` and everything else | None for now: all rights reserved |

Quotations and figures by others belong to their authors and are not covered.
