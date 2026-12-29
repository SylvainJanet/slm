# Working with Claude Code: workflow

How I use Claude Code to go through `plan/roadmap.md`, one chapter at a time. The roadmap says **what** to learn and build; this file says **how** a chapter is worked through. `CLAUDE.md` gives Claude Code the same rules in short form.

---

## 1. Principles

- **One chapter at a time.** Claude reads section 2 of the roadmap and the current chapter, not the whole file, which is too long to load every session.
- **I do the learning work.** Otherwise Claude Code would tend to solve everything for me.

| Claude writes | I write |
|---|---|
| Primers | Notes, glossary and bibliography entries |
| Exercise READMEs, tests, empty functions | Exercise solutions |
| Repository setup and tooling | Core project code: tokenizer, model, gradients, optimizers, training loop |
| Reviews, hints, quizzes | Explanations and derivations |

- **Exceptions are explicit.** Claude writes my part only when I ask for it.
- **`CLAUDE.md` guides Claude but does not enforce anything.** If Claude starts solving something that is mine, stop it and remind it of the split.

---

## 2. Files

```
slm/
├── CLAUDE.md             # instructions Claude Code loads at the start of every session
├── plan/
│   ├── roadmap.md        # what to learn and build
│   ├── workflow.md       # this file
│   ├── progress.md       # current chapter, what is done, what is next, hours spent
│   └── primers/          # ch00.md, ch01.md, ...
├── notes/
├── exercises/
└── project/              # from Chapter 4
```

The copies in git are the main ones. A Claude Code session started in a terminal does not see the claude.ai Project, so when a plan file changes, update the Project's copy too.

## 3. The chapter loop

| Step | What happens | Example prompt |
|---|---|---|
| 1. Primer | Claude introduces the chapter: prerequisites, new terms, reading list, common mistakes, questions to answer. It also covers any decision the roadmap defers to this chapter. | "Write the primer for Chapter 1." |
| 2. Study | I read the sources, then test myself on the primer's questions. | "Quiz me on the primer's questions, one at a time." |
| 3. Notes | I write the chapter in `notes/`. Claude reviews it and points out errors, without rewriting. | "Review notes/01-math-toolbox for errors. Don't rewrite it." |
| 4. Exercises | One at a time. Claude prepares the README, tests and empty functions; I write the solution; Claude reviews it. | "Set up the softmax exercise: README, tests and empty functions." |
| 5. Project milestone | From Chapter 4, when the chapter has one. Agree on the design in plan mode before any file changes. | "Here is the milestone. Let's agree on the design first." |
| 6. End | Check every "Done when" criterion with evidence: test output, plots, or my own explanation. | "Check each 'Done when' criterion and show me the evidence." |

**When stuck, at any step:** "Give me one hint, not the solution." Ask for the next hint only after trying again.

The next chapter starts only when every criterion is met.

---

## 4. Session habits

- **Start:** Claude reads `plan/progress.md`.
- **Between exercises or chapters:** run `/clear` to start with an empty conversation. `progress.md` carries the state across.
- **Before larger changes:** press `Shift+Tab` until plan mode is on. Claude then proposes a plan before changing files.
- **End:** give Claude the hours spent, have it update `plan/progress.md`, then commit.
- **Hours count:** they are used to revise the roadmap's time estimates.

---

## 6. Changing the plan

If the roadmap turns out to be wrong, outdated, too basic or too detailed, Claude proposes a change and I decide. It never edits the roadmap silently.