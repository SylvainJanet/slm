---
name: plan-lesson
description: Plan a lesson of the textbook of the SLM project on a subject the user already knows and has no notes on, in maths or software development - what the reader must learn, in which order, with which examples, exercises and sources - in collaboration with the user, refreshing their knowledge and finding sources where needed, then write the plan in plan/lessons/, never a sentence of the book. Use only when the user asks to plan or prepare such a lesson, e.g. "/plan-lesson maths notations" or "/plan-lesson software python-project". Not for a subject the user is learning (start-chapter, start-subchapter), nor for creating the files of the book (start-textbook).
argument-hint: "[maths or software, and a subject, e.g. maths notations]"
arguments: topic subject
---

# Plan a lesson: $topic, $subject

The user knows this subject, sometimes from long ago; the reader does not. This is work done together: the user brings their experience and decides, you bring ideas, reminders, sources and the eye of a beginner. Find what the reader lacks, where to start, what the user needs to refresh, and what has become too obvious to them to be mentioned. The plan replaces the notes: `/start-textbook $topic $subject` then builds the structure from it.

**Every sentence of the book is the user's.** The plan lists concepts, questions, examples to find and difficulties. It contains no explanation, definition or sentence that could be copied into the book. What the user says in the chat can be noted in it, in their words, marked as theirs.

## Step 1. Check that it can start

Stop and tell the user, without changing anything, if:

- **The topic is not `maths` or `software`,** or the subject is missing. A new topic (teaching Python as a course, for example) is possible: it needs a `\definetopic` in `textbook/textbook.sty`, with the user's agreement.
- **The subject is mostly new to the user,** and not only to be refreshed. It belongs to the roadmap: propose where, as in "Recording decisions" of `CLAUDE.md`.
- **It exists:** a plan in `plan/lessons/`, or a part of the book. Offer to continue or extend it.

## Step 2. Gather

- **Who needs it:** every passage of the book, written or planned, and every subchapter studied so far, that uses the subject. Give the place and what exactly is needed.
- **What the roadmap already teaches,** Chapter 1 above all (probability, entropy, gradients, numerics, NumPy). The lesson prepares for it and does not repeat it.
- The other plans and lessons, `textbook/README.md` ("Chapters and subchapters on maths and software"), and `notes/glossary.md`.
- **Sources:** search for them online, do not wait for the user to have some. Two to five, opened and read, each with its use: to refresh the user, to check facts, or to send the reader further. Prefer free, recognised and recent ones (textbooks, official documentation, university courses), in English, with the exact chapter or section. Say what each one does better than the others, and what you could not open.

## Step 3. Agree on the frame

Propose, with your reasons, then wait:

1. **The problem that opens the lesson:** what the reader has just met and could not understand.
2. **The reader:** what they know before, and what they can do after, as one to five things that can be tested ("read aloud the definition of the model").
3. **The form and the place:** panel, subchapter or chapter, and after which part. If a panel is enough, say so: no plan is needed.
4. **The limits:** what is left out, and where the reader can learn it. The user may want more than what the book needs: that is their choice, note it.

## Step 4. Find the content together

A conversation, one part of the subject at a time, not a questionnaire. For each part, bring something first: the concepts you would include, an example, a common difficulty. Then ask one or two questions, and adapt to the answers. Useful ones:

- How would they explain the central idea to a colleague, without any symbol or jargon?
- What did they find difficult when they learned it? What do beginners get wrong, in their experience?
- Which example from their own work or studies shows why it matters?

**Refresh when needed.** Start by asking, for the list of concepts, which ones are clear, to refresh or forgotten. For the last two, explain in the chat with an example, as in "How to explain" of `CLAUDE.md`, give the passage of a source to read, then ask the user to explain it back. Correct plainly what is wrong. What still needs reading goes into the plan, with its source. The explanation stays in the chat: the user writes the book from their own understanding, not from your wording.

**Share sources as you go,** at the concept they serve, not only as a final list. Any fact that the book will state needs one, even if both of you are sure of it. You are not a source.

**Look for what the user no longer notices.** Read their answers as a beginner: point out each word, symbol, tool or step used without being introduced, and ask how the reader will know it. If an answer is wrong, outdated or imprecise, say so plainly, with a source: knowing a subject well does not exclude it. For software, check current versions and practices online, and try the commands on this computer when that changes nothing outside the project, or in a temporary folder.

Say when you disagree, and why; the user decides. If they are in a hurry, propose the list of concepts directly and let them correct it. Say what is yours and not from their experience.

## Step 5. Propose the plan, then wait

- **Concepts,** in an order where nothing is used before it is introduced. For each: the question it answers, the kind of example, the usual mistake, the passages of the book that need it.
- **Sections:** themes, about five concepts each at most. A lesson with more than about eight sections becomes several subchapters or a chapter.
- **Questions and exercises,** at least one for each thing the reader must be able to do: only what they test. For software, the exercises that need code and tests.
- **New terms** for the glossary, and **facts that need a source.**

## Step 6. Write the plan

`plan/lessons/$topic-<subject>.md`, in short lists, with these sections: Problem that opens the lesson; Reader, before and after; Form, place and limits; Sections and concepts (a table: concept, question it answers, example to give, usual mistake, needed by); Questions and exercises; Terms; To refresh (concept, passage to read, done or not); Sources (what each one is for, with the exact passage); What I want to say (the user's own ideas, in their words); Still open.

Then `plan/progress.md`: a box `` lesson $topic $subject: `/start-textbook`, write, `/review-textbook` `` after the part that it follows, a row in the "Textbook" table with the status "planned", and one line in the session log. "Next step" changes only if the user wants to write it now. A planned lesson does not block the next subchapter: ask the user whether it should.

## Step 7. Verify and report

- [ ] The user can explain every concept, or it is listed in "To refresh".
- [ ] Every fact to state has a source, opened and read.
- [ ] Every concept is needed by a passage, or wanted by the user, and nothing is used before it is introduced.
- [ ] Each thing the reader must be able to do has a question or an exercise.
- [ ] Nothing repeats Chapter 1 or another lesson.
- [ ] No sentence could be copied into the book, except the user's own.
- [ ] Every link opens, and every command was tried or is marked as not tried.

Report briefly: the form and place, the number of sections, what is still open. The next step is `/start-textbook $topic $subject`. Then ask whether to commit, directly on `main`, as "Plan the lesson: $topic, $subject".
