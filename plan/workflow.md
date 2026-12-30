# Working with Claude Code: workflow

How I use Claude Code to go through `plan/roadmap.md`, one subchapter at a time. The roadmap says **what** to learn and build; this file says **how** a chapter is worked through. `CLAUDE.md` gives Claude Code the same rules in short form.

---

## 1. Principles

- **One subchapter at a time.** Claude reads section 2 of the roadmap, the current chapter and the tables at the end, not the whole file, which is too long to load every session.
- **I do the learning work.** Otherwise Claude Code would tend to solve everything for me.

| Claude writes | I write |
|---|---|
| Primers; skeleton of the notes: titles, headings, questions without answers | Content of the notes |
| Structure of the textbook: headings, commands, names of terms, bibliography, empty code exercises; proofreading | **Every sentence of the textbook,** including definitions, questions, answers and captions; solutions of its code exercises |
| Exercise READMEs, tests, empty functions | Exercise solutions |
| Repository setup and tooling | Core project code: tokenizer, model, gradients, optimizers, training loop |
| Reviews, hints, quizzes | Explanations and derivations |
| When reviewing a unit: the summary of a transcript or text I pasted, the final answers once I have understood them, glossary entries and references | First answers to the questions, predictions and observations |

- **Exceptions are explicit.** Claude writes my part only when I ask for it. The textbook has no exception: when I use a sentence of the notes, I type it myself.
- **Decisions live in the repository.** A decision made in a conversation or in a plan does not count until it is written here, because conversations are not kept. Section 5 says where each kind goes.
- **`CLAUDE.md` guides Claude but does not enforce anything.** If Claude starts solving something that is mine, stop it and remind it of the split.

---

## 2. Files

