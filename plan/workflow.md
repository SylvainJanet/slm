# Working with Claude Code: workflow

How I use Claude Code to go through `plan/roadmap.md`, one subchapter at a time. The roadmap says **what** to learn and build; this file says **how** a chapter is worked through. `CLAUDE.md` gives Claude Code the same rules in short form.

---

## 1. Principles

- **One subchapter at a time.** Claude reads section 2 of the roadmap, the current chapter and the tables at the end, not the whole file, which is too long to load every session.
- **I do the learning work.** Otherwise Claude Code would tend to solve everything for me.

| Claude writes | I write |
|---|---|
| Primers; skeleton of the notes: titles, headings, questions without answers | Content of the notes, glossary and bibliography entries |
| Exercise READMEs, tests, empty functions | Exercise solutions |
| Repository setup and tooling | Core project code: tokenizer, model, gradients, optimizers, training loop |
| Reviews, hints, quizzes | Explanations and derivations |

- **Exceptions are explicit.** Claude writes my part only when I ask for it.
- **Decisions live in the repository.** A decision made in a conversation or in a plan does not count until it is written here, because conversations are not kept. Section 5 says where each kind goes.
- **`CLAUDE.md` guides Claude but does not enforce anything.** If Claude starts solving something that is mine, stop it and remind it of the split.

---

## 2. Files

```
slm/
├── CLAUDE.md             # instructions Claude Code loads at the start of every session
├── .claude/skills/       # commands for Claude Code: /start-chapter, /start-subchapter, /start-exercise
├── plan/
│   ├── roadmap.md        # what to learn and build
│   ├── workflow.md       # this file
│   ├── sources.md        # series to cover completely, each item with its chapter
│   ├── progress.md       # current subchapter, units done, what is next, parked questions, hours spent
│   └── primers/          # ch00.md for a chapter, ch00-1-what-is-an-llm.md for a subchapter
├── notes/
├── exercises/
└── project/              # from Chapter 4
```

The copies in git are the main ones. A Claude Code session started in a terminal does not see the claude.ai Project, so when a plan file changes, update the Project's copy too.

## 3. How a chapter is worked through

### Chapters, subchapters, units

| Level | Example | What it is |
|---|---|---|
| Chapter | 0 | Has a primer: overview, order, division into subchapters |
| Subchapter | 0.3 | 2–4 hours on one theme. Has its own primer, one notes file and one check |
| Unit | 0.3b | 30–90 minutes, one action, one visible result; longer if it has several exercises. A checkbox in `progress.md` |

- **Numbers mean subchapters, letters mean units.**
- **Dividing further:** if I need more depth on 0.3, it becomes 0.3.1, 0.3.2, ..., each with its own primer and notes file. The other subchapters keep their numbers.
- **File names:** `plan/primers/ch00-3-pretraining.md` and `notes/00-orientation/03-pretraining.md` for 0.3; `ch00-3-1-<name>.md` and `03-1-<name>.md` for 0.3.1. The overview of the whole chapter is `plan/primers/ch00.md` and `notes/00-orientation/00-orientation.md`.

### Starting a chapter

Command: `/start-chapter 1`, with the chapter's number. The detailed procedure is the skill `.claude/skills/start-chapter/`; in short:

1. Claude checks that the previous chapter is closed, then reads the chapter in the roadmap and what earlier chapters left for it: the "Postponed content" and "Deferred decisions" tables of the roadmap, "Parked questions" in `progress.md`, and the chapter's items in `sources.md`.
2. Claude checks the sources, then proposes the subchapters, their units and any change to the roadmap. **Nothing is written until we agree.**
3. Claude writes the chapter primer: overview, subchapters in order, reading list, table showing that every concept of the roadmap is covered, common mistakes, final check. It also covers any decision the roadmap defers to this chapter. Its last section, "Still open", lists what each subchapter must still settle.
4. Claude adds the units to `progress.md`, lists the subchapters in the roadmap, makes the chapter's items in `sources.md` point to them, and creates the notes files with only their titles.

It stops there: the subchapters are started one at a time, with `/start-subchapter`.

### The subchapter loop

Each unit belongs to one of these steps. Subchapter primers are written one at a time, when the subchapter starts, so that my questions on one can shape the next.

Command for step 1: `/start-subchapter 0.2`, with the subchapter's number (skill `.claude/skills/start-subchapter/`). It only prepares the work. The units were agreed when the chapter started, so Claude asks again only if something agreed must change: a source, a unit, a division. It never overwrites a primer or notes that I have started.

