# Sources to cover completely

Series and courses I like enough to want **all** of them in the plan. Every item is listed here with its chapter, so none can be skipped by accident. The videos that are watched in several parts are listed at the end, with their time ranges.

**Rules**
- Every item has a chapter, or the word "skipped" with a reason. An empty cell is an error.
- An item listed here also appears in the "Sources" of its chapter in `roadmap.md`: this file checks completeness, the roadmap says what to study.
- Every video of the plan is watched **entirely**. If it is split, its time ranges follow each other from 0:00 to the end, without a gap.
- *Extra* means not needed for the chapter's "Done when", but still watched before the chapter closes. This includes Chapter 17, even for an extension I do not choose.
- These rules are for videos and for the series below. Books, articles and posts may be read in part; the primers say which part.
- Status: `planned`, `done` or `skipped`.
- When a chapter starts, Claude puts its items into the primers and checks whether the series has new ones. When it closes, each of its items must be `done`, moved or skipped.

**Adding a source:** give Claude the link ("Add this course to `sources.md`"). Claude lists all its items from the official page, proposes a chapter for each, and I decide.

---

## 3Blue1Brown (Grant Sanderson)

List checked on 2026-12-29 against the site's [Neural Networks topic](https://www.3blue1brown.com/?topic=neural-networks) and its list of all lessons.

### Neural Networks topic (all 11 lessons)

