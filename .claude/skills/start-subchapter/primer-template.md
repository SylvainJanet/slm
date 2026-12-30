# Template for a subchapter primer

Structure of `plan/primers/chNN-M-short-name.md`. Keep the section numbers, the unit headings and the **Result** lines exactly in this form: the notes and the reviews refer to them. `plan/primers/ch00-1-what-is-an-llm.md` is a complete example.

Text in `<angle brackets>` is to be replaced.

Style: plain words, short sentences, no unexplained jargon. The reader has a solid but theoretical mathematical background, and knows only the machine learning of the earlier subchapters.

---

```markdown
# Primer <N.M>: <Title>

**Goal:** <what the reader will be able to explain or do>. <What stays out, and where it is taught.>

**Time:** about <X> hours. **Prerequisites:** <earlier subchapters and results used, or "none">

---

## 1. The idea in one paragraph

<The whole subject in plain words, before any detail. Five to eight sentences.>

---

## 2. Terms

| Term | Rough meaning | Taught in |
|---|---|---|
| **<Term>** | <one or two sentences; numbers have a source, e.g. [1]> | <Ch. X, or "here"> |

<Terms already in the glossary that are used again: names only, with a link.>

---

## 3. Units

### <N.M>a: <name> (≈<X> min)

1. <Author>, [*<Title>*, <range or sections>](<link at the right second>) (<length>). <What to look for. What to let pass, and where it comes back.>

**Result:** answers to questions <i> to <j>.

### <N.M>x: explore (≈<X> min)

See section 4.

**Result:** your predictions and observations, in the notes file.

### <N.M>x: exercise, <name> (≈<X> min)

See section 4.

**Result:** <function or program>, with all its tests passing.

### Check (≈<X> min)

First check that you could define each term of section 2 yourself.

Command: `/review-subchapter <N.M>`. Your notes are reviewed as a whole and compared with this primer, then you are quizzed without notes, mostly with new questions, and given new exercises if the subject suits them. Questions, exercises and answers are then added to your notes. Report your hours, and say which questions to park for later chapters.

---

## 4. Explorations and exercises

### A. <Exploration: a question as title>

<Tool and link. Exact settings, and why the default ones would mislead. Size of the first download.>

**Write your prediction before looking.** <What to predict, for which exact inputs.>

**Limits of this tool.** <What its display does not show, or distorts.>

### B. <Exercise>

- **Goal:** <the one concept it isolates>
- **You write:** <functions, with inputs and outputs>
- **Tests:** <what they will check, including edge cases>
- **Folder:** `exercises/ch<NN>-<name>/`, created by `/start-exercise <unit> <short name>` when you reach it

---

## 5. Common mistakes

- **"<The mistake, as someone would say it.>"** <Why it is wrong.>

---

## 6. Questions

**Practice** questions are short and specific: answer them right after the reading. **Understanding** questions are broader: you should be able to answer them without notes at the end.

### <N.M>a: <name>

**Practice**

1. <a small computation, a concrete case, one precise fact to apply>
2. <...>

**Understanding**

3. <a definition as a mathematical object, "why", "what happens if", a comparison>
4. <...>

### <N.M>b: <name>

...

---

## 7. Sources

1. <Source of a fact stated in this primer>: <link>
```

---

## Writing the parts

- **Units** keep the names and letters agreed in `progress.md`. Each study unit has its own questions.
- **No unit for writing the notes:** they are written during each unit. The time of a unit includes them.
- **The check is not a unit:** it has no letter, and comes after the last unit. Count about one hour, or an hour and a half where a coding exercise is likely. Do not prepare its questions and exercises in the primer: `/review-subchapter` finds them when the time comes.
- **Time:** use the hours really spent on earlier units. Studying a video, answering and reviewing take several times its length.
- **Questions** come in two kinds, for every study unit, numbered in one sequence through the subchapter. There is no fixed number: write as many as the unit needs. A dense unit may need many more than a light one. Cover every idea that matters in the unit, without repeating the same question to fill a list.
  - *Practice*: specific, with one clear answer, a few minutes each. They apply one idea to a concrete case, from easy to harder. Not recall of a sentence from the source.
  - *Understanding*: broad, answered in a few sentences or a short argument. At least one in the subchapter prepares what comes next.
  - Together, the practice questions of a unit should be enough preparation for its understanding questions.
- **Exercises:** a unit can contain several, and a long one can span several units. Each has its own block in section 4, with a distinct short name, which is how the user designates it. The unit lists them in the order to do them, and its **Result** covers all of them. For an exercise over several units, say which functions belong to which.
- **Questions added later** (see "Extra practice" in `plan/workflow.md`) take the next free number and are marked "(extra)", so a unit's numbers may not follow each other.
- **Never give an answer away,** neither in "Common mistakes" nor in the exploration's text. If the idea in one paragraph answers a question directly, change the question so that it asks for more.
- **Definitions** are rough but not false. If a simplification hides something, say what, and name the chapter that corrects it.
- **Explorations** need no code and come with a prediction. Include at least one case where a natural guess is likely to be wrong.
- **Sections with nothing to say:** keep the title and write "None."
