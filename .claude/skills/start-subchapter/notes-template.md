# Template for the skeleton of the notes

Structure of `notes/NN-name/MM-short-name.md` before the user starts. It saves them the formatting; the content is theirs.

**What is filled in:** title, goal, prerequisites and the idea in one paragraph (copied from the primer), headings, links to the sources, the questions, the instructions of the explorations, the common mistakes.

**What stays empty:** everything under a source, every answer, every prediction and observation. No hints and no "to do" text.

Text in `<angle brackets>` is to be replaced.

---

```markdown
# <N.M> <Title> (Time: –)

**Goal:** <copied from the primer>

**Prerequisites:** <copied from the primer>

## <N.M>.1 The idea in one paragraph

<copied from the primer>

## <N.M>.2 <Name of study unit a> (Time: –)

### <N.M>.2.1 <Author>, [*<Title>*, <range>](<link>)

### <N.M>.2.2 Questions

**Practice**

<details>
<summary>1. <Question 1, copied from the primer></summary>

</details>

**Understanding**

<details>
<summary>3. <Question 3></summary>

</details>

## <N.M>.3 <Name of study unit b> (Time: –)

...

## <N.M>.<k> Explore (Time: –)

For each one, **write your prediction before looking.** A wrong prediction is the useful part.

### <N.M>.<k>.1 <Title of the exploration>

<Instructions copied from the primer>

## <N.M>.<k+1> Check (Time: –)

### <N.M>.<k+1>.1 Questions

<Empty: filled by `/review-subchapter` after the quiz, which also adds a section "Exercises" at the end if there are any>

### <N.M>.<k+1>.2 Common mistakes

<copied from the primer>
```

---

## Rules

- One section per study unit, in order, with one heading per source, then the unit's questions.
- An exercise gets a section with its name and a link to its folder, `exercises/chNN-<name>/`, even though the folder does not exist yet.
- Question numbers are the same as in the primer.
- Inside `<summary>`, Markdown is not rendered: write `<code>Hello</code>`, not backticks, and avoid formulas.
- Leave an empty line after `</summary>` and before `</details>`, otherwise Markdown inside is not rendered.
- Copied text must stand alone: replace the primer's short names and numbered references (DD, [3]) by the full title or a direct link.
- `(Time: –)` stays as it is: the user gives the real time of each unit and of the check, never an estimate ("Recording time" in `plan/workflow.md`). A unit that covers several sections has it on the first one, with its letter: `(Time: –, unit <N.M>c)`. The section "The idea in one paragraph" has none.
