# Progress

**Current:** Chapter 0 (Orientation), textbook section of 0.1 (What is an LLM?). Its structure is ready.

**Next step:** write `textbook/chapters/00-orientation/01-what-is-an-llm.tex`, its answers and its definitions in `textbook/backmatter/glossary.tex`, then `/review-textbook 0.1`. The first PDF also needs the dedication and the introduction. After that, `/start-subchapter 0.2`.

## Units of the current chapter

Details of each unit are in its subchapter's primer. When the chapter closes, this list is removed and only its row in the table below remains.

### 0.1 What is an LLM? (≈3 h; spent: 4 h 35)

- [x] 0.1a overview videos (1h25)
- [x] 0.1b tokens (0h30)
- [x] 0.1c probabilities and generation (0h25)
- [x] 0.1d explore (1h)
- [x] check: `/review-subchapter 0.1` (1h15)
- [ ] textbook: `/start-textbook 0.1`, write, `/review-textbook 0.1`

### 0.2 Neural networks and training (≈3 h; spent: –)

- [ ] 0.2a what a network is
- [ ] 0.2b how it learns
- [ ] 0.2c a real training run, and GPUs
- [ ] 0.2d explore
- [ ] check: `/review-subchapter 0.2`
- [ ] textbook: `/start-textbook 0.2`, write, `/review-textbook 0.2`

### 0.3 Pretraining: from the web to a base model (≈3 h; spent: –)

- [ ] 0.3a data
- [ ] 0.3b base models
- [ ] 0.3c scaling laws
- [ ] 0.3d explore
- [ ] check: `/review-subchapter 0.3`
- [ ] textbook: `/start-textbook 0.3`, write, `/review-textbook 0.3`

### 0.4 From base model to assistant (≈3.5 h; spent: –)

- [ ] 0.4a conversations and hallucinations
- [ ] 0.4b other weaknesses
- [ ] 0.4c mid-training and SFT
- [ ] 0.4d explore
- [ ] check: `/review-subchapter 0.4`
- [ ] textbook: `/start-textbook 0.4`, write, `/review-textbook 0.4`

### 0.5 Learning from rewards (≈3.5 h; spent: –)

- [ ] 0.5a RL and reasoning
- [ ] 0.5b RLHF and DPO
- [ ] 0.5c explore
- [ ] check: `/review-subchapter 0.5`
- [ ] textbook: `/start-textbook 0.5`, write, `/review-textbook 0.5`

### 0.6 Measuring and running a model (≈2.5 h; spent: –)

- [ ] 0.6a evaluation
- [ ] 0.6b inference efficiency
- [ ] 0.6c end of the *Deep Dive* video
- [ ] 0.6d explore
- [ ] check: `/review-subchapter 0.6`
- [ ] textbook: `/start-textbook 0.6`, write, `/review-textbook 0.6`

### 0.7 The map, and the final check (≈2.5 h; spent: –)

- [ ] 0.7a draw the map from memory
- [ ] 0.7b write "Map of the pipeline"
- [ ] check of the chapter: `/review-chapter 0`
- [ ] textbook: 0.7 if it is useful to a reader, and the opening of Chapter 0 (`/start-textbook 0`), before the chapter closes

## Parked questions

Questions that belong to a later chapter. They are read when that chapter's primer is written, then removed once answered.

| Question | Raised in | Answer in |
|---|---|---|
| Vocabulary size against sequence length: how much shorter do sequences get as the vocabulary grows, and how is the size chosen? | 0.1b | Ch. 4 (measure it on my tokenizer), Ch. 10 (choosing a size for a compute budget) |
| How do computation and memory depend on the vocabulary size and on the sequence length? | 0.1b | Ch. 5 (operations and parameters), Ch. 6 (cost of training), Ch. 16 (cost of generating) |
| How is the length of the training windows chosen, and how does it affect training time and quality? | 0.1c | Ch. 5 and 6 (cost in computation and memory), Ch. 10 (effect on quality at equal cost), Ch. 16 (extending it after training) |

