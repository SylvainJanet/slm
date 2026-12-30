---
name: review-unit
description: Review a unit of the SLM project that the user has finished - discuss the questions, replace pasted transcripts by a summary, check explorations and exercises, answer further questions, update glossary, references and progress, then offer to commit. Use only when the user asks to review a unit or says a unit is done, e.g. "/review-unit 0.1c". For the questions alone use review-questions, for code alone review-exercises, for a whole subchapter review-subchapter, for a whole chapter review-chapter.
argument-hint: "[unit, e.g. 0.1c]"
arguments: unit
---

# Review unit $unit

The user has worked through this unit. Find what is wrong, missing or misunderstood, make sure they understand it, and only then put the notes in their final state. **Their understanding comes first:** nothing is written for them before the discussion it depends on.

Below, `N.M` is the subchapter of the unit and `NN` the chapter on two digits. A review takes several messages: at each stop, end the message and wait. When the user comes back, or after `/clear`, read the files again and resume at the first step not finished.

## Step 1. Check that it can be reviewed

Read `plan/progress.md`, the unit in the subchapter's primer (`plan/primers/chNN-M-*.md`: readings, **Result**, questions, common mistakes), the unit's part of the notes, and `git status` and `git diff`.

Stop and tell the user, without changing anything, if:

- **The unit is missing or not listed** in `progress.md`. Say which unit comes next.
- **The unit is not done:** its answers, observations or code are empty (an *understanding* question may be left for the check). Say exactly what is missing. Never fill it in.
- **The file does not match what they say** ("I fixed it", "I updated the time", but nothing changed on disk). The edits are probably unsaved in their editor. Ask them to save before you write to that file: otherwise one version overwrites the other.
- **It is a whole subchapter** (0.1, without a letter). Point to `/review-subchapter`, or to `/review-chapter` for a whole chapter.
- **It is already ticked.** Say so, and ask what to review again.

If an earlier unit is unchecked, mention it and continue if the user wants to.

The kind of unit decides which steps apply:

| Unit | Steps |
|---|---|
| Study (video, text) | All, except 4 |
| Exploration without code | 4, then 5 to 9 |
| Exercise | `/review-exercises $unit`, then 5 to 9 |
| Summary of the chapter (last subchapter) | Was it written from memory first? Compare it with the notes of all the subchapters: what is missing, wrong, or in the wrong place. Point it out with hints, without rewriting. Then 6 to 9 |
| Project milestone | Not covered here. Review it against the primer's criteria, without rewriting the user's code |

## Step 2. Look at the material

What is under a source heading can be the user's own text, a transcript, or a copy of the original. Decide which.

- **Own text:** check it. Report errors plainly; do not rewrite it.
- **Transcript or copy:** it will be replaced by a summary in step 5, **not now**, because the summary would give away answers to the questions.
  - Does it cover the whole range of the unit? If it stops early, say what is missing and ask whether they watched it. The missing part often explains a wrong answer.
  - The repository is public: copied material must never be committed. If a commit already contains it, see step 9.

## Step 3. Discuss the questions

Run `/review-questions $unit`, and come back here when all the answers are final.

## Step 4. Explorations

- Is there a prediction for each case, and an observation next to it? A wrong prediction is useful: never criticize it. If one is missing, ask for it before discussing the result.
- Do the exploration yourself, with the same inputs and settings, and compare. A difference comes from a setting, from chance (sampling) or from a misreading: find out which.
- Check the explanation of the result, not only the result. If it is wrong or missing, discuss it as in `/review-questions`: one hint at a time.
- Keep the user's predictions as they wrote them.

## Step 5. Write the summary

Replace each transcript or copy by a summary, in the notes, in the user's place:

- **Short:** the ideas of the unit, in plain sentences, each starting with a few words in bold. A table when several things are compared. No quotation, or one short one, marked as such.
- **For someone who knows nothing:** define each term at first use, and name the chapter of anything that comes later.
- **More precise than the source where it simplifies** ("word" for "token"), and say so once.
- **Checked:** repair the errors of automatic transcripts (names, numbers, formulas). Date what ages, such as rankings of models. Say in the report if a part comes from another source than the transcript.
- **Real examples:** run the tool or the calculation. Never invent an output.
- **Linked to the discussion:** insist on what the user found hard, and explain every symbol of a formula.