```
slm/
├── CLAUDE.md             # instructions Claude Code loads at the start of every session
├── .claude/skills/       # commands for Claude Code: /start-chapter, /start-subchapter, /start-exercise, /plan-lesson, /review-unit, /review-questions, /review-exercises, /review-subchapter, /review-chapter, /start-textbook, /review-textbook
├── plan/
│   ├── roadmap.md        # what to learn and build
│   ├── workflow.md       # this file
│   ├── sources.md        # series to cover completely, each item with its chapter
│   ├── progress.md       # current subchapter, units done, what is next, parked questions, hours spent
│   ├── primers/          # ch00.md for a chapter, ch00-1-what-is-an-llm.md for a subchapter
│   └── lessons/          # plans of the lessons of the textbook that have no notes: maths-notations.md
├── notes/                # study notes, written by me and by Claude
├── textbook/             # the book, in LaTeX, written by me; textbook.pdf is its final version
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

Each unit belongs to step 2 or 3. Step 4 is part of each unit, and steps 5 and 6 come after the last one. Subchapter primers are written one at a time, when the subchapter starts, so that my questions on one can shape the next.

Command for step 1: `/start-subchapter 0.2`, with the subchapter's number (skill `.claude/skills/start-subchapter/`). It only prepares the work. The units were agreed when the chapter started, so Claude asks again only if something agreed must change: a source, a unit, a division. It never overwrites a primer or notes that I have started.

| Step | What happens | Example prompt |
|---|---|---|
| 1. Primer | Claude settles the subchapter's rows in "Still open" (chapter primer, section 7), then writes the subchapter's primer: prerequisites, new terms, units with precise readings, common mistakes, questions to answer. Claude tries every exploration first. It also creates the skeleton of my notes: headings, links and questions, without any answer. | `/start-subchapter 0.2` |
| 2. Study | I read or watch the sources, with the primer's questions beside me. | "I don't understand this part of the video: ...", then `/review-unit 0.2a` |
| 3. Explore or exercise | *Exploration* (Chapter 0, or wherever useful): a short experiment without code, described in the primer. I write my prediction before observing. *Exercise* (from Chapter 1): Claude prepares the README, tests and empty functions; I write the solution; Claude reviews it. One at a time. | `/start-exercise 1.3c`, then `/review-unit 1.3c` |
| 4. Write | During each unit, I complete its part of the notes: answers, predictions, observations, explanations, from memory first. They are reviewed with the unit. | Included in `/review-unit 0.2a` |
| 5. Check | Claude reviews the notes as a whole, checks that the primer is covered, then quizzes me without notes, mostly with new questions, and gives me new exercises where relevant. See "Checking a subchapter" below. | `/review-subchapter 0.2` |
| 6. Textbook | Claude creates the empty structure, I write the text, Claude proofreads it. See "Writing the textbook" below. | `/start-textbook 0.2`, then `/review-textbook 0.2` |

**Questions** are of two kinds: *practice*, short and specific, answered right after the reading; and *understanding*, broader, answered without notes at the check.

**Exercises** are planned with the chapter, specified in the subchapter's primer, and created only when I reach their unit, with `/start-exercise` and the unit's number. A unit can contain several: I add a few words to choose one (`/start-exercise 1.3c gradient checker`), and without them Claude lists the exercises and asks. The unit's box is ticked when all of them are finished. A long exercise can also span several units, with a single folder. Claude checks the tests against a private solution, which it does not show me or keep.

The next subchapter starts when the check is passed and the textbook section is proofread. If the check is not passed, we go back to the part that is unclear, or divide the subchapter further.

### Reviewing a unit

Command: `/review-unit 0.1c`, when I have finished the unit. It takes several messages, and can be resumed. In order:

1. Claude checks that the unit is done and that the file is saved.
2. **Questions** (`/review-questions 0.1c`, also usable alone): Claude says what is right, incomplete or wrong, then we discuss it, with one hint at a time. Claude writes the final answer only when I have understood.
3. **Explorations and exercises:** Claude redoes the exploration, or tests and reads the code (`/review-exercises 1.3c`, also usable alone). My code is never rewritten for me.
4. **Notes:** under a source, I can paste the transcript or the text itself. Claude replaces it by a summary, after the questions, because it would give the answers away. Pasted material is never committed: the repository is public.
5. **Further questions:** Claude asks if I have any. Each one is answered now, parked for a later chapter and summarized in the notes under "What we will cover later", or becomes extra practice, a new unit or a division of the subchapter.
6. Claude updates the glossary, the references, `progress.md` and `sources.md`, then proposes a commit. I give the time spent on the unit (see "Recording time" in section 4).

### Checking a subchapter

Command: `/review-subchapter 0.1`, when all the units are reviewed (skill `.claude/skills/review-subchapter/`). It is not a unit: it has a box in `progress.md`, but no letter. In order:

1. **Notes as a whole:** contradictions, gaps between units, errors that the review of one unit cannot see.
2. **Coverage:** every item of the primer (terms, readings, explorations, exercises, common mistakes, questions) is found in the notes. Gaps are settled before going on.
3. **Quiz,** in the chat, without notes, one question at a time. The questions are mostly new, and together they test every idea of the subchapter. A wrong answer is discussed with hints, then tested again on a different case.
4. **Exercises,** new too, when the subject suits them: a calculation or proof on paper, an exploration without code (predict, then observe), or, from Chapter 1, a short program. A coding exercise gets its own folder, `exercises/chNN-check-M-name/`, with tests; I write the solution.
5. **Result:** passed when every idea is understood, if necessary after discussion, and every exercise is finished. Otherwise, I study again what is missing, and the next quiz is about that.
6. **Only then,** Claude adds the questions (C1, C2, ...), the exercises (E1, E2, ...) and their answers to the "Check" section of my notes, updates `progress.md`, and proposes a commit.

### Writing the textbook

After the check of a subchapter, and before the next one. The notes are for studying; the textbook is for a reader, and every word of it is mine. It has a box in `progress.md`, but no letter.

1. **Structure:** `/start-textbook 0.1` (skill `.claude/skills/start-textbook/`). Claude proposes the headings and says what cannot be published as it is, such as a copyrighted text. Once I agree, it creates the files with placeholders that only say where to look, and builds the draft.
2. **Writing:** I write, with the notes and the sources beside me, and check whether more recent information exists. The commands are in `textbook/README.md`.
3. **Proofreading:** `/review-textbook 0.1` (skill `.claude/skills/review-textbook/`). Claude reports errors, omissions, unclear sentences and problems of sources or copyright, and never edits my text. I correct, and it checks again.
4. **Publication:** when nothing important is left, the box is ticked. If no placeholder remains in the book, `latexmk final.tex` builds the final PDF, `textbook/textbook.pdf`, which is then committed.

**Maths and software for the reader.** The book also teaches what I already know but a reader may not: maths, software development, Python. A few lines fit in a panel; otherwise it is a subchapter, or a chapter, placed where the need appears. There are no notes to start from, so these lessons are planned first:

1. `/plan-lesson maths notations` (skill `.claude/skills/plan-lesson/`): we prepare the lesson together. Claude finds which passages need the subject, looks for sources, proposes concepts and examples, and refreshes what I have forgotten. I bring my experience and decide. It also points out what I take for granted. We agree on the concepts, their order, the exercises and the sources. The plan is written in `plan/lessons/maths-notations.md`.
2. `/start-textbook maths notations` creates the structure from this plan. I write.
3. `/review-textbook maths notations` proofreads.

The rules are in `textbook/README.md`. The book starts at Chapter 1 and the notes at 0, so the numbers differ. The commands, `progress.md` and everything outside the book keep the numbers of the notes.

The same commands take a chapter (`0`, for its opening, written after its last subchapter) or `introduction`. Hours of writing are counted apart from the hours of study, so that the roadmap's estimates stay comparable. An extra added after the proofreading is also added to the textbook, if it is useful to a reader.

### Extra practice

I can ask for more at any time: "Give me three more practice questions on 0.1b", "Add an exercise on broadcasting to 1.1". When a clarification shows a gap, Claude offers a specific question or exercise on it, and I decide.

- **Extra question:** added to the primer (section 6) and to my notes, under its unit, with the next free number of the subchapter and the mark "(extra)".
- **Extra exercise or exploration:** added to the unit it belongs to, marked "extra": in the primer (sections 3 and 4), in my notes and in the unit's line of `progress.md`. If that unit is already ticked, or if the extra needs a place of its own, it becomes a new unit instead, with the next free letter, listed after the others and before the check. Then `/start-exercise` creates the exercise.
- **Nothing is renumbered,** and what I already wrote is not changed.
- **After the check of a subchapter,** extras can still be added to it. They are done like the others, without passing the check again.
- Once added, an extra is part of the chapter: it is done, or dropped by my decision, before the chapter closes.
- If the extras become a subject of their own, the subchapter is divided further instead.

### Project milestone

From Chapter 4, when the chapter has one. It gets its own subchapter. Agree on the design in plan mode before any file changes: "Here is the milestone. Let's agree on the design first."

### The last subchapter, and closing a chapter

**The last subchapter of every chapter only sums it up.** It contains nothing new to study: no reading, no video, no extra. Those go to earlier subchapters. It has two parts:

1. **Its units:** I write a summary of the whole chapter from memory (a map, a text, a table), then compare it with my notes and complete it. Reviewed with `/review-unit`, like any unit.
2. **The check of the chapter,** with `/review-chapter 0` (skill `.claude/skills/review-chapter/`). It replaces `/review-subchapter` for this last subchapter, because it covers all of them:

| Step | What happens |
|---|---|
| Completeness | Every concept, question, source, exercise, extra, postponed item and parked question due in the chapter was covered; the notes of the subchapters agree with each other |
| Test, without notes | A quick round on every concept, then questions that connect several subchapters. New questions, not those of the earlier checks |
| Exercises | One or two, combining several subchapters, when the chapter suits them |
| "Done when" | Every criterion of the roadmap, one at a time, with its evidence: test output, plots, or my own explanation |
| Notes | Only then, Claude adds the questions, exercises, answers and evidence to the notes of the last subchapter |
| Textbook | The last subchapter, if it is useful to a reader, and the opening of the chapter are written and proofread |
| Closing | What the next chapter needs is ready; hours are compared with the estimate, and the next estimates revised if needed; the chapter's list of units leaves `progress.md`, and its row becomes "done" |

It can take several sessions. The next chapter starts only when every criterion is met. If one is not, I go back to the subchapter concerned.

**When stuck, at any step:** "Give me one hint, not the solution." Ask for the next hint only after trying again.

---

## 4. Session habits

- **Start:** Claude reads `plan/progress.md`.
- **Between subchapters or exercises:** run `/clear` to start with an empty conversation. `progress.md` carries the state across.
- **Before larger changes:** press `Shift+Tab` until plan mode is on. Claude then proposes a plan before changing files.
- **End:** give Claude the hours spent, have it update `plan/progress.md` and check that every decision of the session is written in the repository (section 5), then commit.
- **Hours count:** they are used to revise the roadmap's time estimates.

### Recording time

I give the time of each unit, of each check, of the chapter's overview and of the writing of each part of the textbook. Claude never estimates them; it adds them up. Format: `1h25`, `0h25`, `2h`, or `5m` for a few minutes. `–` means not known yet.

| Level | Notes, at the end of the title | `progress.md` | Textbook, line before the title |
|---|---|---|---|
| Unit | `## 0.1.3 Tokens (Time: 0h30)` | `- [x] 0.1b tokens (0h30)` | `\studytime{0h30}` |
| Check | `## 0.1.6 Check (Time: 1h15)` | `- [x] check: ... (1h15)` | `\studytime{1h15}` |
| Subchapter: sum of its units and its check | `# 0.1 What is an LLM? (Time: 4h35)` | "spent: 4 h 35" | `\studytime{4h35}` |
| Chapter: sum of its subchapters and its overview | `# Chapter 0: Orientation (Time: 4h40, overview: 5m)` | "Chapters" table | `\studytime{...}`, once the chapter is closed |
| Writing the textbook, apart from all of these | – | `- [x] textbook: ... (writing: 2h)` and the "Textbook" table | not shown |

A unit that covers several sections of the notes has its time on the first one, with its letter: `(Time: 1h10, unit 0.2c)`.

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
| Design, commands and rules of the textbook | `textbook/README.md`, `textbook/textbook.sty` |
| What is done, what is next, hours | `progress.md` |
