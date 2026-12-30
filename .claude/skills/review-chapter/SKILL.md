---
name: review-chapter
description: Final check and closing of a whole chapter of the SLM project, once its last subchapter (the summary) is done - verify that everything the roadmap asks is covered, test the user in chat without notes on every concept and on the links between subchapters, check each "Done when" criterion with evidence, add the questions and answers to the notes, then close the chapter. Use only when the user asks to review, check, test or close a chapter, e.g. "/review-chapter 0". For one subchapter use review-subchapter, for one unit review-unit.
argument-hint: "[chapter number, e.g. 0]"
arguments: chapter
---

# Review and close chapter $chapter

Each subchapter has passed its own check. This one asks what those could not: **does the user see the chapter as one whole, remember all of it, and meet the roadmap's criteria?** The next chapter starts only if the answer is yes.

Below, `N` is the chapter, `NN` its number on two digits, and `N.L` its last subchapter, the one that sums up. The review takes many messages, often more than one session: at each stop, end the message and wait. The order is fixed: completeness, test, exercises, criteria, writing, closing.

## Step 1. Check that it can be reviewed

Read `plan/progress.md` and run `git status`. Stop and tell the user, without changing anything, if:

- **The number is missing, or the chapter is not in progress.** For 0.1 point to `/review-subchapter`, for 0.1c to `/review-unit`. If the chapter is already "done", ask whether they want to be tested again; then do steps 4 to 9 only.
- **A subchapter has not passed its check,** or a unit of N.L is not ticked. List what is left, with the command for each.
- **N.L contains something new to study.** It must only sum up: propose to move that content to another subchapter first.

If "Next step" says that this review was interrupted, resume where it says.

## Step 2. Gather

- The chapter in `plan/roadmap.md` (questions, concepts, sources, exercises, milestone, notes to write, "Done when"), and its rows in "Postponed content" and "Deferred decisions".
- The chapter primer `plan/primers/chNN.md`, whole, and the primers of its subchapters.
- **All the notes of the chapter,** `notes/glossary.md`, `notes/references.md`, and the READMEs of its exercises.
- Its items in `plan/sources.md`, and in `progress.md` the parked questions due in this chapter and the session log: it names the difficult points.

## Step 3. Check that the chapter is complete

| What | Complete when |
|---|---|
| Concepts of the roadmap, coverage tables of the primer (section 3) | Each is explained in the notes and has a glossary entry |
| Questions of the roadmap's chapter | The notes answer each one |
| Exercises, extras, project milestone | Finished, `uv run pytest` passes; extras may be dropped by the user's decision |
| Notes to write | They exist and are not empty |
| `sources.md`, "Postponed content" | Every item due here is `done`, moved or skipped, with a reason |
| "Parked questions", "Deferred decisions" | Every one due here is answered or taken |
| "Still open" (section 7 of the primer) | No row is `open` |

Then read the notes of all the subchapters in a row, and look for what the review of one subchapter cannot see: the same thing under two names or symbols, contradictions, an early simplification that was never corrected, a link between two subchapters that is nowhere explained.

Report briefly what is wrong or missing, and where. **If it is on a point that the test can cover, name the place without explaining it,** and put the point in the test. Settle each point as in step 3 of `/review-subchapter`. If something important was never studied, the review stops here: it goes to a new unit of the subchapter it belongs to, never to N.L.

Then ask whether the user is ready, notes closed.

## Step 4. Prepare the test, privately

List **every** concept and idea introduced in the chapter, by subchapter. Each must be tested at least once. Three parts:

- **A. Quick round.** Every term and concept, in one or two sentences each, asked in groups of about five, mixing the subchapters. Not only "define X": also "what is the difference between X and Y", "which stage does this happen in".
- **B. The whole.** Questions that need several subchapters at once: follow one example through the whole chapter; say what would change downstream if one element changed; find the error in a plausible explanation; explain why the subjects come in this order; situate the chapter in the pipeline (section 3 of the roadmap). Usually 6 to 10.
- **C. Exercises,** one or two, when the chapter teaches something to do. The kinds and rules are those of step 4 of `/review-subchapter`, but each combines ideas from several subchapters.

Rules:

- **New questions.** Those of the primers and of the earlier checks (`C1`, `E1`, ... in the notes) are not repeated. What was difficult then comes back in a different form.
- **Understanding, not memory of a sentence.** The level is the one set by "Depth" in the chapter primer: do not demand what belongs to a later chapter.
- Write your own answer to each one privately, recompute every number, and run the tools involved with the same inputs.

Tell the user only the number of questions in each part and the planned time. Write neither the list nor the answers in the chat or in a file.

## Step 5. Test: parts A and B

