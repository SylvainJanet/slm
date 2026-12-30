---
name: start-textbook
description: Create the empty structure of a part of the textbook of the SLM project, from the finished notes or the plan of a lesson - files, headings, empty question, answer and exercise blocks, glossary terms, bibliography entries, code exercises - and never a sentence of its content. Use only when the user asks to start, prepare or add something to the textbook, e.g. "/start-textbook 0.1", "/start-textbook 0" (opening of a chapter) "/start-textbook introduction", or "/start-textbook maths notations" and "/start-textbook software python-project" (lessons planned with plan-lesson). Not for planning a lesson (plan-lesson), nor for proofreading (review-textbook), nor for the notes (start-subchapter).
argument-hint: "[subchapter, chapter, introduction, or maths/software and a subject, e.g. 0.1]"
arguments: part
---

# Structure of the textbook: $part

Prepare the files so that the user only has to write. **Every sentence of the book is the user's.** You write headings, labels, commands, names of terms and bibliographic data. You never write a sentence, a definition, a caption, a question, an answer or an exercise statement, not even a first version, and not even copied from the notes: part of the notes was written by you.

Below, numbers are those of the notes: the number in the book can differ. `N.M` is the subchapter, `NN` the chapter and `MM` the subchapter on two digits. Files have the names of the notes: `notes/NN-name/MM-short-name.md` gives `textbook/chapters/NN-name/MM-short-name.tex`.

**A lesson on maths or software** (`maths <subject>`, `software <subject>`) has no notes, primer or check: its plan, `plan/lessons/<topic>-<subject>.md`, replaces them. The steps are the same, with these differences:
- Step 1: if there is no plan, point to `/plan-lesson`. A single panel needs none: the user writes it directly.
- Steps 2 and 3: the headings, questions, exercises, terms and sources are those of the plan. Say what you change.
- Step 4: the names of files are in "Chapters and subchapters on maths and software" of `textbook/README.md`, and the topic is `\topic{maths}` or `\topic{software}`, with the change to the rest of the chapter that "Topic" describes. A placeholder names the concept and its place in the plan. No `\studytime`, unless the user gives one. Say where `\learnmore` can link to it.
- Step 5: update the numbers in the book of the parts after it, in the "Textbook" table.

## Step 1. Check that it can start

Stop and tell the user, without changing anything, if:

- **The part is missing or unknown.** Say which textbook box comes next in `plan/progress.md`.
- **The notes are not final:** the check of the subchapter is not ticked. Point to `/review-subchapter` or `/review-chapter`.
- **It already exists:** its `.tex` file is there (for the opening of a chapter: something other than a comment stands before the first `\input`). Never overwrite it, even if it seems empty. List what is missing, and offer to add only that.

Also run `git status`, and mention uncommitted changes.

## Step 2. Gather

- The notes of the part, whole, its primer, and the exercises it links to.
- `notes/glossary.md` and `notes/references.md`: the rows introduced in this part, and the sources it uses.
- `textbook/README.md` (commands, "Sources and copyright"), `textbook/textbook.sty`, and the most recent subchapter of the book as a model.

## Step 3. Propose the structure, then wait

Present, in the chat:

1. **Headings.** They follow the notes, with these differences: a heading names a theme, never a video or an article, and personal parts (wrong predictions) disappear. `\section` is N.M, `\subsection` N.M.1, `\subsubsection` N.M.1.1.
2. **Questions, explorations and exercises,** with their number in the notes. Explorations become exercises: the reader predicts, and the result is in the solutions.
3. **New terms** and **sources**.
4. **What a reader may lack:** each notation, idea of maths or tool that the notes take for granted. For each one, propose a `mathsbasics` or `softwarebasics` panel, a link to a part that exists, or a new lesson (`/plan-lesson`), only if a panel is not enough.
5. **What cannot be published as it is:** copyrighted quotations or images, facts without a source, results that depend on a text to replace. Propose a replacement: a public-domain text, a figure to draw.

Wait for the user's agreement. They can change any heading.

## Step 4. Write the files

- **`MM-short-name.tex`:** the headings, a `\label{sec:short-name}` for the subchapter, and one `\towrite{...}` per passage. A placeholder only says where to look: the section of the notes, the key and range of the source, the tool. No idea, no result, no answer.
- **Topic:** `\topic{llm}` on the line before the `\chapter` if all its subchapters have the same topic, and then on none of them. When a part with another topic is added to the chapter, move it: none on the chapter, one on each `\section`. The build warns if this is not followed.
- **Study times:** `\studytime{1h25}` on the line before each `\section` and `\subsection` that has a time in the notes, with the same value. The time of a chapter is added when the chapter closes. If a time is still `–`, ask the user.
- **Questions and exercises:** empty blocks, with an `id` of a few words in kebab-case, unique in the whole book.
- **`MM-short-name-answers.tex`:** starts with `\answersfor{sec:short-name}`, then one empty `answer` or `solution` for each `id`, in the same order.
- **Links between files:** `\input` the subchapter in `NN-name.tex`, and its answers in `backmatter/solutions.tex`, in the order of the book. For a new chapter, `NN-name.tex` has the title, a label and a comment that keeps the place of the opening, and is added to `main.tex`. The opening gets its `\towrite` only with `/start-textbook N`, after the last subchapter: a placeholder there would block the final PDF until then.
- **`frontmatter/introduction.tex`,** "Description of each chapter and subchapter": an entry for the new part, in the order of the book, with `\partentry` and a `\towrite` for its role and who can skip it. Never change the other entries.
- **`backmatter/glossary.tex`:** each new term, in alphabetical order, with a `\towrite` as its description. A term that is already there stays as it is.
- **`backmatter/references.bib`:** each new source, in alphabetical order of keys, with the key of `notes/references.md`. Open the source and check every field: complete list of authors, exact title, date, publisher, DOI if there is one, access date for a web page. Never fill in a field from memory.
- **Code exercises,** in `textbook/exercises/name/` (name of the folder in `exercises/` without `chNN-`, because the book has other numbers):
  - `problem/`: README (goal, functions to write, rules, how to run), empty functions, tests. As in steps 4 to 6 of `/start-exercise`, but for an unknown reader: no link to the notes or primers, no source material, nothing about the user;
  - `solution/`: the same files, functions still empty. The user writes the solution, and can start from their own in `exercises/`, which is never modified;
  - in the book, `\exercisecode{name}` in the exercise.

## Step 5. Progress

- `plan/progress.md`: "Next step" is writing this part, with the path of its file. The textbook box stays unticked. Add its row to the "Textbook" table, with its number in the book. Session log: one line, hours as reported or "not reported".

## Step 6. Verify

- [ ] `latexmk`, run in `textbook/`, builds the draft without error, undefined reference or undefined citation (`build/main.log`, `build/main.blg`). Look at the new pages of the PDF.
- [ ] Every question has an answer block, and every exercise a solution block.
- [ ] Every question, exercise and section of the notes has a place, or was left out with the user's agreement.
- [ ] Read `git diff` line by line: outside the headings and the code exercises, there is no sentence of content.
- [ ] Every link of a new bibliography entry opens.
- [ ] Code: `uv run pytest` on `problem/` and on `solution/`, one at a time, fails only with `NotImplementedError`; the tests pass with a private solution, then deleted.
- [ ] No text of the user's was changed, in the book or in the notes.

## Step 7. Report

Keep it short: the file to write in, how many passages, questions and definitions, what needs special care (a text to replace, a fact without a source), and the command that builds the draft. Say that `/review-textbook` comes next. Then ask whether to commit, directly on `main`, as "Add the structure of $part to the textbook".
