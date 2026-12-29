# SLM

A small language model built from scratch, to understand how LLMs are made.

| Folder | Content |
|---|---|
| `plan/` | Roadmap, workflow, progress and chapter primers |
| `notes/` | My textbook, with glossary and bibliography |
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
