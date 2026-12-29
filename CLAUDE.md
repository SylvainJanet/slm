# SLM: a small language model from scratch

I am building a small language model to understand how LLMs are made. This is a
learning project: my understanding matters more than finishing quickly.

## Where things are

- `plan/roadmap.md`: the full plan. It is long: read section 2 and the current
  chapter, not the whole file.
- `plan/workflow.md`: how we work through a chapter, in detail, with example
  prompts. Read it when starting a chapter.
- `plan/progress.md`: current chapter, what is done, hours spent. Read it at the
  start of every session.
- `plan/primers/chNN.md`: one primer per chapter, written by you.
- `notes/`: my textbook, written by me.
- `exercises/chNN-name/`: small, self-contained exercises.
- `project/`: the actual model. Starts in Chapter 4.

## Who does what

- You write: primers, exercise READMEs (goal, concept, link to notes), tests,
  repository setup and tooling.
- I write: the notes, the solutions to exercises, and the core of the project
  (tokenizer, model, gradients, optimizers, training loop).
- Do not write my part unless I explicitly ask for it. Leave a function
  signature and docstring for me to fill in.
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

## Chapter workflow

1. Primer: prerequisites, new terms with definitions, ordered reading list (what
   to read, what to skip), common mistakes, questions I should be able to answer.
   Include any decision the roadmap defers to this chapter.
2. I study and write my notes.
3. Exercises, one at a time.
4. Project milestone, if the chapter has one.
5. Check every "Done when" criterion, with evidence (test output, plots, or my
   own explanation). Do not start the next chapter until they are all met.

Work on the current chapter only. If the roadmap seems wrong or outdated, say so
and propose a change; do not edit it silently.

## Code rules

- Chapters 1 to 5: Python and NumPy only, no PyTorch. From Chapter 6, PyTorch
  basic operations only: no ready-made layers, optimizers or training loops.
- `exercises/` and `project/` never import from each other.
- Every hand-written gradient has a test against centered finite differences in
  double precision.
- Python environment managed with `uv`. Run tests with `uv run pytest`.
- Platform: Windows, RTX 3080 12 GB.
- Do not start a training run longer than a few minutes without asking me.
- Never commit datasets, checkpoints or token files.

## End of a session

Update `plan/progress.md`: what was done, what comes next, and the hours I report.