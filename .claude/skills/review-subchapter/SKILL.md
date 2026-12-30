---
name: review-subchapter
description: Check a whole subchapter of the SLM project once all its units are reviewed - review the notes as a whole, verify that everything in the primer is covered, quiz the user in chat without notes with mostly new questions, give new exercises where relevant, then add the questions, exercises and answers to the notes. Use only when the user asks to review, check or be quizzed on a subchapter, e.g. "/review-subchapter 0.1". For one unit use review-unit. For the last subchapter of a chapter, or a whole chapter, use review-chapter.
argument-hint: "[subchapter, e.g. 0.1]"
arguments: subchapter
---

# Review subchapter $subchapter

The units were reviewed one by one. This check asks something else: does the user understand the subchapter **as a whole**, well enough to use its ideas in a situation they have not seen? The next subchapter relies on the result.

Below, `N.M` is the subchapter and `NN` the chapter on two digits. The review takes many messages: at each stop, end the message and wait. The order is fixed: notes, coverage, quiz, exercises, and only then writing.

## Step 1. Check that it can be reviewed

Read `plan/progress.md`, the primer `plan/primers/chNN-M-*.md`, the whole notes file, `notes/glossary.md`, `notes/references.md`, the rows of N.M in the chapter primer (readings, coverage), and `git status`.

Stop and tell the user, without changing anything, if:

- **The number is missing or not listed** in `progress.md`. For a unit such as 0.1c, point to `/review-unit`.
- **A unit is not ticked.** List the units left, and point to `/review-unit`.
- **The check is already ticked.** Say so, and ask whether to quiz again. New questions are then added after the existing ones.
- **It is the last subchapter of the chapter.** It is checked together with the whole chapter: point to `/review-chapter`.

## Step 2. Review the notes as a whole

Read the file from start to finish, as someone who knows nothing about the subject would. Look for what the review of a single unit cannot see:

- two parts that contradict each other, or use different words or symbols for the same thing;
- a term used before it is defined, or a link missing between two units;
- a statement of an early unit that a later one makes false or imprecise;
- an error, a copied passage, an unanswered question, a broken link.

Verify facts and numbers instead of trusting them because they were already reviewed.

## Step 3. Check that the primer is covered

Go through the primer item by item, and find where the notes, the glossary or the references deal with each one:

| In the primer | Covered when |
|---|---|
| Goal, idea in one paragraph | The notes allow the user to do what the goal says |
| Terms (section 2) | In the glossary, and used correctly in the notes |
| Units (section 3) | Every reading is done, and its main ideas are in the notes |
| Explorations and exercises (section 4) | Every case has a prediction, an observation and an explanation, or the user decided to do otherwise (session log); every test passes |
| Common mistakes (section 5) | The notes make clear why each one is wrong |
| Questions (section 6) | Each has a final answer. *Understanding* questions left for the check are asked in the quiz |
| Concepts given to N.M in the chapter primer (section 3) | In the notes |

Report steps 2 and 3 together, briefly: what is wrong, what is missing, and where. Do not list what is fine, only say how much was checked. **If a gap or an error is on a point the quiz can test, do not explain it: name the place, and put the point in the quiz.**

Then settle each point with the user:

- **Slip of form, glossary entry or reference missing:** correct it yourself and say so.
- **Error or gap in the content:** the user corrects it, with hints if needed. In a part that you wrote, propose the correction.
- **Something important was never studied:** the check stops here. Propose an extra question, exercise or unit ("Extra practice" in `plan/workflow.md`).

Wait until this is settled, then ask whether the user is ready for the quiz, notes closed.

## Step 4. Prepare the quiz and the exercises, privately

List the ideas of the subchapter: the goal, each unit, each common mistake, and the links between units. Each idea must be tested by at least one question or exercise; one can test several.

**Questions**

- **Mostly new questions.** Do not repeat or merely reword those of the primer or the notes. Ask an old one only if it was left for the check, or if its review was difficult, and then change the case.
- **They test understanding, not memory of a sentence.** Vary the forms: predict what happens in a new situation; find the error in a false statement; compute on a small case; explain to a beginner; compare two things that are easily confused; say what would change if one element were different; connect two units.
- **At least one links the whole subchapter together,** and one prepares the next, without needing anything not yet taught.
- **Include the difficult points:** those of the unit reviews, and those of steps 2 and 3.
- **From easy to hard.** As many as the ideas require, usually 8 to 12.

**Exercises,** when the subchapter teaches something to *do*: calculate, prove, observe or program. A question asks for a few sentences; an exercise asks for work with a result that can be checked. If nothing suits, give none, and say so in one line: do not invent one to fill a list.

| Kind | When | Form |
|---|---|---|
| On paper | The subchapter has formulas, proofs or calculations | A calculation or a short proof, 5 to 15 minutes, answered in the chat |
| Exploration without code | A tool was used, or shows an idea well (the only kind besides paper in Chapter 0) | New inputs in a tool already used: predict first, then observe and explain |
| Code | From Chapter 1, when the subchapter had coding exercises | One short function or program, 30 minutes at most |

- One to three, new, not a variant that can be solved by copying an earlier solution. The best ones combine ideas from several units.
- Only libraries and ideas already met. "Code rules" in `CLAUDE.md` apply.

For each question and exercise, write your own answer privately, recompute every number, and check that it can be found from the subchapter and the earlier ones alone. If it relies on the behaviour of a tool, run it with the same inputs and settings.

