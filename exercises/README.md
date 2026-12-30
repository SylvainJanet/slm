# Exercises

One folder per exercise, named `chNN-name/`, where `NN` matches the chapter's
folder in `notes/`. Each contains a `README.md` (goal, concept, link to the
notes), the code and a test. It is created with `/start-exercise`, when its unit
is reached; its tests fail until the functions are written.

- Exercises never import from `project/`, or from each other.
- Python file names are unique across all exercises, for example
  `ch01_softmax.py` and `test_ch01_softmax.py`. Otherwise, when all tests run
  together, Python could reuse another exercise's file of the same name.

Run one exercise's tests with `uv run pytest exercises/chNN-name`.
