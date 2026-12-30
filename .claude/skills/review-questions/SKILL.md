---
name: review-questions
description: Review the user's answers to the questions of a unit of the SLM project - say what is right, wrong or incomplete, discuss it with hints and clarifying questions, and write the final answers only once the user has understood. Use only when the user asks to review their answers, e.g. "/review-questions 0.1c", or as a step of review-unit. Not for the quiz without notes that ends a subchapter (review-subchapter).
argument-hint: "[unit, e.g. 0.1c]"
arguments: unit
---

# Review the answers of unit $unit

The goal is that the user understands, not that the notes contain a correct answer. **Do not give an answer before the user has found it, or asks for it.**

## Step 1. Read

- The questions of the unit, in the subchapter's primer (section "Questions") and in the notes, including those marked "(extra)".
- The user's answers, and what the unit's readings say. Also "Common mistakes" in the primer.
- Earlier reviewed answers: notation already used, difficulties already met.

Write your own answer to each question privately. Recompute every number.

**Practice and understanding questions.** Practice questions must be answered now. Understanding questions may wait for the check of the subchapter: if one is empty, ask whether the user wants to try it now, and otherwise leave it empty, without discussing it. In a primer that does not separate the two kinds, all must be answered.

If a required answer is empty, say which one and stop: the user answers first. If they say they answered it, the file is probably not saved. If they cannot answer, start with a hint in step 3.

## Step 2. Give the verdict

Once, for all the questions, in a few lines each:

- **Correct:** say so, and nothing more if nothing is missing. Add a precision only if it matters.
- **Incomplete:** say what is right, then which part of the question is not answered, without giving it.
- **Wrong:** say plainly that it is wrong, and where. Give a way to check it, such as a similar example in their own notes, not the result.

Look for: a part of the question that was skipped ("state it as a function"); a mechanism replaced by a word ("iteration"); a step that stops too early (pieces of text instead of token numbers); wrong units or powers of ten; an invented example that is false in reality; a correct sentence that hides a confusion. Judge the understanding, not the style: a short answer can be complete.

If all the answers are correct and complete, go to step 4.

## Step 3. Discuss

Take the questions to correct **one at a time**, the most fundamental first:

1. Ask one clarifying question or give one hint, then stop and wait. Good hints point to a passage of the video, a term of the glossary, a smaller example or a similar case already solved.
2. If the new answer is still wrong, say what progressed and give a more precise hint.
3. After about three hints, or if the user asks, explain the answer. Then ask them to apply it to a slightly different case, to check that it is understood.
4. It is understood when the user says it correctly **in their own words**, or solves the different case. "OK" or "I see" is not enough: ask one short question. If the user explicitly asks you to write the answer anyway, do it, and note the point as one to check again in the quiz.

If the user disagrees, check whether they are right before defending your answer. If they are, say so. If not, look for what is ambiguous in the question or the notation.

If the discussion shows a gap larger than the question, propose an extra question or exercise ("Extra practice" in `plan/workflow.md`), and let the user decide.

## Step 4. Write the final answers

Only for questions that are settled. Check first that the file on disk contains the user's latest edits.

- Start from the user's own words, and complete them. If their answer was already right and complete, change only the formatting.
- Answer every part of the question, mechanism included. Explain every symbol of a formula.
- Use real examples: run the tool or the calculation.
- Use no concept from a later chapter, or explain it in one line with its chapter.
- Format: an empty line after `</summary>` and before `</details>`; lists rather than consecutive lines, which Markdown joins together.

Show the user what changed in substance, so that they can object.

## Step 5. End

- **As a step of `/review-unit`, `/review-subchapter` or `/review-chapter`:** go back to it. It updates the glossary, the progress and the commit.
- **Alone:** report which answers are final and which points were difficult. Do not tick the unit. Say that `/review-unit $unit` does the rest.