The user answers in the chat, without notes. Proceed as in step 5 of `/review-subchapter`: a plain verdict, one hint at a time, then a different case after an explanation. Part A is by groups; part B is one question at a time. In part A, a wrong or vague definition is discussed after the group, and asked again later in another form.

**Pauses:** the test is long. Between two parts, or when the user wants to stop, write what is settled in the notes (step 9), and in "Next step" of `progress.md` what is left to test, without questions or answers.

## Step 6. Exercises: part C

As in step 6 of `/review-subchapter`. A coding exercise goes in `exercises/chNN-final-<name>/`, with Python files `chNN_final_<name>.py` and `test_chNN_final_<name>.py`.

## Step 7. "Done when", one criterion at a time

Section 5 of the chapter primer. For each criterion of the roadmap, ask for its **evidence**, and judge that evidence, not a general impression:

- *something to explain:* the user explains it now, without notes. What parts A and B already showed fully counts: say so, and do not ask again;
- *something that runs:* run it and show the output. A run longer than a few minutes needs the user's agreement;
- *something measured or plotted:* open it, and check that it supports the conclusion.

Then ask the questions of that section that prepare the next chapter.

## Step 8. Give the result

- **Passed:** every concept was tested and is understood, alone or after discussion followed by a different case solved without help; every exercise is finished; every criterion has its evidence.
- **Not passed:** say which concept or criterion fails, and which subchapter to go back to. Propose extra practice there. Nothing is closed. The next time, test what failed and what depends on it, with new questions.

Say honestly what is solid and what is fragile. The user may decide to go on in spite of a weak point: record that decision in the session log.

Then ask for further questions, and settle each one as in step 6 of `/review-unit`.

## Step 9. Write the questions and answers in the notes

In the notes of N.L, section "Check", in the format and with the rules of step 8 of `/review-subchapter`:

- **Part A,** under "Every concept, briefly": one table, `Term | In one or two sentences`, from the user's own words. It does not copy the glossary: if both say the same, keep the row short.
- **Part B,** under "Questions": `C1`, `C2`, ..., each in its `<details>` block.
- **Part C,** under "Exercises": `E1`, `E2`, ...
- **Criteria,** under "Done when": each one with its evidence: a link, an output, or the user's explanation.

Correct the notes of the other subchapters, the glossary and the references where the test showed a problem, after proposing it.

## Step 10. Close the chapter

Only if it is passed, **and the textbook is up to date.** Every textbook box of the chapter must be ticked in `progress.md`. If not, tick the check of the chapter, commit as in step 11, say that the chapter stays open, and set "Next step" to `/start-textbook` for what is missing (N.L, if it is useful to a reader, then the opening of the chapter, `/start-textbook N`). Come back to this step when it is proofread. The user may decide to close anyway: record it in the session log.

1. **Time:** ask for the time of this check and of anything still marked `–` in the chapter, never estimate it. Record it as in "Recording time" of `plan/workflow.md`: the section "Check" of N.L, the sums of N.L and of the chapter. The total of the chapter goes in the title of `NN-name.md`, and in the textbook as `\studytime` before its `\chapter`.
2. **What the next chapter needs:** check the tools by running them (the primer, section 5, "Closing"), and the knowledge from the results of the test.
3. **`plan/roadmap.md`:** items of "Postponed content" due here become done. Compare the hours spent with the estimate; if later estimates should change, propose it, then log the change in "Changes to this roadmap".
4. **`plan/sources.md`:** statuses up to date.
5. **`plan/progress.md`:** remove the chapter's list of units and its answered parked questions, and its rows in "Textbook", replaced by one row for the chapter with the total hours of writing; its row in "Chapters" becomes "done", with the total hours of step 1. The time of each unit stays in the notes. "Current" says that chapter N is closed; "Next step" is `/start-chapter` with the next number. Session log: result, difficult points to look at again and in which chapter they matter, what you wrote.

## Step 11. Verify, report, commit

- [ ] Every row of the table of step 3 was checked, and every concept of step 4 was tested.
- [ ] Every "Done when" criterion has evidence written in the notes.
- [ ] Every question and exercise of the test is in the notes. As many `<details>` as `</details>`, and links resolve.
- [ ] `uv run pytest` passes. No private solution, copied passage or transcript is left.
- [ ] Nothing due in this chapter is still `planned`, `open` or parked.
- [ ] `git diff` shows only intended changes, and no text of the user's lost by accident.

Report briefly: the result, what is solid, what to look at again, hours against the estimate. Remind the user to update the claude.ai Project copies of the changed plan files.

Then ask whether to commit, directly on `main`, as "Complete chapter $chapter: <title>". Do not push, and do not start the next chapter.