Tell the user only the number of questions, and the number, kind and time of the exercises. Write neither the list nor the answers in the chat or in a file: the user would see them.

## Step 5. Quiz, one question at a time

The user answers without notes, in the chat. For each question:

1. Ask it, alone, with its number (`3/10`), and wait. Give no hint in the wording, and do not say which unit it comes from.
2. Say plainly whether the answer is correct, incomplete or wrong. If it is correct, move on at once, adding a precision only if it matters.
3. Otherwise discuss it as in step 3 of `/review-questions`: one hint at a time, the explanation after about three or if the user asks, then **a different case** to verify that it is understood.
4. If the user does not know, that is an answer: start with a hint.

Adapt as you go: if an answer reveals a confusion, add a question on it later in the quiz, and say that the total changed. If the user disagrees, check first whether they are right. If a question was ambiguous, say so, and replace it.

If the user wants to stop before the end, write what is already settled as in step 8, leave the check unticked, and note in "Next step" of `progress.md` which ideas are left to test, without giving the answers.

## Step 6. Exercises, one at a time

After the quiz. The user works without their notes, but may use the documentation of Python and its libraries.

- **On paper:** state it in the chat and wait. Check the reasoning, not only the result.
- **Exploration:** give the tool, the exact inputs and the settings. Wait for the prediction **before** the user looks, then for the observation and its explanation.
- **Code:** this can last longer than the conversation, so first write the settled questions in the notes (step 8), and say in "Next step" of `progress.md` that this exercise is in progress. Then:
  1. create it as in steps 4 to 6 of `/start-exercise` (private solution, tests, README, empty functions), in the folder `exercises/chNN-check-M-<name>/`, with Python files `chNN_check_M_<name>.py` and `test_chNN_check_M_<name>.py`. There is no block to update in the primer;
  2. stop, and let the user write the solution;
  3. review it as in steps 2 to 5 of `/review-exercises`.

Discuss errors as in step 5: one hint at a time. After an explanation, give a small variant to do alone. Never write the user's solution.

## Step 7. Give the result

- **Passed:** every idea was answered correctly, alone or after discussion followed by a different case solved without help, and every exercise is finished.
- **Not passed:** an idea on which the next subchapters rely is still not understood. Say which one and which passage to study again, and propose extra practice. The check stays unticked; the next time, quiz only on what failed and what depends on it, with new questions and exercises.

Say honestly what is solid and what is fragile. Do not call something understood because it was explained.

Then ask for further questions, and settle each one as in step 6 of `/review-unit`.

## Step 8. Write the questions, exercises and answers in the notes

Only now (or before a coding exercise, for the questions), and after making sure the file is saved. In the section "Check" of the notes, under "Questions", add every settled question of the quiz:

```markdown
<details>
<summary>C1. <Question></summary>

<Answer>

</details>
```

- Numbers are `C1`, `C2`, ...: a separate sequence, so that the numbers of the primer's questions do not change.
- The question is worded as finally asked, understandable alone. If a follow-up case brought something new, add it as a question of its own.
- The answer follows step 4 of `/review-questions`: the user's words first, completed by what the discussion brought. If the first answer was wrong in an instructive way, end with one sentence: "Easy to get wrong: ...".
- A question of the primer that was left for the check is answered at its own place, not here.

**Exercises** go in a section "Exercises" at the end of "Check", with the next heading number, created only if there are any. They are numbered `E1`, `E2`, ..., in the same `<details>` format:

- *on paper:* the statement, then the solution, starting from the user's;
- *exploration:* the inputs and settings, the user's prediction as they gave it, the observation, the explanation;
- *code:* the goal, a link to the folder, and what it showed. Never the code itself.

If the quiz showed that a passage of the notes is unclear or incomplete, propose the correction. Update the glossary and the references as in step 7 of `/review-unit`.

## Step 9. Progress

- **Time:** as in step 8 of `/review-unit`: the user gives the time of the check, never estimate it. It goes in the title of the section "Check" of the notes and at the end of the line of the check in `progress.md`; then update the sums of the subchapter and the chapter. If a unit still has no time, ask for it now.
- **`plan/progress.md`:** tick the check if it is passed. Update "Current", "Next step" (`/start-textbook N.M`: the textbook section comes before the next subchapter), the times and the session log: result, number of questions and exercises, difficult points to ask again in the chapter's final check, what you wrote.
- **`plan/sources.md`:** every item of N.M is `done`, or its new place is written there.
- Parked questions raised here are in `progress.md`, with their chapter.

## Step 10. Verify, report, commit

- [ ] Every row of the table of step 3 was checked, and every idea of step 4 was tested.
- [ ] Every question of the quiz and every exercise is in the notes, with an answer discussed with the user.
- [ ] If there is a coding exercise: `uv run pytest` passes, and no private solution is left in the repository.
- [ ] As many `<details>` as `</details>`, an empty line after `</summary>` and before `</details>`, no backticks inside `<summary>`. Links resolve.
- [ ] No copied passage. Every unit and the check have a time, and the sums are right everywhere.
- [ ] `git diff` shows only intended changes, and no text of the user's lost by accident.

Report briefly: the result, what is solid, what to look at again, and the next step, `/start-textbook N.M`. Remind the user to update the claude.ai Project copies of the changed plan files.

Then ask whether to commit, directly on `main`, as "Complete subchapter $subchapter: <title>". Do not push, and do not start the next subchapter.
