# Template for a chapter primer

Structure of `plan/primers/chNN.md`. Keep the section numbers and titles, so that later work can find them. `plan/primers/ch00.md` is a complete example.

Text in `<angle brackets>` is to be replaced. A section with nothing to say keeps its title and says "None."

Style: plain words, short sentences, no unexplained jargon. The reader has a solid but theoretical mathematical background, and knows only the machine learning of the earlier chapters.

---

```markdown
# Chapter <N> primer: <Title>

**Goal:** <what the reader will understand or be able to do, in one or two sentences>. About <X> hours.

**Depth:** <how far to go here, and what is left to later chapters>. Questions that go further are written in "Parked questions" in `plan/progress.md`.

**Prerequisites:** <results of earlier chapters that are used, with their numbers; tools that must work>

---

## 1. The path

| | Subchapter | The question it answers | Time |
|---|---|---|---|
| <N>.1 | <Title> | <question> | <X> h |
| <N>.<last> | <Summary and final check: always present> | Can I explain all of it without notes? | <X> h |

**Order:** <dependencies between subchapters>. The units (<N>.1a, <N>.1b, ...) are listed in `plan/progress.md`. Each subchapter has its own primer, written when it starts.

---

## 2. Readings and practice, by subchapter

<Short names used for the sources. Links are in section 6.>

| | Watch or read, in this order | Explore or exercise |
|---|---|---|
| <N>.1 | <sections or time ranges; extras marked "extra"> | <what is done, in one line> |

**Project milestone:** <what is built, in which subchapter, or "None.">

**Engineering practices that start here:** <from the roadmap's section 5, or "None.">

**Skipped on purpose**
- <what, why, and where it comes back if it does>

---

## 3. Coverage

Checked by `/review-chapter <N>`.

| Concept in the roadmap | Subchapter |
|---|---|
| <every concept, none left out> | <N>.<M> |

| Inherited from earlier chapters | Subchapter |
|---|---|
| <postponed content, deferred decision, parked question or extra> | <N>.<M> |

**Decisions taken for this chapter:** <each deferred decision due now: the choice, and why, in terms already known; or "None.">

---

## 4. Common mistakes

- **<The mistake.>** <Why it is wrong, or how to avoid it.>

---

## 5. Final check

Done with `/review-chapter <N>`, after the units of <N>.<last>. It also tests every concept with new questions, and gives new exercises where relevant.

**Without notes**
1. <each "Done when" criterion of the roadmap, with the evidence expected: test output, plot, derivation or explanation>
2. <questions that prepare the next chapter>

If one fails, go back to its subchapter, then try again.

**Closing**
- The coverage tables of section 3 are complete, and section 7 has nothing left open.
- The glossary has an entry for each concept, and `references.md` an entry for each source used.
- The chapter's items in `plan/sources.md` and in "Postponed content" are done, or moved again.
- <tools the next chapter needs, and how to check that they work>
- Hours spent are compared with the estimate of about <X> hours.

---

## 6. Sources

Details for the entries in `notes/references.md`.

| Source | Author | Date | Part used | Link |
|---|---|---|---|---|
| <title and type> | <author> | <publication date> | <length, sections or ranges> | <link> |

**Added to the roadmap's list:** <each new source and the gap it fills, or "None.">

---

## 7. Still open

What was not settled or not verified when this primer was written. Whoever writes the primer of a subchapter settles its rows first, writes the result in that primer, and changes the status to "settled" with a link to it.

| Subchapter | What is open | What would settle it | Status |
|---|---|---|---|
| <N>.<M> | <missing source, unverified time range, tool not tested, exercise not specified, decision that needs this subchapter> | <the check or choice to make> | open |
```

---

## What belongs in "Still open"

- A concept whose source is missing, too hard or not checked.
- A time range or a section whose limits were not verified.
- A tool, dataset or library that was not tried.
- An exercise or exploration whose details depend on earlier results.
- A decision that needs something taught in this chapter.
- A parked question that has no source yet.

Not there: questions for a **later chapter** (they go to "Parked questions") and content moved to a **later chapter** (it goes to "Postponed content" in the roadmap).
