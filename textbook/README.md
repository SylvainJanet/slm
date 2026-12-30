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
| `\term{token}`, `\term[tokens]{token}` | Later use, optional: looks like normal text, still linked |
| `\textcite[p. 3]{key}`, `\parencite[p. 3]{key}` | Citation in the sentence, or in parentheses. Only the sources cited are in the bibliography, with every page where they are cited |
| `\enquote{...}` | Short quotation, followed by its citation. For a longer one: `sourcequote`, below |
| `\begin{question}{id}`, `\begin{answer}{id}` | Linked in both directions by the same `id`, numbered automatically |
| `\begin{exercise}{id}`, `\begin{solution}{id}` | The same for exercises |
| `\exercisecode{ch01-name}` | Links to the problem and the solution on GitHub |
| `\studytime{1h25}` | On the line before a `\chapter`, `\section` or `\subsection`: the time to study it, small and grey, at the end of the title and in the contents. Write `1h25`, `0h25`, `2h` or `25m` |
| `\tok{ the}` | A token, with its spaces visible |
| `\towrite{...}` | Placeholder: replace it by the text |

### Voices

| Voice | Command | Use |
|---|---|---|
| Direct voice | none | The author's own words: the normal text |
| Quotation | `\begin{sourcequote}[ch. 1]{key}` | The exact words of a source, when a summary would only reword them |
| Summary | `\begin{sourcesummary}[7:47--14:27]{key}` | The ideas of a source, in the author's words. A reader who knows the source can skip it |
| Side remark | `\begin{remark}[title]` | A small point beside the subject, or what a source does not say |
| From the future | `\begin{future}[Chapter 16]{sec:name}` | Needs concepts introduced later. Shows a link to the section with this label or, until it is written, the text between brackets |
| For the software engineer | `\begin{engineer}[title]` | What the subject changes or explains in the daily use of LLMs |
| For the mathematician | `\begin{mathematician}[title]` | What to skip, how to interpret something, where to read further |

- Each one ends with `\end{...}`. The parts between brackets are optional, but
  give the chapter in `future` as long as the section does not exist.
- A bar marks what comes from a source, a panel what the author adds. An addition
  based on another source cites it.
- Any voice can be inside any other. One level is usually enough. An inner voice
  is never split between two pages, so keep it well under a page.
- `\futureref[Chapter 16]{sec:name}` gives the link of `future` in normal text.

`key` is an
entry of `backmatter/references.bib`, and the terms are in
`backmatter/glossary.tex`. In LaTeX, `%`, `#`, `&`, `_` and `$` are written with a
backslash before them.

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