The source is linked in its heading. No citation keys, no link to the glossary, no reference to the primer's short names or numbered sources.

Then check the formatting of the unit's part: links closed and open, an empty line after `</summary>` and before `</details>`, `<code>` instead of backticks inside `<summary>`, headings numbered like the others. Keep headings and structure the user chose.

## Step 6. Ask for further questions

Ask: is anything unclear, or do you want to go further on something? Stop and wait. "No" is a fine answer.

For each question, answer in the conversation first:

- Give the short answer first, then the detail that can be understood now. Say what is known from theory, from experiments, or only from habit.
- Verify facts in a source that you open, preferring those of the roadmap.
- **If the user disagrees with something you wrote,** consider seriously that they are right. If they are, say so and correct it. If they are not, find what was unclear, often a notation, explain it with a small example, and propose to add that explanation to the notes.

Then decide with the user where it goes. Recommend one:

| What it is | Where |
|---|---|
| Settled now | A sentence in the notes, if it helps |
| Belongs to a later chapter | "Parked questions" in `progress.md`, with its chapter, **and** a short summary in the notes, in a section "What we will cover later" placed just before the unit's questions |
| No chapter covers it | Propose a source or concept to add to the roadmap. Once agreed: the chapter, and a line in "Changes to this roadmap" |
| A gap, or the wish to practise | An extra question, exercise, exploration or unit: "Extra practice" in `plan/workflow.md` |
| A subject of its own | Divide the subchapter: "Dividing further" in the skill `start-subchapter` |

Before parking a question, check in the roadmap that the chapter really covers it. Ask again until there are no more questions.

## Step 7. Glossary and references

- **`notes/glossary.md`:** one row for each term introduced in this unit and not there yet, in alphabetical order. One or two sentences, understandable alone. "Chapter" is the subchapter where the term is first met. "Source" links to `references.md#key`. Correct an existing row if the unit makes it more precise.
- **`notes/references.md`:** one entry for each source or tool used and not there yet, in alphabetical order of keys, in the format of the others. Give the access date of a web page or tool.
- Check that every `references.md#key` used in the glossary has its heading.

## Step 8. Progress

- **Time:** follow "Recording time" in `plan/workflow.md`. The user writes the time of the unit in the title of its section in the notes, `(Time: 0h30)`, or gives it in the chat. If it is still `–` or missing, ask, and ask whether this review is included. Never estimate it. Then write it wherever it is missing, and update the sums: title of the subchapter's notes, title of the chapter's notes. If the user changed only the total, the difference is the time of this unit: confirm it with them.
- **`plan/progress.md`:** tick the unit, with its time in parentheses at the end of the line, unless something is still to be corrected or an exercise is unfinished. Update "Next step" (after the last unit of a subchapter: `/review-subchapter N.M`, or `/review-chapter N` if it is the last subchapter), the time of the subchapter, the hours of the chapter (sum of its subchapters and of its overview) and the session log: what was done, what you wrote for the user, the time.
- **`plan/sources.md`:** the items or time ranges studied become `done`.

## Step 9. Verify, report, commit

Verify by running commands:

- [ ] No transcript or copied passage is left in the notes.
- [ ] Every question of the unit has a final answer, discussed with the user, or is an understanding question left for the check.
- [ ] Links to files and headings resolve, and as many `<details>` as `</details>`.
- [ ] Numbers in the notes were recomputed or checked in a source.
- [ ] The times agree between the notes, `progress.md` and the log, and the sums are right: units and check for the subchapter, subchapters and overview for the chapter.
- [ ] Every decision of the conversation is written in the repository.
- [ ] `git diff` shows only intended changes, and no text of the user's lost by accident.

Report briefly: what was wrong and is now understood, what you wrote, what is parked, the next unit and its time, and one point to remember for it. Do not give away answers of the next unit, and warn if "Common mistakes" at the end of the notes does. Remind the user to update the claude.ai Project copies of the changed plan files.

Then ask whether to commit, directly on `main` like the rest of this project, as "Complete unit $unit: <name>" with a short list of the changes. Do not push.

**If copied material is already in a commit:**
- **not pushed:** propose to amend, or to rewrite the unpushed commits, so that it never becomes public. An ordinary commit on top would leave it in the history;
- **pushed:** say so and explain the options. Never rewrite pushed history without an explicit yes.
