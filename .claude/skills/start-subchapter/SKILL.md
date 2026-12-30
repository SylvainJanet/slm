---
name: start-subchapter
description: Prepare a subchapter of the SLM roadmap - settle its open points, check its sources and tools, write its primer, create the skeleton of its notes, update progress and sources. Use only when the user asks to start or prepare a subchapter, e.g. "/start-subchapter 0.2". Not for whole chapters, and not for reviewing work.
argument-hint: "[subchapter number, e.g. 0.2]"
arguments: subchapter
---

# Start subchapter $subchapter

Prepare everything the user needs to work through this subchapter alone, and stop there. **The user has done no work on it yet, and none of that work is done for them here:** no answers to the questions, no exploration results, no notes, no exercise solutions.

Below, `N.M` is the subchapter number and `NN` the chapter on two digits (0.2 → `ch00-2-...`, `notes/00-.../02-...`). A divided subchapter has one more number (0.3.1 → `ch00-3-1-...`, `03-1-...`).

## Step 1. Check that it can start

Stop and tell the user, without changing anything, if:

- **The number is missing or not listed** in "Units of the current chapter" in `plan/progress.md`. Say which subchapter comes next. For a plain chapter number, point to `/start-chapter`. For a number like 0.3.1 that is not listed, 0.3 must first be divided: see "Dividing further" below.
- **The chapter was not started:** `plan/primers/chNN.md` does not exist. Point to `/start-chapter`.
- **It was already prepared:** its primer exists. Never overwrite it. Say where it is and which unit comes next. If something is missing (skeleton of the notes, updates to other files), list it and offer to complete only that.
- **The previous subchapter's check is not passed:** its "check" box is unticked in `progress.md`. List what is left, and point to `/review-unit` or `/review-subchapter`. If the user explicitly decides to start anyway, continue, and record that decision in the session log.
- **The previous subchapter is not in the textbook:** its "textbook" box is unticked. Point to `/start-textbook` or `/review-textbook`. If the user explicitly decides to start anyway, continue, and record that decision in the session log.
- **The files disagree about the previous subchapter:** its boxes are ticked, but its notes still have unanswered questions, or "Next step" still points to one of its units. Say what disagrees and ask which is right.

Also run `git status`. If there are uncommitted changes, mention them, so that they are not mixed with this work.

## Step 2. Gather

Read:

1. `plan/workflow.md`.
2. The chapter primer `plan/primers/chNN.md`, whole: path, readings, coverage, final check, sources, and the rows of "Still open" for N.M.
3. `plan/roadmap.md`: section 2, chapter N, and the "Postponed content" and "Deferred decisions" rows that the chapter primer assigns to N.M.
4. `plan/progress.md`: the units of N.M, the parked questions assigned to it, and the hours really spent on earlier units.
5. `plan/sources.md`: the rules, and every item or time range assigned to N.M.
6. **The user's own notes and the primers of the earlier subchapters** in this chapter: what they understood, what they asked, where the review corrected them. Also `notes/glossary.md`: terms already defined are reused, not defined again.

List what the subchapter owes: concepts, sources, extras, open points, parked questions, and the parts of the chapter's final check that depend on it. Each one must land in a unit.

## Step 3. Settle the open points, and check the sources

**Settle every "Still open" row of N.M first.** The rest depends on them.

Then check, never from memory:

- **Read what the user will read.** For a video, use its transcript or a text version. Know what each section says, so that the primer says what to look for and which passages belong to later chapters.
- **Links open, and time ranges are right**, at both ends. Give links that start at the right second (`&t=467s`).
- **No gap in a video:** the ranges match `plan/sources.md`. If a range is skipped for now, say where it comes back.
- **Tools:** do each exploration yourself, from start to finish, with the exact inputs given to the user. Write down the settings to use, the size of downloads, and anything in the display that would teach something false. If the display looks surprising, find out why before writing the primer.
- **Facts and numbers** in the definitions: each has a source that you opened.
- **Questions:** write your own answer to each one privately, and check that it can be reached from the readings and earlier subchapters alone. Remove or rewrite those that cannot. Do the same for the difficult steps of a derivation or an exercise.

If something could not be verified, say so in the primer at the place where it matters, and in the report.

## Step 4. Decide whether to ask

The subchapters and units were agreed when the chapter started, so **write the files directly if nothing agreed changes**.

Stop and ask first, once, with all the points together, if you need to:

- add, replace or remove a source to study (including one found to settle an open point). A page that only supports a fact stated in the primer needs no agreement: list it in the primer's sources;
- add, remove or merge units, or move content to another subchapter or chapter;
- divide the subchapter because it is clearly longer than 4 hours;
- make the user create an account, install something or download a large file.

Give your recommendation and the reason. Do not ask the user to choose between technical options they cannot judge yet.

