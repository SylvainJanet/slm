---
name: start-chapter
description: Start a chapter of the SLM roadmap - divide it into subchapters and units, write the chapter primer, create the title-only notes files, update the roadmap, progress and sources. Use only when the user asks to start a chapter, e.g. "/start-chapter 1". Not for subchapters.
argument-hint: "[chapter number]"
arguments: chapter
---

# Start chapter $chapter

Prepare everything needed at the level of the **whole chapter**, and stop there. Subchapter primers, exercises, tests and project code come later, one subchapter at a time.

The work has two halves, separated by the user's agreement:

- **Steps 1 to 4 change no file.** They end with a proposal.
- **Steps 5 to 7 write the files**, once the user has agreed.

Below, `N` is the chapter number and `NN` the same number on two digits (1 → `01`).

## Step 1. Check that the chapter can start

Stop and tell the user, without changing anything, if:

- **The number is missing or not in the roadmap** (chapters 0 to 17). Say which chapter comes next according to `plan/progress.md`.
- **The chapter was already started:** `plan/primers/chNN.md` exists, or `progress.md` says "in progress" or "done". Never overwrite its files. Say what exists and what the next unit is. If files are missing because an earlier run was interrupted, list them and offer to complete only those.
- **The previous chapter is not closed:** its row in `progress.md` is not "done". Point to `/review-chapter`, and list what is left: unchecked units, textbook sections not proofread, "Done when" criteria, its items in `plan/sources.md` that are still `planned`. The next chapter starts only when these are met. If the user explicitly decides to start anyway, continue, and record that decision and what was left in the session log.

Also run `git status`. If there are uncommitted changes, mention them, so that they are not mixed with this work.

## Step 2. Gather what the chapter must contain

Read:

1. `plan/workflow.md`, whole.
2. `plan/roadmap.md`: section 2, chapter N, section 5 (engineering practices), "Deferred decisions", "Postponed content", "Changes to this roadmap", and any appendix that chapter N refers to. Not the whole file.
3. `plan/progress.md`: parked questions whose "Answer in" names chapter N, and the hours really spent on earlier chapters and subchapters.
4. `plan/sources.md`: the rules at the top, and every item or time range assigned to chapter N, extras included.
5. The previous chapter's primer: format, and anything it left for later.
6. `notes/glossary.md` and `notes/references.md`: what is already defined or listed.

Make one list of everything the chapter owes. Each item will have to land in a subchapter:

- every question, concept, source, exercise and note of the roadmap's chapter;
- every "Done when" criterion, and the project milestone if there is one;
- the postponed content and deferred decisions due in chapter N;
- the parked questions for chapter N;
- the items of `sources.md` for chapter N;
- the engineering practices that start applying in chapter N.

## Step 3. Check the sources

Check them now, not from memory: later work relies on them.

- **Every link opens.** Pages that load their content with JavaScript look empty to a simple fetch: use the built-in browser for them.
- **Videos:** get the length and the chapter marks from the video page. Marks can be wrong, so when a subchapter boundary depends on one, check it against the transcript.
- **Videos are watched entirely.** If one is split, its ranges follow each other from 0:00 to the end without a gap, across chapters if needed (rules in `plan/sources.md`).
- **Books, articles and posts:** find which sections are needed and which to skip.
- **Series in `sources.md` with items in this chapter:** check whether new items have appeared since the date given there.
- **Level:** the user knows no machine learning beyond the earlier chapters. Note what each source assumes that has not been taught yet.
- **Gaps:** every concept and every "Done when" criterion needs at least one source. Where there is none, or only a passing mention, look for one and propose it with the reason.
- **Tools and libraries:** try each one that an exploration relies on. Look for default settings or displays that would teach something false, large downloads, and accounts to create. For Python packages, check that they are in `pyproject.toml`; if not, propose the addition.

Keep track of what you could not verify: it goes into "Still open" (step 5). Never present it as checked.

## Step 4. Propose the division, then wait

**Subchapters** (N.1, N.2, ...)
- 2 to 4 hours each, on one theme, with one question it answers.
- Ordered so that nothing is used before it is introduced. State the dependencies.
- The project milestone gets its own subchapter.
- **The last subchapter only sums up the chapter, without exception.** It contains nothing new to study: no reading, video, extra or milestone, not even a "closing" video. All of these go to earlier subchapters. Its units: a summary of the whole chapter from memory, then compared with the notes; the "Notes to write" of the roadmap that give an overview. It ends with the check of the chapter, not a unit: in `progress.md`, a last box without a letter, ``check of the chapter: `/review-chapter N` ``. Plan 2 to 3 hours, more for a long chapter.

**Units** (N.1a, N.1b, ...)
- 30 to 90 minutes, one action, one visible result. A unit with several exercises may take longer.
- Each subchapter except the closing one has: study (one or more), explore or exercise. It ends with a check, which is not a unit: in `progress.md`, a last box without a letter, ``check: `/review-subchapter N.M` ``, about one hour, or an hour and a half where a coding exercise is likely. The notes are written during each unit: never plan a unit for them, but count their time.
- After its check, each subchapter has another box without a letter in `progress.md`: ``textbook: `/start-textbook N.M`, write, `/review-textbook N.M` ``. After the check of the chapter, the box also covers the opening of the chapter (`/start-textbook N`). Writing time is not part of the estimates.
- A unit can contain several exercises, and a long exercise can span several units. Put exercises right after the theory they use. Plan as many as the subject deserves: practice matters more than a short plan. In `progress.md`, the line of a unit names its exercises.
- Place the extras too, marked "extra": they must be watched before the chapter closes.

