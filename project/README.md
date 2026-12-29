# Project

The actual model. Work starts in Chapter 4; until then this is an empty skeleton.

| Path | Content |
|---|---|
| `src/slm/` | Source code, imported as `slm`; grows chapter by chapter |
| `tests/` | Tests, including reference outputs saved from exercises |
| `configs/` | One configuration file per experiment |
| `experiments/` | One folder per training run: settings, results, samples |

The project never imports from `exercises/`. Datasets, checkpoints and token
files are never committed.
