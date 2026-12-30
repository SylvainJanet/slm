---
name: start-exercise
description: Set up one coding exercise of the SLM project - README, tests and empty functions, never the solution. Use only when the user asks to start or set up an exercise, e.g. "/start-exercise 1.3c" or "/start-exercise 1.3c gradient checker". Not for explorations without code, project milestones or reviewing a solution.
argument-hint: "[unit] [a few words to choose the exercise, if the unit has several]"
arguments: unit
---

# Set up an exercise of unit $unit

Request: `$ARGUMENTS`. The first word is the unit. The rest, if any, describes the exercise.

Create the folder of **one** exercise, ready to be solved. **The user writes the solution.** It must not appear in the repository, in the conversation, or indirectly in the tests.

Below, `NN` is the chapter on two digits, and `name` the exercise's short name in kebab-case.

## Step 1. Choose the exercise

A unit can contain several exercises. List those of the unit from section 4 of the subchapter's primer, with their state: not created, in progress (folder there, tests failing) or finished (tests passing).

| Situation | What to do |
|---|---|
| One exercise, no description, or a description that fits it | Take it |
| Several, and the description clearly fits one | Take that one |
| Several, no description, and all but one finished | Take the one left, and say so |
| Several, and the description is missing, unclear or fits more than one | List them with their state, recommend the next one, and ask. Create nothing |
| The description fits none | Say so, list them, and ask: another unit, or an extra exercise to add? Create nothing |

Match on meaning, not on exact words: "grad check" fits "Numerical gradient checker".

**An exercise that spans several units** has one folder, created at its first unit, with all its functions. Its README says which functions belong to which unit. At a later unit, create nothing: point to the folder and to the functions of that unit.

## Step 2. Check that it can start

Stop and tell the user, without changing anything, if:

- **The unit is missing, not listed in `plan/progress.md`, or contains no exercise.** Say which exercise comes next. An exploration has no code: point to section 4 of the primer. A project milestone is designed in plan mode, not here.
- **The subchapter was not prepared:** its primer does not exist. Point to `/start-subchapter`.
- **The exercise already exists:** its folder is there. Never overwrite it. Say what is in it and whether its tests pass. If a file is missing, offer to complete only that.
- **Something before it is not finished:** an earlier unit of the subchapter is unchecked, or another exercise of the same unit is in progress. Exercises are done one at a time, after the theory they use. Skipping an exercise of the same unit that is not created yet is fine: mention it. If the user explicitly decides to go ahead, continue, and record it in the session log.

If the user asks for an exercise that is not planned, first add it as described in "Extra practice" in `plan/workflow.md`.

Also run `git status`, and mention uncommitted changes.

## Step 3. Gather

- The exercise's specification in section 4 of the subchapter's primer, and the terms and questions around it.
- The user's notes for the subchapter: notation, what they found hard, what was corrected. Aim the exercise there if the specification leaves room.
- `exercises/README.md` (naming rules), and the most recent exercise as a model of style.
- `pyproject.toml`: available libraries. "Code rules" in `CLAUDE.md`: what is allowed in this chapter.

If the specification turns out to be wrong, too large for one unit or too vague, propose a correction and wait for the answer.

## Step 4. Design the tests with a private solution

1. Write your own solution **outside the repository**, in a temporary folder.
2. Write tests that check **results and properties**, not a way of writing the code:
   - values computed by hand or known from mathematics, with the calculation in a comment when it does not give the solution away;
   - properties (sums to 1, symmetry, invariance, shape);
   - edge cases: size 1, zeros, very large or very small values, whatever the theory warns about;
   - for a hand-written gradient: centered finite differences in double precision.
3. Never copy an expected value from your solution's output without an independent check.
4. The tests must not contain an implementation of what the user has to write. If a test needs a tool that is itself an earlier exercise, put a short version of that tool in the test file: exercises never import from each other.
5. Order the tests from simplest to hardest, with names and failure messages that say what is wrong, not how to fix it.
6. Fix the random seeds. Choose tolerances from the expected rounding error. The tests of one exercise run in a few seconds.

Then check the tests themselves:
- with your solution, they all pass;
- with each of two or three typical mistakes (wrong axis, missing term, unstable formula, ...), at least one fails.

## Step 5. Write the files

Folder `exercises/chNN-name/`:

- **`README.md`**
  - Goal: the one concept isolated here.
  - Concept: a short reminder, with links to the notes and to the primer. No derivation that the user is meant to find.
  - What to write: each function, its inputs and outputs with shapes, in the suggested order.
  - Rules: what may be used, and what may not when it would do the work instead of the user.
  - How to run: `uv run pytest exercises/chNN-name`, or one test with `-k`.
  - When it is finished: all tests pass, plus the questions, plots or measurements asked.
  - When stuck: ask for one hint.
- **`chNN_name.py`**: imports, then for each function its signature, a docstring (what it returns, shapes, assumptions) and `raise NotImplementedError`. No hint in comments.
- **`test_chNN_name.py`**: the tests.

File names are unique across all exercises. If the exercise is an experiment that tests cannot judge (a plot, a comparison), the README says what to predict, what to produce and what to observe; the tests cover only the functions behind it.

Then update:
- the primer: the "Folder" line of the exercise becomes a link;
- `plan/progress.md`: "Next step" is this unit, with the folder. The box stays unchecked: it is ticked when all the exercises of the unit are finished. Session log: one line, hours as reported or "not reported".

A new library needs the user's agreement first, then `uv add`.

## Step 6. Verify

- [ ] `uv run pytest exercises/chNN-name`: every test of a function to write fails with `NotImplementedError`, and nothing else.
- [ ] `uv run pytest` still collects everything: no name clash, no import error, earlier exercises still pass.
- [ ] With the private solution, tried outside the repository, all tests pass; with the typical mistakes, they do not.
- [ ] The solution is nowhere in the repository. Delete the temporary folder.
- [ ] Nothing in the README, docstrings or tests gives the solution away.
- [ ] Links work, and `git diff` shows only intended changes.

## Step 7. Report

Keep it short: the folder, what to write and in which order, the command that runs the tests, the time planned, and the exercises of the unit that remain. Say that the tests were checked against a solution and typical mistakes, without describing either. Say that all tests fail until the functions are written, which is expected.

Remind the user to update the claude.ai Project copies of the changed plan files. Then ask whether to commit, directly on `main` like the rest of this project.