| Step | What happens | Example prompt |
|---|---|---|
| 1. Primer | Claude settles the subchapter's rows in "Still open" (chapter primer, section 7), then writes the subchapter's primer: prerequisites, new terms, units with precise readings, common mistakes, questions to answer. Claude tries every exploration first. It also creates the skeleton of my notes: headings, links and questions, without any answer. | `/start-subchapter 0.2` |
| 2. Study | I read or watch the sources, with the primer's questions beside me. | "I don't understand this part of the video: ..." |
| 3. Explore or exercise | *Exploration* (Chapter 0, or wherever useful): a short experiment without code, described in the primer. I write my prediction before observing. *Exercise* (from Chapter 1): Claude prepares the README, tests and empty functions; I write the solution; Claude reviews it. One at a time. | `/start-exercise 1.3c` |
| 4. Write | I write the notes file, the glossary entries and the bibliography entries. | – |
| 5. Check | Claude reviews the notes, pointing out errors without rewriting, then quizzes me without notes. We record parked questions, hours and progress, then commit. | "Check 0.2: review my notes, then quiz me one question at a time." |

**Questions** are of two kinds: *practice*, short and specific, answered right after the reading; and *understanding*, broader, answered without notes at the check.

**Exercises** are planned with the chapter, specified in the subchapter's primer, and created only when I reach their unit, with `/start-exercise` and the unit's number. A unit can contain several: I add a few words to choose one (`/start-exercise 1.3c gradient checker`), and without them Claude lists the exercises and asks. The unit's box is ticked when all of them are finished. A long exercise can also span several units, with a single folder. Claude checks the tests against a private solution, which it does not show me or keep.

The next subchapter starts when the check is passed. If it is not, we go back to the part that is unclear, or divide the subchapter further.

### Extra practice

I can ask for more at any time: "Give me three more practice questions on 0.1b", "Add an exercise on broadcasting to 1.1". When a clarification shows a gap, Claude offers a specific question or exercise on it, and I decide.

- **Extra question:** added to the primer (section 6) and to my notes, under its unit, with the next free number of the subchapter and the mark "(extra)".
- **Extra exercise or exploration:** added to the unit it belongs to, marked "extra": in the primer (sections 3 and 4), in my notes and in the unit's line of `progress.md`. If that unit is already ticked, or if the extra needs a place of its own, it becomes a new unit instead, with the next free letter, listed before the units "write the notes" and "check" even if its letter comes later. Then `/start-exercise` creates the exercise.
- **Nothing is renumbered,** and what I already wrote is not changed.
- **After the check of a subchapter,** extras can still be added to it. They are done like the others, without passing the check again.
- Once added, an extra is part of the chapter: it is done, or dropped by my decision, before the chapter closes.
- If the extras become a subject of their own, the subchapter is divided further instead.

### Project milestone

From Chapter 4, when the chapter has one. It gets its own subchapter. Agree on the design in plan mode before any file changes: "Here is the milestone. Let's agree on the design first."

### Closing a chapter

**The last subchapter of every chapter closes it.** It introduces nothing new: I summarize the chapter from memory, pass the final check without notes, then we close the chapter:

1. Check every "Done when" criterion with evidence: test output, plots, or my own explanation. "Check each 'Done when' criterion and show me the evidence."
2. Check that every concept in the chapter primer's coverage table was covered.
3. Check that the chapter's items in "Postponed content" and in `sources.md` are done, or moved again.
4. Check that I have what the next chapter needs (knowledge and tools).
5. Check that every extra question and exercise is done or dropped.
6. Compare the hours spent with the estimate, and revise the next estimates if needed.
7. In `progress.md`, remove the chapter's list of units and keep its row in the table.

The next chapter starts only when every criterion is met.

**When stuck, at any step:** "Give me one hint, not the solution." Ask for the next hint only after trying again.

---

## 4. Session habits

- **Start:** Claude reads `plan/progress.md`.
- **Between subchapters or exercises:** run `/clear` to start with an empty conversation. `progress.md` carries the state across.
- **Before larger changes:** press `Shift+Tab` until plan mode is on. Claude then proposes a plan before changing files.
- **End:** give Claude the hours spent, have it update `plan/progress.md` and check that every decision of the session is written in the repository (section 5), then commit.
- **Hours count:** they are used to revise the roadmap's time estimates.

---

## 5. Changing and recording the plan

If the roadmap turns out to be wrong, outdated, too basic or too detailed, Claude proposes a change and I decide. It never edits the roadmap silently: each change gets a line, with its reason, in the roadmap's "Changes to this roadmap" table.

| Kind of decision | Where it is written |
|---|---|
| How we work | This file, and `CLAUDE.md` if Claude must follow it in every session |
| What to learn or build; sources | `roadmap.md`, once I agree |
| Series or course to cover completely | `sources.md`, every item with its chapter, and the "Sources" of those chapters in `roadmap.md` |
| Content moved to a later chapter | `roadmap.md`, at once, in two places: the "Postponed content" table and the sources or concepts of the destination chapter |
| Decision that needs later knowledge | `roadmap.md`, "Deferred decisions" |
| Details of a chapter or subchapter | Its primer |
| Extra question, exercise or exploration | The subchapter's primer, my notes and, except for a question, `progress.md` (section 3, "Extra practice") |
| Question that belongs to a later chapter | `progress.md`, "Parked questions", with its chapter |
| What is done, what is next, hours | `progress.md` |