## Step 5. Write the files

**1. Primer, `plan/primers/chNN-M-short-name.md`.** Follow [primer-template.md](primer-template.md). `short-name` is the one of the notes file. `plan/primers/ch00-1-what-is-an-llm.md` is a complete example.

**2. Skeleton of the notes, `notes/NN-name/MM-short-name.md`.** Follow [notes-template.md](notes-template.md): headings, links and unanswered questions, with `(Time: –)` in the titles of the subchapter, of each unit and of the check. **Only if the file contains nothing but its title.** If the user already wrote in it, leave it untouched and say so.

**3. `plan/progress.md`.**
- "Current": N.M. "Next step": its first unit, with the path of the primer.
- Units of N.M: same letters as the primer; update the time estimate if it changed.
- Session log: one line. Hours are the ones the user reports; otherwise "not reported".
- Leave all boxes unchecked, and keep the parked questions: they are removed when answered.

**4. Chapter primer.** In "Still open", mark the rows of N.M as "settled", with a link to the new primer. Correct its tables if a reading, an exploration or a time changed, and add any new source to its section 6. When a time changes, correct the chapter's total everywhere it is given in this primer.

**5. `plan/sources.md`.** Make "Where" precise for the items of N.M (`0.2` becomes `0.2 (unit 0.2a)`). Statuses stay `planned`: an item is done when the user has studied it.

**6. `plan/roadmap.md`,** only for changes agreed in step 4, each with its line in "Changes to this roadmap". Content moved to another chapter goes at once in "Postponed content" and in the destination chapter.

**Not now:**
- **Exercises:** the primer specifies them. Their folder (README, tests, empty functions) is created by `/start-exercise` when the user reaches the unit, one exercise at a time.
- **Project milestone:** the primer states what must be built and how it will be judged. Its design is agreed in plan mode, in its own unit, before any code.

Conversations are not kept: anything agreed in this one must be in these files, and no file may refer to the conversation.

## Step 6. Verify

Check each point by reading the files or running a command, and correct what fails:

- [ ] Everything on the list of step 2 is in a unit.
- [ ] Every unit has a precise reading or task, a time, and a **Result**.
- [ ] Every question belongs to exactly one study unit, and can be answered from the readings. Every study unit has both practice and understanding questions.
- [ ] No answer, prediction or result is given away, in the primer or in the notes.
- [ ] Every term is defined before it is used, or explained in one line with its chapter.
- [ ] Every link opens, and every time range matches `plan/sources.md`.
- [ ] Unit letters, names and times are the same in the primer, the skeleton and `progress.md`. The units and the check add up to the subchapter's time, and the subchapters to the chapter's total.
- [ ] No "Still open" row of N.M is still "open".
- [ ] No text written by the user was changed (`git diff`).

## Step 7. Report

Keep it short:

- where the primer is, and the first unit: what to watch or read, and how long it takes;
- how each open point was settled;
- anything worth knowing before starting: large downloads, settings, a source harder than the others;
- anything that failed or could not be checked;
- reminder: update the claude.ai Project copies of the changed plan files.

Then ask whether to commit, directly on `main` like the rest of this project. Do not start the first unit.

## The closing subchapter

The last subchapter of a chapter only sums it up: it contains nothing new to study. Prepare it like the others, with these differences:

- **Step 1:** every other subchapter of the chapter must have passed its check.
- **Step 1, too:** if its plan contains something new to study, stop and propose to move it to an earlier subchapter.
- **Step 2:** also list what is not finished in the whole chapter: rows of "Still open" that are not settled, items of `plan/sources.md` still `planned`, postponed content still open, exercises whose tests fail, concepts without a glossary entry. Put this list in the primer, before the units.
- **Terms:** "None." **Readings:** the user's own notes only. **Questions:** "None": those of the final check are prepared by `/review-chapter`, and must not be shown before.
- **Units:** a summary of the whole chapter from memory, in a form that suits it (map, text, table of what depends on what), then compared with the notes and completed. Say what the summary must cover, without giving its content.
- **Check:** `/review-chapter N` instead of `/review-subchapter N.M`.
- **Notes:** the skeleton has a place for the summary, and an empty "Check" section with "Every concept, briefly", "Questions", "Exercises" and "Done when" (one line per criterion).

If the chapter has no closing subchapter, it is a mistake: propose adding one before continuing.

## Dividing further

When the user wants more depth on N.M, or when it is too long:

1. Propose N.M.1, N.M.2, ... with their questions, units and times. The other subchapters keep their numbers.
2. Once agreed, list them under N.M in `progress.md`, in the chapter primer (path, readings, coverage) and in the roadmap's list of subchapters, with a line in "Changes to this roadmap". Create their notes files with only a title. Units already done stay done, and keep their place.
3. Then prepare only the first one, from step 2.