**Time.** Estimate from the hours really spent in earlier chapters, not only from the length of the videos: studying, answering and reviewing take several times longer. If the total does not match the roadmap's estimate, say so and propose a new estimate.

**Decisions.** For a deferred decision due now, make the choice and explain it in terms the user knows. If it needs something taught inside this chapter, assign it to the subchapter that teaches it. Do not ask the user to choose between technical options they cannot judge yet.

Present the proposal in the conversation (or in the plan file if plan mode is on):

1. The table of subchapters: theme, question, main readings, explorations or exercises, time.
2. The units of each subchapter.
3. Where each inherited item goes: postponed content, deferred decisions, parked questions, extras.
4. **Proposed changes to the roadmap**, listed separately, each with its reason: sources added or replaced, content moved to another chapter, new estimate.
5. What you could not verify.

Then stop and ask whether the user agrees. Write nothing before the answer. If they change something, adapt the proposal; ask again only if the change raises a new question.

## Step 5. Write the files

**1. Chapter primer, `plan/primers/chNN.md`.** Follow [primer-template.md](primer-template.md). Its section "Still open" is what the subchapter work relies on: everything not settled at the level of the chapter is listed there, with its subchapter.

**2. Notes, `notes/NN-name/`.** `name` is short and in kebab-case. Use the name given in the roadmap's section 2 if there is one (`01-math-toolbox`). Create, without ever overwriting an existing file:
- `NN-name.md`, the chapter overview, containing only `# Chapter N: Title (Time: –, overview: –)`;
- one file per subchapter, `01-short-name.md`, `02-short-name.md`, ..., containing only `# N.1 Title (Time: –)`.

The user writes the content; `/start-subchapter` adds the headings and questions of each subchapter when it starts. The same short names are used later for the subchapter primers (`chNN-1-short-name.md`).

**3. `plan/progress.md`.**
- "Current": chapter N, subchapter N.1. "Next step": `/start-subchapter N.1`.
- "Units of the current chapter": replace the previous chapter's list by the new one, in the same format, with the time estimate of each subchapter and "spent: –". The line of a unit gets its time only when it is done ("Recording time" in `plan/workflow.md`). If the previous chapter is still open (step 1), keep its list and add the new one after it.
- "Chapters" table: status "in progress", and the new estimate if it was agreed.
- "Parked questions": keep those of this chapter, adding the subchapter in "Answer in". They are removed when answered.
- Session log: one line. Hours are the ones the user reports; otherwise "not reported".

**4. `plan/roadmap.md`.** Only the agreed changes:
- in chapter N, the list **Subchapters** (details in `plan/primers/chNN.md`), placed before **Exercises**;
- the agreed changes to sources, exercises or estimates;
- for content moved to another chapter: at once in "Postponed content" **and** in the destination chapter;
- for a deferred decision that was taken: replace its row's "Why later" text by the decision and its date;
- one line per change, with its reason, in "Changes to this roadmap", newest first.

Do not mark postponed content as done: it is done when studied.

**5. `plan/sources.md`.** For the items of chapter N, make "Where" precise (`Ch. 1` becomes `1.3`). Add any new item found, with its chapter. Update the "List checked on" dates. Statuses stay `planned`.

**6. Setup, only if the chapter needs it and the user agreed:** dependencies with `uv add`, then `uv sync`. No exercise folder yet.

Write no content that belongs to the user: notes, glossary and reference entries, exercise solutions, project code.

Conversations are not kept. Anything agreed in this one must be in these files, and no file may refer to the conversation.

## Step 6. Verify

Check each point by reading the files or running a command, and correct what fails:

- [ ] Everything on the list of step 2 is in the primer, with a subchapter. Check the concepts one by one against the roadmap.
- [ ] Every "Done when" criterion appears in the final check, word for word or more precise.
- [ ] The last subchapter only sums up: a summary, then `/review-chapter N`, and nothing new to study. It is in the primer, `progress.md`, the roadmap and the notes files.
- [ ] Every exercise of the roadmap's chapter is in a unit, and named in its line of `progress.md`.
- [ ] Every item of `sources.md` for chapter N is in the readings of a subchapter; no video has a gap.
- [ ] Every link in the new or changed text opens.
- [ ] Subchapter numbers, titles, units and times are the same in the primer, `progress.md`, the roadmap and the notes titles.
- [ ] Every postponed item is in both places in the roadmap.
- [ ] "Still open" lists all that was not settled or not verified, each with its subchapter.
- [ ] No term is used in the primer before being defined, except one-line explanations that name the chapter.
- [ ] The notes files contain only a title, and no existing file was overwritten.
- [ ] `git diff` shows only intended changes, and every change to the roadmap has its line in the table.

## Step 7. Report

Keep it short:

- the subchapters, and where the primer is;
- what is still open, and in which subchapter it will be settled;
- anything that failed or could not be checked;
- reminders: update the claude.ai Project copies of the changed plan files, and give the hours of this session.

Then ask whether to commit, directly on `main` like the rest of this project. Do not start N.1: that is `/start-subchapter N.1`.
