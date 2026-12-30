---
name: review-exercises
description: Review and test the user's solution to the coding exercises of a unit of the SLM project - run the tests, look for mathematical and numerical errors the tests miss, discuss with hints, never rewrite the solution. Use only when the user asks to review their code, e.g. "/review-exercises 1.3c" or "/review-exercises 1.3c gradient checker", or as a step of review-unit. Not for setting up an exercise (start-exercise), explorations without code or project milestones.
argument-hint: "[unit] [a few words to choose the exercise, if the unit has several]"
arguments: unit
---

# Review the exercises of unit $unit

Request: `$ARGUMENTS`. The first word is the unit. The rest, if any, describes the exercise.

**The code is the user's.** Say what is wrong and help them find it. Do not edit their solution, and do not show a corrected version unless they explicitly ask for it.

## Step 1. Choose what to review

List the exercises of the unit from section 4 of the subchapter's primer, and look at their folders. With a description, take the one it fits. Without, take all those the user has worked on, one at a time.

Stop and tell the user if:

- **The unit has no exercise.** For an exploration, point to `/review-unit`.
- **The folder does not exist:** point to `/start-exercise`.
- **Functions still raise `NotImplementedError`:** list them. Review the finished ones if the user wants to; the exercise stays in progress. If they are stuck, give one hint.

## Step 2. Run the tests

- `uv run pytest exercises/chNN-name`, then `uv run pytest` for the whole repository.
- Check with `git diff` and `git log` that the test file is still the one that was created. If the user changed it, ask why: the test may be wrong.
- If a test fails, find out why before saying anything: the solution, or the test itself. **If the test is wrong, say so and correct it:** tests are your part.

Do not start anything longer than a few minutes without asking.

## Step 3. Read and test further

Passing the tests is not enough. Read all the code, then try what the tests do not cover, **outside the repository**, in a temporary folder:

- **Mathematics:** does the code compute what the notes define? Axes, signs, constant factors, sum or mean, transposes, broadcasting that works by accident.
- **Gradients:** compare with centered finite differences in double precision, on random inputs, with several shapes. Every hand-written gradient must have such a test in the repository.
- **Numerics:** overflow, underflow, division by zero, loss of precision, wrong data type, very large and very small inputs.
- **Edge cases:** size 1, empty input if it makes sense, repeated values. Input modified without saying so.
- **Rules:** "Code rules" in `CLAUDE.md` and the README: libraries allowed in this chapter, no ready-made function that does the work, no import from another exercise or from `project/`.
- **Clarity:** names, shapes in comments where they help, needless loops. Mention only what matters, and as a suggestion.
- **The rest of the README:** questions, plots, measurements. Check that the conclusion follows from what is shown.

If a real error passes the tests, add a test that catches it, check that it fails on the current code for the right reason, and tell the user. The name and message of the test say what is wrong, not how to fix it.

## Step 4. Discuss

First the overall result: tests passed and failed, what is right. Then the problems, most serious first:

- For an error: describe an input and the wrong result it gives, then ask one question or give one hint. Stop and wait. One hint at a time.
- After each correction, run all the tests again.
- Ask the user to explain one important choice in their code ("why subtract the maximum here?"), even if everything passes: code can be right by luck.
- Show a solution only if they ask. Then explain it, and propose a small variant to write themselves.

If this shows a gap, propose an extra exercise or question ("Extra practice" in `plan/workflow.md`).

## Step 5. End

An exercise is finished when all tests pass, the README's other results are there and correct, and no error found in step 3 remains. Matters of style do not block it.

- Delete the temporary folder.
- Report: result, what was corrected and by whom, tests added, exercises of the unit that remain.
- **As a step of `/review-unit`, `/review-subchapter` or `/review-chapter`:** go back to it.
- **Alone:** do not tick the unit. Say that `/review-unit $unit` does the rest, once all its exercises are finished.