| # | Lesson | Where | Status |
|---|---|---|---|
| 1 | [*But what is a Neural Network?*](https://www.3blue1brown.com/lessons/neural-networks) | 0.2 | planned |
| 2 | [*Gradient descent, how neural networks learn*](https://www.3blue1brown.com/lessons/gradient-descent) | 0.2 | planned |
| 3 | [*Analyzing our neural network*](https://www.3blue1brown.com/lessons/neural-network-analysis) (text only) | Ch. 2, extra | planned |
| 4 | [*Backpropagation, intuitively*](https://www.3blue1brown.com/lessons/backpropagation) | Ch. 2 | planned |
| 5 | [*Backpropagation calculus*](https://www.3blue1brown.com/lessons/backpropagation-calculus) | Ch. 2 | planned |
| 6 | [*Large Language Models explained briefly*](https://www.3blue1brown.com/lessons/mini-llm) | 0.1 (unit 0.1a) | planned |
| 7 | [*Transformers, the tech behind LLMs*](https://www.3blue1brown.com/lessons/gpt) | Ch. 5 | planned |
| 8 | [*Attention in transformers, step-by-step*](https://www.3blue1brown.com/lessons/attention) | Ch. 5 | planned |
| 9 | [*How might LLMs store facts*](https://www.3blue1brown.com/lessons/mlp) | Ch. 5 | planned |
| 10 | [*Cross-entropy: Compression ratios as loss functions*](https://www.3blue1brown.com/lessons/cross-entropy) (Compression & Intelligence, part 2) | Ch. 1 | planned |
| 11 | [*But how do AI images and videos actually work?*](https://www.3blue1brown.com/lessons/diffusion-models) (guest video by Welch Labs) | Ch. 17, extra: about images, not language | planned |

### Related lessons, filed under other topics on the site

| Lesson | Where | Status |
|---|---|---|
| [*How to invent entropy*](https://www.3blue1brown.com/lessons/entropy) (Compression & Intelligence, part 1) | Ch. 1, before part 2 | planned |
| [*This algorithm changed how I think about compression*](https://www.3blue1brown.com/lessons/arithmetic-codes) (Compression & Intelligence, part 3) | Ch. 3, extra: it uses a language model's predictions to compress text | planned |
| [*Visualizing transformers and attention*](https://www.3blue1brown.com/lessons/transformers-talk) (talk, 2024) | Ch. 5, extra: a talk on the same subject as lessons 7 and 8 | planned |

**Not covered:** his series on general mathematics (linear algebra, calculus, probability, ...), which are not about language models.

---

## Andrej Karpathy, *Neural Networks: Zero to Hero*

List checked on 2026-12-29 against the [course page](https://karpathy.ai/zero-to-hero.html), which has 8 lectures and says "ongoing": new ones may appear.

| # | Lecture | Length | Where | Status |
|---|---|---|---|---|
| 1 | [*The spelled-out intro to neural networks and backpropagation: building micrograd*](https://youtu.be/VMj-3S1tku0) | 2 h 25 | Ch. 3 | planned |
| 2 | [*The spelled-out intro to language modeling: building makemore*](https://youtu.be/PaCmpygFfXo) | 1 h 57 | Ch. 3 | planned |
| 3 | [*Building makemore Part 2: MLP*](https://youtu.be/TCH_1BHY58I) | 1 h 15 | Ch. 3 | planned |
| 4 | [*Building makemore Part 3: Activations & Gradients, BatchNorm*](https://youtu.be/P6sfmUTpUmc) | 1 h 55 | Ch. 3 | planned |
| 5 | [*Building makemore Part 4: Becoming a Backprop Ninja*](https://youtu.be/q8SA3rM6ckI) | 1 h 55 | Ch. 3 | planned |
| 6 | [*Building makemore Part 5: Building a WaveNet*](https://youtu.be/t3YJ5hKiMQ0) | 56 min | Ch. 3, extra: a deeper, tree-like version of the MLP; it relies on PyTorch, which I only use from Ch. 6, so watch it for the ideas | planned |
| 7 | [*Let's build GPT: from scratch, in code, spelled out*](https://www.youtube.com/watch?v=kCc8FmEb1nY) | 1 h 56 | Ch. 5 | planned |
| 8 | [*Let's build the GPT Tokenizer*](https://www.youtube.com/watch?v=zduSFxRajkE) | 2 h 13 | Ch. 4 | planned |

**Outside the course:** three other videos of his are used in the plan. They are in the next section.

---

## Stanford CS336, *Language Modeling from Scratch* (spring 2026)

List checked on 2026-12-29 against the [course schedule](https://cs336.stanford.edu/) (19 lectures) and its [YouTube playlist](https://www.youtube.com/playlist?list=PLoROMvodv4rMqXOcazWaTUHhq-yembLCV) (18 recordings). It is a demanding course that assumes PyTorch and machine learning. Each lecture is watched whole.

| # | Lecture | Length | Where | Status |
|---|---|---|---|---|
| 1 | [*Overview, tokenization*](https://www.youtube.com/watch?v=JuoVZkPBiKk) | 1:19:22 | Ch. 4, extra | planned |
| 2 | [*PyTorch (einops), resource accounting*](https://www.youtube.com/watch?v=kuYAsz7zspQ) | 1:17:25 | Ch. 6 | planned |
| 3 | [*Architectures, hyperparameters*](https://www.youtube.com/watch?v=lVynu4bo1rY) | 1:29:14 | Ch. 10, extra | planned |
| 4 | [*Attention alternatives and mixture of experts*](https://www.youtube.com/watch?v=cKSwj_qZ8Jg) | 1:26:21 | Ch. 16, extra | planned |
| 5 | [*GPUs, TPUs*](https://www.youtube.com/watch?v=izZba4UA7iY) | 1:18:39 | Ch. 6 | planned |
| 6 | [*Kernels, Triton, XLA*](https://www.youtube.com/watch?v=xnDHaNUvHBg) | 1:26:41 | Ch. 17, extra | planned |
| 7 | [*Parallelism (first lecture)*](https://www.youtube.com/watch?v=SzpOcwdIL0Y) | 1:21:03 | Ch. 17, extra | planned |
| 8 | [*Parallelism (second lecture)*](https://www.youtube.com/watch?v=6-cXp-aOmdg) | 1:20:11 | Ch. 17, extra | planned |
| 9 | [*Scaling laws (first lecture)*](https://www.youtube.com/watch?v=Q15rhEWZPQ4) | 1:17:57 | Ch. 10 | planned |
| 10 | [*Inference*](https://www.youtube.com/watch?v=EfM546A79aM) | 1:25:30 | Ch. 16 | planned |
| 11 | [*Scaling laws (second lecture)*](https://www.youtube.com/watch?v=vTfEyOyzV9E) | 1:17:04 | Ch. 10 | planned |
| 12 | [*Evaluation*](https://www.youtube.com/watch?v=JpAxdTWQJxM) | 1:18:34 | Ch. 8, extra | planned |
| 13 | [*Data: sources, datasets*](https://www.youtube.com/watch?v=-qm0ln33G24) | 1:22:02 | Ch. 11 | planned |
| 14 | [*Data: filtering, deduplication, mixing, synthetic data*](https://www.youtube.com/watch?v=5sxHosTLPF8) | 1:24:46 | Ch. 11 | planned |
| 15 | [*Mid- and post-training: SFT, RLHF*](https://www.youtube.com/watch?v=2oH6PWPrYFo) | 1:19:55 | Ch. 14, extra | planned |
| 16 | [*Post-training: RLVR*](https://www.youtube.com/watch?v=dIFAi87Ws4E) | 1:15:51 | Ch. 15, extra | planned |
| 17 | [*Alignment, multimodality*](https://www.youtube.com/watch?v=26FtD08ZpOU) | 1:17:40 | Ch. 17, extra | planned |
| 18 | Guest lecture by Daniel Selsam | – | – | skipped: no recording found |
| 19 | [*Guest lecture by Dan Fu: serving models (inference)*](https://www.youtube.com/watch?v=9EEm4iMAF5s) | 1:11:41 | Ch. 16, extra | planned |

---

## Videos watched in parts, and other single videos

Lengths and chapter marks checked on YouTube on 2026-12-29. For the Dubois lecture, the marks shown on YouTube are wrong in places (evaluation is announced at 16:00 but starts at 19:06), so the ranges come from its transcript.

### Karpathy, [*Intro to Large Language Models*](https://www.youtube.com/watch?v=zjkBMFhNj_g) (59:48)

| Range | Subject | Where | Status |
|---|---|---|---|
| 0:00–4:17 | A model is two files; inference | 0.1 (unit 0.1a) | planned |
| 4:17–14:14 | Training; what the network "dreams"; how it works | 0.3 | planned |
| 14:14–21:05 | Fine-tuning into an assistant; summary | 0.4 | planned |
| 21:05–25:43 | Comparisons, RLHF, synthetic data, leaderboard | 0.6 | planned |
| 25:43–27:43 | Scaling laws | 0.3 | planned |
| 27:43–59:48 | Tool use, future directions, security | Ch. 12, extra | planned |

### Karpathy, [*Deep Dive into LLMs like ChatGPT*](https://www.youtube.com/watch?v=7xTGNNLPyMI) (3:31:23)

| Range | Subject | Where | Status |
|---|---|---|---|
| 0:00–7:47 | Introduction; pretraining data | 0.3 | planned |
| 7:47–14:27 | Tokenization | 0.1 (unit 0.1b) | planned |
| 14:27–20:11 | Input and output of the network | 0.1 (unit 0.1c) | planned |
| 20:11–26:01 | Inside the network | 0.2 | planned |
| 26:01–31:09 | Inference | 0.1 (unit 0.1c) | planned |
| 31:09–42:52 | GPT-2: training and inference | 0.2 | planned |
| 42:52–59:23 | Llama 3.1, a base model | 0.3 | planned |
| 59:23–2:07:28 | Conversations, hallucinations, other weaknesses | 0.4 | planned |
| 2:07:28–3:09:39 | Reinforcement learning, reasoning, RLHF | 0.5 | planned |
| 3:09:39–3:31:23 | What comes next; summary | 0.7 | planned |

### Yann Dubois, [*Building Large Language Models*](https://www.youtube.com/watch?v=9vM4p9NN0Ts) (Stanford CS229, 1:44:31)

| Range | Subject | Where | Status |
|---|---|---|---|
| 0:00–10:38 | What a language model is; training loss | Ch. 3 | planned |
| 10:38–19:06 | Tokenizers | Ch. 4 | planned |
| 19:06–28:33 | Evaluation | 0.6 | planned |
| 28:33–40:36 | Data | Ch. 11 | planned |
| 40:36–59:31 | Scaling laws; cost of training a large model | Ch. 10 | planned |
| 59:31–1:09:54 | Post-training: SFT | Ch. 12 | planned |
| 1:09:54–1:36:56 | RLHF, DPO, evaluation after post-training | Ch. 14 | planned |
| 1:36:56–1:44:31 | Making computation on GPUs faster; topics not covered | Ch. 6 | planned |

### Karpathy, [*Let's reproduce GPT-2 (124M)*](https://www.youtube.com/watch?v=l8pRSuU81PU) (4:01:26)

| Range | Subject | Where | Status |
|---|---|---|---|
| 0:00–4:01:26 | Whole video | Ch. 9 | planned |
