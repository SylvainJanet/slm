# Textbook

The source of the book, in LaTeX. **Every sentence of the book is written by its
author.** Claude only prepares the structure (`/start-textbook`) and proofreads
(`/review-textbook`): see `plan/workflow.md`, "Writing the textbook".

## Install

[TeX Live](https://tug.org/texlive/windows.html) 2026 or later, full installation.
Then restart the programs that will use it (terminal, VS Code, Claude). In VS Code, the extension "LaTeX Workshop" builds the
book each time a file is saved, and shows the PDF. Open the root of the
repository in VS Code: `.vscode/settings.json` selects the recipe that uses
LuaLaTeX. The default recipe uses another LaTeX engine and fails.

## Build

From this folder:

| Command | Result |
|---|---|
| `latexmk` | The draft, with the placeholders in red: `build/main.pdf` |
| `latexmk final.tex` | The final version, copied to `textbook.pdf`. It stops at the first placeholder left, and then leaves `textbook.pdf` unchanged |
| `latexmk commands.tex` | The commands, with examples, copied to [`design.pdf`](design.pdf) |
| `latexmk -C` | Deletes the generated files |

`build/` is ignored by git. `textbook.pdf` is the public version: commit it only
when a section has been proofread, because git keeps every copy. Close it in PDF
readers that lock files before building the final version. `design.pdf` is
committed too: build it again when a command changes.

## Files

| File | Content |
|---|---|
| `main.tex` | Order of the parts, title |
| `textbook.sty` | Design and commands |
| `frontmatter/` | Title and copyright pages, dedication, introduction |
| `chapters/NN-name/` | `NN-name.tex` opens the chapter; `MM-name.tex` is a subchapter and `MM-name-answers.tex` its answers. Same names as in `notes/` |
| `backmatter/` | List of the answers, glossary, bibliography |
| `figures/` | Images, listed in its README with their origin and licence |
| `exercises/` | Code exercises: problem and solution |

## Commands

[`design.pdf`](design.pdf) shows every command below, with the code to copy and
its result.

| Command | Effect |
|---|---|
| `\newterm{token}`, `\newterm[tokens]{token}` | First use of a term: emphasized, linked to the glossary. The optional text replaces the printed form |
| `\term{token}`, `\term[tokens]{token}` | Later use, optional: a fine dotted underline, still linked |
| `\textcite[p. 3]{key}`, `\parencite[p. 3]{key}` | Citation in the sentence, or in parentheses. A note at the bottom of the page is added automatically, with the title and the number of the source in the bibliography: one per source and per page, numbered from 1 in each chapter. Only the sources cited are in the bibliography, with every page where they are cited |
| `\enquote{...}` | Short quotation, followed by its citation. For a longer one: `sourcequote`, below |
| `\begin{question}{id}`, `\begin{answer}{id}` | Linked in both directions by the same `id`, numbered automatically |
| `\begin{exercise}{id}`, `\begin{solution}{id}` | The same for exercises |
| `\exercisecode{numpy-basics}` | A sentence with links to the problem and the solution on GitHub, and the address of the folder that contains both |
| `\topic{maths}` | What a part teaches: `llm`, `maths` or `software`. On the line before `\chapter` if the whole chapter has one topic; otherwise before each of its `\section`, and not before the chapter. The build warns if this is not followed. An icon before the title, and the name in small grey letters, also in the contents |
| `\partlink{sec:name}` | Number, title and page of a chapter or subchapter that exists, with a link |
| `\partentry{sec:name}` | The same, with its study time. Used for the descriptions of the chapters in the introduction |
| `\studytime{1h25}` | On the line before a `\chapter`, `\section` or `\subsection`: the time to study it, small and grey, at the end of the title and in the contents. On the page, the number of the title comes before it, to show what it covers. Write `1h25`, `0h25`, `2h` or `25m` |
| `\tok{ the}` | A token, with its spaces visible |
| `\towrite{...}` | Placeholder: replace it by the text |

### Voices

| Voice | Command | Use |
|---|---|---|
| Direct voice | none | The author's own words: the normal text |
| Quotation | `\begin{sourcequote}[ch. 1]{key}` | The exact words of a source, when a summary would only reword them |
| Summary | `\begin{sourcesummary}[7:47--14:27]{key}` | The ideas of a source, in the author's words. A reader who knows the source can skip it |
| Side remark | `\begin{remark}[title]` | A small point beside the subject, or what a source does not say |
| From the future | `\begin{future}[Inference and efficiency]{sec:name}` | Needs concepts introduced later. Shows a link to the section with this label or, until it is written, the text between brackets |
| For the software engineer | `\begin{engineer}[title]` | What the subject changes or explains in the daily use of LLMs |
| For the mathematician | `\begin{mathematician}[title]` | What to skip, how to interpret something, where to read further |
| Maths basics | `\begin{mathsbasics}[title]` | The few lines of maths needed by a reader who does not know them |
| Software basics | `\begin{softwarebasics}[title]` | The same for software development and Python |

- Each one ends with `\end{...}`. The parts between brackets are optional, but
  give the title of the chapter in `future` as long as the section does not exist.
- `\learnmore{sec:name}`, as the last line of a panel, links to the chapter or
  subchapter that explains the subject.
- A bar marks what comes from a source, a panel what the author adds. An addition
  based on another source cites it.
- Any voice can be inside any other. One level is usually enough. An inner voice
  is never split between two pages, so keep it well under a page.
- `\futureref[Inference and efficiency]{sec:name}` gives the link of `future` in normal text.

`key` is an
entry of `backmatter/references.bib`, and the terms are in
`backmatter/glossary.tex`. In LaTeX, `%`, `#`, `&`, `_` and `$` are written with a
backslash before them.

## Chapters and subchapters on maths and software

The book teaches LLMs, but also the maths and the software development that its
readers may lack. They can skip what they know, and the links bring them back.

- **Size decides the form:** a `mathsbasics` or `softwarebasics` panel for a few
  lines, a subchapter for several pages, a chapter for a large subject. A panel
  that is not enough links to the subchapter or chapter with `\learnmore`.
- **Place:** where the need appears, once the reader has seen why it is useful.
  The idea comes first in words, then the formula.
- **Plan:** a subchapter or chapter has no notes. `/plan-lesson maths notations`
  prepares it, in `plan/lessons/`.
- **Numbers:** they start at Chapter 1 and follow the order of the book, whatever
  the topic, so they differ from those of `notes/`, which start at 0. In the text, link with `\ref` and labels, and
  never write a number by hand. The table "Textbook" of `plan/progress.md` gives
  both numbers.
- **Files:** `chapters/NN-name/maths-name.tex` for a subchapter,
  `chapters/maths-name/maths-name.tex` for the opening of a chapter, or
  `software-`. The others keep the names of the notes, numbers included.

## Reading on paper

The book must also work once printed, where nothing can be clicked: a link always
comes with a page, a number, an alphabetical list or a full address. Do not hide
an address behind words with `\href`: use `\url`, or cite the page as a source.

- The notes of a voice are printed after its end: if it covers several pages, on
  the last one.
- In the caption of a figure, the number of the source is printed directly,
  without a note.

## Sources and copyright

- **Every claim is accounted for:** a source, the author's own reasoning, or the
  author's own experiment, with the tool, its settings and the date. An AI tool
  is never a source.
- **Cite what was consulted.** If a source only reports another one, read and
  cite the original, or say "cited in". Give the access date of a web page and
  the time range of a video.
- **A summary is in the author's words.** Following the sentences of a source
  closely is not a summary, even with a citation.
- **Quotations** are exact, short, marked as such, located (page, time), and
  useful to the text around them.
- **Figures** are drawn by the author by default. One redrawn from a source says
  "after ..." with a citation. An image by someone else needs a licence
  compatible with the book, or a written permission, and its caption gives the
  author, the source and the licence.
- **Public domain** is checked for the text **and** its translation, in France
  (usually 70 years after the author's death) as well as in the United States.
  Project Gutenberg checks only the United States.
- **Material by others is not covered by the licences below.** The copyright page
  says so.

## Licences

The book is under [CC BY-SA 4.0](LICENSE), except `exercises/`, which is under the
[GNU GPL v3](../LICENSE) like the other code of the repository.
