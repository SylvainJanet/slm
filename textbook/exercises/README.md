# Exercises of the textbook

One folder per code exercise, `chNN-name/`, with two versions:

- `problem/`: a README, the functions to write (empty) and their tests, which
  fail until the functions are written;
- `solution/`: the same files, with a proposed solution.

Run the tests of one version, from the root of the repository:

```powershell
uv run pytest textbook/exercises/chNN-name/problem
```

Test one version at a time: both have the same file names. For the same reason,
`uv run pytest` alone does not run them.

Code under the [GNU GPL v3](../../LICENSE).