## Textbook

Hours of writing, counted apart from the study hours below.

| Part, with its number in the notes | Topic | Number in the book | Status | Hours of writing |
|---|---|---|---|---|
| Dedication, copyright page and introduction | – | – | to write | 0 |
| 0.1 What is an LLM? | LLMs | 1.1 | to write | 0 |

## Chapters

Hours are the ones I report. Estimates are the roadmap's, at about 10 h/week.

| Chapter | Status | Estimate | Hours spent |
|---|---|---|---|
| 0. Orientation | in progress | ≈2 weeks | 4 h 40 |
| 1. The mathematical and numerical toolbox | not started | ≈3–4 weeks | 0 |
| 2. Machine learning and neural networks | not started | ≈4 weeks | 0 |
| 3. Automatic differentiation and first language models | not started | ≈4 weeks | 0 |
| 4. Tokenization | not started | ≈2–3 weeks | 0 |
| 5. The Transformer, in NumPy | not started | ≈5 weeks | 0 |
| 6. Hardware, GPUs and PyTorch | not started | ≈3 weeks | 0 |
| 7. First pretraining: TinyStories | not started | ≈2 weeks | 0 |
| 8. Evaluation | not started | ≈2–3 weeks | 0 |
| 9. Reproducing GPT-2 (124M) | not started | ≈3 weeks | 0 |
| 10. Modern architecture, optimizers and scaling laws | not started | ≈7 weeks | 0 |
| 11. Data engineering | not started | ≈3–4 weeks | 0 |
| 12. Instruction tuning and chat | not started | ≈3 weeks | 0 |
| 13. Reinforcement learning foundations | not started | ≈3 weeks | 0 |
| 14. Preference optimization: reward models, RLHF, DPO | not started | ≈3 weeks | 0 |
| 15. RL for reasoning: RLVR and GRPO | not started | ≈4 weeks | 0 |
| 16. Inference and efficiency | not started | ≈7 weeks | 0 |
| 17. Optional extensions | not started | – | 0 |

## Session log

Newest first.

