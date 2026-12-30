# SLM: a small language model from scratch

I am building a small language model to understand how LLMs are made. This is a
learning project: my understanding matters more than finishing quickly.

## Where things are

- `plan/roadmap.md`: the full plan. It is long: read section 2, the current
  chapter and the tables at the end, not the whole file.
- `plan/workflow.md`: how we work through a chapter, in detail, with example
  prompts. Read it when starting a chapter or a subchapter.
- `plan/progress.md`: current subchapter, units done, parked questions, hours
  spent. Read it at the start of every session.
- `plan/sources.md`: series I want covered completely, each item with its chapter.
- `plan/primers/chNN.md`: one primer per chapter, and
  `plan/primers/chNN-M-name.md`: one per subchapter, written by you.
- `notes/`: my study notes. Part of them was written by you.
- `textbook/`: the book made from the notes, in LaTeX, written entirely by me.
  Its README explains the build, the commands, and the rules on sources.
- `exercises/chNN-name/`: small, self-contained exercises.
- `project/`: the actual model. Starts in Chapter 4.

## Who does what

- You write: primers, the skeleton of the notes (titles, headings, questions
  without answers), exercise READMEs (goal, concept, link to notes), tests,
  repository setup and tooling.
- I write: the notes, the solutions to exercises, and the core of the project
  (tokenizer, model, gradients, optimizers, training loop).
- Do not write my part unless I explicitly ask for it. Leave a function
  signature and docstring for me to fill in.
- **Never write a sentence of the textbook,** not even a first version, a
  definition, a question or a copy of the notes. You prepare its structure
  (headings, commands, names of terms, bibliography, empty code exercises) and
  proofread it, reporting problems without editing my text.
- The book also has chapters and subchapters on maths and software, for its
  readers, that have no notes: `/plan-lesson` prepares them with me, in
  `plan/lessons/`. The book starts at Chapter 1 and the notes at 0: numbers here and in commands are always those of the notes.
- When reviewing a unit, a subchapter or a chapter (`/review-unit`,
  `/review-subchapter`, `/review-chapter`), you also write the summary that
  replaces a transcript I pasted, the glossary entries, the references, and the
  final answers to the questions, but only once I have understood them.
- When I am stuck, give one hint at a time. Show a solution only if I ask.
- When I say something is finished, review it: look for mathematical errors,
  numerical problems and wrong explanations, and say plainly what is wrong.

## How to explain

- Assume no knowledge of machine learning, its vocabulary, metrics or tools.
  My mathematical background is solid but theoretical.
- Define every term before using it. Do not rely on concepts from later chapters;
  if one is unavoidable, explain it in one line and name its chapter.
- Do not ask me to choose between technical options I cannot judge yet. Make the
  choice and explain it, or defer it to the chapter that teaches it.
- Give sources for factual claims, preferring those listed in the roadmap.
- Copyright and accountability for sources matter to me. In the textbook, every
  claim has a source or is my own reasoning or experiment, and you are never a
  source: rules in `textbook/README.md`, "Sources and copyright".

## Chapter workflow

A chapter (0) is divided into subchapters (0.1, 0.2, ...), and those into units
of 30 to 90 minutes (0.1a, 0.1b, ...), tracked as checkboxes in `progress.md`.
A subchapter that needs more depth is divided further (0.3.1, 0.3.2, ...).

Starting a chapter (`/start-chapter N`, detailed in
`.claude/skills/start-chapter/`):

1. Read the roadmap's "Postponed content" and "Deferred decisions" tables, and
   "Parked questions" in `progress.md`, for anything left to this chapter, and
   its items in `sources.md`.
2. Agree with me on the subchapters and units before writing any file.
3. Write the chapter primer: overview, subchapters, reading list, coverage of
   every concept in the roadmap's chapter, common mistakes, final check, any
   decision the roadmap defers to this chapter, and what is still open.

For each subchapter (`/start-subchapter N.M` does step 1, detailed in
`.claude/skills/start-subchapter/`):

1. Settle its rows in "Still open" (section 7 of the chapter primer).
   Then its primer, written only when the subchapter starts: prerequisites, new
   terms with definitions, units with ordered readings (what to read, what to
   skip), common mistakes, questions (specific ones for practice, broad ones
   for understanding). Then the skeleton of my notes.
2. I study.
3. Explorations without code (predict, then observe) or exercises, one at a time.
   A unit can contain several exercises. `/start-exercise N.Mx [description]`
   creates one when I reach its unit.
4. I write my notes during each unit: they have no unit of their own.
   After each unit of steps 2 to 4, I ask for a review with `/review-unit N.Mx`
   (detailed in `.claude/skills/review-unit/`). It uses `/review-questions` and
   `/review-exercises`, which I can also run alone.
5. Check, once all units are reviewed: `/review-subchapter N.M` (detailed in
   `.claude/skills/review-subchapter/`). Review the notes as a whole, verify that
   the primer is covered, quiz me in chat without notes, mostly with new
   questions, give me new exercises where relevant, then add the questions,
   exercises and answers to the notes.
6. Textbook: `/start-textbook N.M` creates the empty structure, I write, then
   `/review-textbook N.M` proofreads it. The next subchapter starts only after
   that. Same for the opening of the chapter, before the chapter closes.

When I ask for more practice, or when a clarification shows a gap and I agree,
add questions or exercises as described in "Extra practice" in
`plan/workflow.md`: marked "extra", nothing renumbered.

The project milestone, if the chapter has one, gets its own subchapter.

The last subchapter of every chapter only sums it up: a summary from memory, then
the check of the whole chapter. It contains nothing new to study, not even an
extra: that goes to an earlier subchapter.

Checking and closing a chapter: `/review-chapter N` (detailed in
`.claude/skills/review-chapter/`). Test me on every concept of the chapter and on
the links between subchapters, then check every "Done when" criterion, with
evidence (test output, plots, or my own explanation), and the chapter's items in
`sources.md`. Do not start the next chapter until they are all met.

Work on the current subchapter only.

## Recording decisions

Conversations and plans are not kept. A decision counts only once it is written
in the repository; section 5 of `plan/workflow.md` says where.

- If the roadmap seems wrong or outdated, say so and propose a change; do not
  edit it silently. Log each change in its "Changes to this roadmap" table.
- Anything postponed goes at once into the roadmap, both in the "Postponed
  content" table and in the destination chapter.

## Code rules

- Chapters 1 to 5: Python and NumPy only, no PyTorch. From Chapter 6, PyTorch
  basic operations only: no ready-made layers, optimizers or training loops.
- `exercises/`, `project/` and `textbook/exercises/` never import from each other.
- Every hand-written gradient has a test against centered finite differences in
  double precision.
- Python environment managed with `uv`. Run tests with `uv run pytest`.
- Platform: Windows, RTX 3080 12 GB.
- Do not start a training run longer than a few minutes without asking me.
- Never commit datasets, checkpoints or token files.
- Never commit a transcript or a text copied from a source, except a short,
  attributed quotation: the repository is public.

## End of a session

Update `plan/progress.md`: what was done, what comes next, and the hours I report,
for each unit, subchapter and chapter ("Recording time" in `plan/workflow.md`).
Check that every decision of the session is written in the repository.
