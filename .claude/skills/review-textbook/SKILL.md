---
name: review-textbook
description: Proofread a part of the textbook of the SLM project written by the user - language, mathematics, facts, outdated information, sources and copyright, omissions, terms, links, code - and report the problems without ever editing the text; once all is settled, build the final PDF. Use only when the user asks to proofread, review or check the textbook, e.g. "/review-textbook 0.1", "/review-textbook 0" "/review-textbook introduction" or "/review-textbook maths notations". Not for creating its structure (start-textbook), nor for the notes (review-unit, review-subchapter).
argument-hint: "[subchapter, chapter, introduction, or maths/software and a subject, e.g. 0.1]"
arguments: part
---

# Proofread the textbook: $part

Find what is wrong, unclear, missing or not properly attributed, and explain it, so that the user can correct it. **You report; the user writes.** Every sentence of the book is theirs:

- Never edit the text, even for a typo. Give the correct form of a misspelled word or of a wrong number, but no rewritten sentence: say what is unclear and why.
- If they ask how to say something, explain the idea and the difficulty. Do not dictate a sentence to copy.
- You may repair a LaTeX command, a label or a bibliography entry, after telling them.

Below, `N.M` is the subchapter, with its number in the notes: the number in the book can differ. A lesson on maths or software has no notes or primer: compare it with its plan in `plan/lessons/` and with the passages that need it. For a chapter, review its opening, then what links its subchapters: order, repetitions, contradictions.

## Step 1. Check that it can be reviewed

Read the `.tex` files of the part and its answers, `plan/progress.md`, and run `git status` and `git diff`. Stop and say so if:

- **The part does not exist.** Point to `/start-textbook`.
- **It is not finished:** some `\towrite` are left. List them, and ask whether to review the rest now. The part cannot be marked as proofread before they are gone.
- **The file does not match what the user says.** It is probably not saved in their editor.

Then build the draft (`latexmk` in `textbook/`). If it fails, find the cause first.

## Step 2. Read it as a reader

Read the PDF, not only the source: the reader knows only the earlier parts of the book. Then check, in this order:

**Correctness**
- Do every calculation, proof and unit conversion again. Check the notation against the earlier parts.
- Check every fact and number in its source. Redo explorations and experiments with the settings given.
- Search online for what may have changed since the source was published: prices, records, sizes, versions, "the largest", "today". Say what is outdated, with a recent source.
- Test each explanation: could a reader deduce something false from it?

**Sources and copyright.** Apply every rule of that section in `textbook/README.md`, by opening the sources:
- Each claim has a source, or is clearly the user's reasoning or experiment. A fact that comes only from the notes may come from you: it needs a real source.
- The source really says what the text claims, at the page or time given.
- Each passage has the right voice: normal text for the user's own words, `sourcequote` for exact words, `sourcesummary` only for what is in that source, and the panels (`remark`, `future`, `engineer`, `mathematician`, `mathsbasics`, `softwarebasics`) for the user's additions, with their own citation if they rely on a source ("Voices" in `textbook/README.md`). A voice inside another one is short: it is not split between pages.
- Each `future` is understandable without the later chapter, and names the right one. If its section now exists, its label is the right one and the link appears: a wrong label is not reported by the build.
- Compare each summary with its source. Report sentences that follow it too closely.
- Quotations are exact, short and located. Figures are listed in `textbook/figures/README.md`, and their licence allows the use.
- Bibliography entries are complete and correct, and their links open.

**Omissions**
- Compare with the notes, the primer and the glossary: ideas, common mistakes, questions, exercises. List what is missing: leaving it out may be a choice.

**Structure**
- Each new term is marked once with `\newterm`, where it is first explained, in the whole book; its definition is correct and agrees with the text. No term is used before it is introduced.
- Each question can be answered from the text before it, and has a correct and complete answer. Each exercise has a solution.
- Cross-references lead to the right place, and no number of a chapter or subchapter is written by hand.
- It also works on paper ("Reading on paper" in `textbook/README.md`): no address hidden behind words.
- The introduction describes the part, and the description agrees with its content.
- The topics are right, and the build gives no warning about them.
- **Read it as someone who knows neither the maths nor the tools:** each notation is explained before it is used, in the text, in a short panel, or by a link to an earlier part. The idea is understandable in words, without the formula. A part on maths or software first says which problem it solves.
- Each `\studytime` is the time given in the notes, and none is missing.

**Language**
- Spelling (British, like the rest), grammar, punctuation, repetitions, ambiguous sentences. Consistent words for the same thing.

**Code**
- `uv run pytest textbook/exercises/name/solution` passes; the same with `problem` fails only with `NotImplementedError`.
- The statement, the README and the tests agree. The links to GitHub open (only once pushed).

**Build**
- No undefined reference or citation, no missing character, no text running into the margin (`build/main.log`, `build/main.blg`).

## Step 3. Report

Give the remarks in the chat, grouped by importance, numbered so that the user can answer:

1. **Must be corrected:** errors, claims without a source, copyright problems, missing answers.
2. **Should be improved:** unclear, incomplete or outdated passages.
3. **Typos and details.**

For each one: a link to the file and line, the words concerned, what is wrong, why, and the source or calculation that shows it. Say what you could not check. Do not invent remarks to fill the list, and say plainly when a part is good.

Then stop: the user corrects. They may refuse a remark that is a matter of taste. If they disagree on a fact, consider seriously that they are right, and look at the source again together.

## Step 4. Check again

When the user says it is corrected, read `git diff`, check each remark, and check that the corrections introduced no new problem. Repeat until nothing is left in the first group, and every other remark is settled or refused.

If the review shows an error in the notes, say so: the notes are corrected too, after the user agrees.

## Step 5. Mark it as proofread

- **`plan/progress.md`:** tick the textbook box of the part. "Next step" is `/start-subchapter` with the next number, or the next chapter. Ask for the hours of writing, never estimate them: they go at the end of the textbook line, `(writing: 2h)`, and in the "Textbook" table, apart from the hours of study. Session log: one line.
- **Final version:** run `latexmk final.tex` in `textbook/`. It updates `textbook/textbook.pdf` itself, only if the build succeeds. Look at the PDF, and make sure that the root `README.md` links to it. If it stops, a placeholder is left elsewhere (the introduction, for example): say which, and that the PDF will be published once it is written.

## Step 6. Verify, report, commit

- [ ] No sentence of the book was written or changed by you (`git diff`).
- [ ] Nothing of the first group is left. What the user refused is listed in the report.
- [ ] `textbook.pdf`, if updated, contains no placeholder, and its links work.
- [ ] `git diff` shows only intended changes.

Report briefly what was corrected and what could not be checked. Then ask whether to commit, directly on `main`, as "Complete $part in the textbook". Do not push.