| Date | Done | Hours |
|---|---|---|
| 2026-12-30 | Textbook: usable on paper. Notes at the bottom of the page for the sources, numbered bibliography, full addresses of the code exercises, dotted underline for the terms of the glossary, chapter and subchapter at the top of the pages. Margins kept as they are, to look at again later | not reported |
| 2026-12-30 | Textbook: each chapter and subchapter has a topic (LLMs, maths, software), numbered together in the order of the book, from Chapter 1. Skill `/plan-lesson` written, for the subjects I know and have no notes on. Parts on maths and software are added for the reader, or short panels when a few lines are enough. Workflow, `CLAUDE.md`, roadmap and skills updated accordingly | not reported |
| 2026-12-30 | Textbook: seven voices replace the first three (direct, quotation, summary, side remark, from the future, for the software engineer, for the mathematician), which can all be placed inside each other; examples of every command in `textbook/design.pdf`, built from `commands.tex`. Title and subtitle chosen. Copyright notice written by Claude at my request. VS Code settings for LaTeX | not reported |
| 2026-12-30 | Time recorded for each unit and check of 0.1, not only for the subchapter: rules in `plan/workflow.md`, "Recording time"; skills and templates updated. The textbook shows the study times next to its titles and in the contents (`\studytime`) | not reported |
| 2026-12-30 | Textbook created, without content: LaTeX setup (TeX Live 2026, built and tested), structure of 0.1, bibliography, licences (CC BY-SA 4.0 for the book, GPL v3 for the code). Design of the three voices chosen among three: a bar for a source, a panel for an addition, which can also stand inside a source. Skills `/start-textbook` and `/review-textbook` written; workflow, `CLAUDE.md`, roadmap and skills updated accordingly. In the book, *Alice's Adventures in Wonderland* and its French translation (public domain) replace the *Harry Potter* passage: tokens to predict and count again | not reported |
| 2026-12-30 | Check of 0.1: passed, with 11 questions and 2 exercises (one on paper, one exploration). To ask again in the chapter's final check: probabilities are conditional on the context, and do not measure truth or how common an idea is (most difficult point); characters, bytes and tokens (a token can be less than a character; explained by Claude, then a variant solved alone); which tokens the model receives at each call. Claude wrote the 12 questions (C1 to C12, one of them a follow-up), the 2 exercises and their answers in the notes, a note on the "two files", 1 glossary entry (1 other made more precise) and 1 reference, and made the symbols of 0.1.3.2 consistent | 1 h 15 |
| 2026-12-30 | Skill `/review-chapter` written: completeness, test on every concept and on the links between subchapters, exercises, "Done when" with evidence, closing. The last subchapter of a chapter now only sums up: the end of the *Deep Dive* video moves from 0.7 to 0.6 (new unit 0.6c), and 0.7d and 0.7e become `/review-chapter 0`. Workflow, `CLAUDE.md`, skills and templates updated accordingly | not reported |
| 2026-12-30 | Skill `/review-subchapter` written: notes as a whole, coverage of the primer, quiz with mostly new questions, new exercises where relevant, then questions, exercises and answers added to the notes. The check of a subchapter is no longer a unit and has no letter. Workflow, `CLAUDE.md`, skills and templates updated accordingly | not reported |
| 2026-12-30 | Units "write the notes" removed from 0.1 to 0.6: the notes are written during each unit and reviewed with it. The check takes the freed letter (0.1f becomes 0.1e). Workflow, `CLAUDE.md`, skills and templates updated accordingly | not reported |
| 2026-12-30 | Unit 0.1d: explorations, reviewed. How text is cut: predictions and observations. What comes next: explored freely, at my choice without the five written items, then discussed (what the probabilities measure). Claude wrote the explanations after the discussion, made 1 glossary entry more precise and added 3 references. `CLAUDE.md` now allows a short, attributed quotation | 1 h |
| 2026-12-30 | Unit 0.1c: probabilities and generation, answers to questions 6 to 9, reviewed. Claude wrote the summaries of the two video ranges, the final answers, a section on what comes later, 2 glossary entries (2 others made more precise) and 5 references. Compaction and four sources on the length of the training windows added to the roadmap | 25 min |
| 2026-12-30 | Skills `/review-unit`, `/review-questions` and `/review-exercises` written; workflow and `CLAUDE.md` updated accordingly | not reported |
| 2026-12-30 | Skill `/start-exercise` written. Rules added: specific and broad questions, extra practice, a closing subchapter for every chapter | not reported |
| 2026-12-30 | Skill `/start-subchapter` written; workflow and `CLAUDE.md` updated accordingly | not reported |
| 2026-12-30 | Skill `/start-chapter` written and its safeguards tested; workflow, `CLAUDE.md` and the Chapter 0 primer ("Still open") updated accordingly | not reported |
| 2026-12-30 | Unit 0.1b: tokens, answers to questions 4 and 5, reviewed. At my request, Claude wrote the summary of the video, the final answers, 4 glossary entries and 1 reference | 20 min |
| 2026-12-29 | Unit 0.1a: overview videos, answers to questions 1 to 3, reviewed. At my request, Claude rewrote these answers and the 0.1a notes, and wrote the 10 glossary entries of 0.1 and the first 4 bibliography entries | 1 h 40 (0.1: 1 h, 25 min of review, 10 min on the skeleton of the notes; chapter overview: 5 min) |
| 2026-12-29 | Chapter 0 divided into subchapters; roadmap, workflow and `CLAUDE.md` updated accordingly; primers for Chapter 0 and 0.1 written | not reported |
| 2026-12-29 | Repository setup: folders, Python environment, test configuration | not reported |
