# SLM project — Roadmap

*Status: draft, under revision (2026-12-29).*

---

## 1. Goal and philosophy

**Goal.** Build a small language model from scratch, going through every stage of how modern large language models (LLMs) are made, at a scale that runs on my own PC. Understand each stage in depth: the mathematics, the algorithms, the practical engineering, and the reasons behind each choice. Where the methods of the leading labs (the "frontier") are secret, use the best public equivalent and understand what it approximates.

**Philosophy: start from zero and go through every step.**

- The plan assumes **no prior knowledge** of machine learning, neural networks, language models, their vocabulary, metrics or tools. My mathematical background is solid but theoretical and outside these fields, so even the mathematical tools are reintroduced in the form they take in machine learning.
- **No concept is used before it is introduced.** Each chapter only relies on earlier chapters. When this roadmap mentions a term from a later chapter, it gives a one-line plain explanation and says where the term is taught.
- Each chapter covers four kinds of content: **theoretical** (definitions, derivations, why it works), **practical** (how it is implemented), **applied** (doing it on real data and measuring it), and **specific** (how real labs do it today).
- If something turns out too basic, or too detailed for my interest, I will say so and we adjust. Until then, nothing is skipped.

**Constraints**

- **Hardware:** my PC (Windows), an NVIDIA RTX 3080 graphics card (GPU) with 12 GB of memory, and an Intel i7-12700K processor. Everything is planned to run locally. Renting cloud machines is only an optional capstone at the very end.
- **Implementation depth:** start with plain Python and NumPy (a library for computing with arrays of numbers), writing everything by hand, including the computation of gradients (the quantities that say how to adjust the model to reduce its errors; Ch. 1–2). Move to PyTorch (a library that does the same on the GPU, much faster, and computes gradients automatically) only when NumPy becomes too slow, in Chapter 6. Even in PyTorch, the model, the optimizer (the algorithm that updates the model; Ch. 2) and the training loop (the code that repeatedly shows data to the model and updates it) stay hand-written: only basic operations are taken from the library. Public models used as references, judges or starting points for fine-tuning (from Ch. 8 on) may run through Hugging Face libraries; my own models never do.
- **Scope:** the whole pipeline, from raw text to a chat model and an efficient generation engine.
- **Pace:** about 10 hours per week. The chapter estimates add up to about 14–15 months; the stated total of 14–20 months allows for slack. All durations are rough guesses, not commitments. I record the time each chapter actually takes and revise the remaining estimates from those measurements.

---

## 2. Repository and conventions

One git repository, four working folders (plus `CLAUDE.md` and `plan/`, described in `plan/workflow.md`):

```
slm/
├── notes/                    # (a) my study notes
│   ├── 00-orientation/
│   ├── 01-math-toolbox/
│   ├── ...                   # one folder per chapter: one file for the whole chapter, one per subchapter
│   ├── glossary.md           # running glossary: term, definition, chapter, source
│   ├── references.md         # single bibliography for every chapter
│   └── figures/
├── textbook/                 # (d) the book made from the notes, in LaTeX, written entirely by me; same folder names
├── exercises/                # (b) course material: small, self-contained, bare-bones
│   ├── ch01-numpy-basics/
│   ├── ch02-gradient-descent-by-hand/
│   └── ...                   # each: README (goal, concept, link to notes) + code + a test showing it works
└── project/                  # (c) the actual model, evolving over time (starts in Chapter 4)
    ├── src/slm/              # tokenizer, data, model, optimizers, training, evaluation, post-training, inference
    ├── tests/
    ├── configs/              # one configuration file per experiment
    └── experiments/          # one folder per training run: settings, results, generated samples
```

**Conventions**

- **Notes:** Markdown with LaTeX math (`$…$`, `$$…$$`), in English, each source linked directly where it is used, and listed once in `notes/references.md`, under a heading that other files can link to. Organized in chapters and subchapters, with explanations, quotations and citations. Excerpts from chats may be pasted in.
- **Textbook:** LaTeX, in English, with a glossary, a bibliography, and answers at the end. Every claim has a source or is my own. Commands and rules in `textbook/README.md`. Its code exercises (`textbook/exercises/`) are separate from `exercises/`, each with an empty and a solved version.
- **Maths and software in the textbook:** the book also explains to its readers the maths and the software development they may lack, in panels, subchapters or chapters of their own. These have no notes, and are not in this roadmap. `/plan-lesson` prepares them. The book starts at Chapter 1 and has these extra parts, so its numbers differ from those used here.
- **Licences:** CC BY-SA 4.0 for the textbook, GNU GPL v3 for the code.
- **Shared numbering:** `exercises/ch05-…` belongs to `notes/05-…`.
- **Independence rule:** `exercises/` never imports code from `project/`, and `project/` never imports code from `exercises/`. When an exercise serves as a reference (the NumPy version of the Transformer, the model architecture built by hand in Chapter 5), its outputs are saved as data files and copied into `project/tests/`, where the project's own code must reproduce them.

- **Subchapters:** each chapter is divided into subchapters (0.1, 0.2, ...), and a subchapter that needs more depth into further ones (0.3.1, 0.3.2, ...). File names follow the numbers:

  | | Chapter 0 | Subchapter 0.3 | Subchapter 0.3.1 |
  |---|---|---|---|
  | Primer, in `plan/primers/` | `ch00.md` | `ch00-3-pretraining.md` | `ch00-3-1-<name>.md` |
  | Notes, in `notes/00-orientation/` | `00-orientation.md` | `03-pretraining.md` | `03-1-<name>.md` |

**Per-chapter workflow** (summary; who writes what, example prompts and session habits are in `plan/workflow.md`). The chapter is first divided into subchapters, in a chapter primer; steps 1 to 3 are then done for each subchapter.

1. **Primer (written by Claude):** prerequisites, every new term with a definition, a reading list in order (what to read, what to skip), common mistakes to avoid, and the questions I should be able to answer at the end.
2. **Study and notes (me):** read the sources, answer the questions, write the chapter in `notes/`. Claude reviews each unit with me, and then adds the new terms to the glossary and the sources to `references.md`.
3. **Exercises:** small implementations isolating one concept.
4. **Project milestone**, when the chapter has one.
5. **Check:** the chapter's "done when" criteria before moving on.
6. **Textbook (me):** after the check of each subchapter, and before the next one, I write its section. Claude creates the empty structure and proofreads.

---

## 3. The big picture (in plain words)

*Everything in this section is taught properly in the chapters indicated.*

A **language model** is a program that, given the beginning of a text, gives a probability for each possible next piece of text (Ch. 0, 3). Texts are cut into pieces called **tokens**: words, parts of words or characters (Ch. 4). Generating text means repeatedly picking a next token according to those probabilities and appending it (Ch. 3).

The model is a **neural network**: a large mathematical function with millions or billions of adjustable numbers called **parameters** (Ch. 2). **Training** means adjusting the parameters so that the model gives high probability to the tokens that actually come next in a huge amount of real text. The quantity measuring how wrong the predictions are is the **loss**, and training lowers it step by step using **gradients**, which say in which direction to change each parameter (Ch. 1–3). The kind of neural network all modern LLMs use is the **Transformer** (Ch. 5).

The surprising fact behind LLMs is that predicting the next token well, across enough text, forces the model to capture grammar, facts and some reasoning, because those are what make text predictable. Training on raw text produces a **base model** that continues text. Later stages turn it into an assistant and improve it, each with a different kind of signal:

| Stage | What it does | Chapter |
|---|---|---|
| Data collection and cleaning | Gather and filter the text the model learns from; quality matters enormously | 11 |
| Tokenization | Cut text into tokens | 4 |
| Architecture | Design the network (the Transformer and its modern variants) | 5, 10 |
| Pretraining | The main training on large amounts of text; produces the base model | 7, 9 |
| Evaluation | Measure how good a model is; guides every decision | 8 |
| Scaling laws | Predict how quality improves with more parameters, more data and more compute (total amount of computation) | 10 |
| Mid-training | A short extra training phase on higher-quality data, before the fine-tuning stages below | 11, 12 |
| Instruction tuning (SFT: supervised fine-tuning) | Further training (fine-tuning) on example conversations, so the model answers as an assistant | 12 |
| Reinforcement learning (RL) | A family of methods that learn from rewards instead of examples | 13 |
| Preference optimization (RLHF: RL from human feedback; DPO: direct preference optimization) | Steer answers towards what humans prefer, from pairs "this answer is better than that one" | 14 |
| RL for reasoning (RLVR: RL with verifiable rewards; GRPO: one such algorithm) | Reward answers that can be checked automatically as correct (maths, code) | 15 |
| Inference (using the trained model) and efficiency | Generate text fast and cheaply: caching, compression of the model, smart decoding | 16 |

---

## 4. Chapters

Each chapter lists: why it exists, the questions it answers, the concepts it introduces (with a plain one-line meaning), sources with links, exercises, the project milestone, and when it is done. Time estimates are at about 10 h/week and deliberately generous.

---

### Chapter 0 — Orientation (≈2 weeks, no code)

**Why:** see the whole landscape once before studying any part of it, so later chapters fit into a picture.

**Questions it answers**
- What is an LLM, concretely: what goes in, what comes out?
- What are the stages of building one, and what does each change?
- What do the common words mean, at least roughly?

**Concepts introduced** (rough meanings only; each is taught properly later)
- **language model** (predicts the next piece of text); **token** (a piece of text: word, part of word or character); **parameter** or weight (an adjustable number inside the model); model sizes written in parameters, e.g. 124M = 124 million, 8B = 8 billion;
- **neural network** (the kind of function the model is); **training** (adjusting parameters on data) vs **inference** (using the trained model to generate); **loss** (a number measuring how wrong predictions are);
- **GPU** (graphics card, used because it computes in parallel very fast);
- **pretraining** (training on large amounts of raw text) and **base model** (its result, which only continues text); **fine-tuning** (further training on a smaller, specific dataset); **assistant** or chat model (a model fine-tuned to answer questions); **RLHF** (a fine-tuning method using human judgments of answers);
- **hallucination** (a fluent but false answer); **context window** (how much text the model sees at once); **prompt** (the text given to the model, which it continues or answers);
- the stage names of the table in Section 3 (data cleaning, evaluation and benchmarks, scaling laws, mid-training, SFT, RL, preference optimization, RL for reasoning, inference efficiency), each with the one-line meaning given there.

**Sources**
- Andrej Karpathy, *Intro to Large Language Models* (talk, 1 h): https://www.youtube.com/watch?v=zjkBMFhNj_g
- Andrej Karpathy, *Deep Dive into LLMs like ChatGPT* (≈3.5 h, general audience, full pipeline): https://www.youtube.com/watch?v=7xTGNNLPyMI
- 3Blue1Brown, three lessons of the *Neural networks* series (visual intuition): *Large Language Models explained briefly*: https://www.3blue1brown.com/lessons/mini-llm; *But what is a Neural Network?*: https://www.3blue1brown.com/lessons/neural-networks; *Gradient descent, how neural networks learn*: https://www.3blue1brown.com/lessons/gradient-descent. The other lessons are postponed to Chapters 2 and 5.
- Andrej Karpathy, *Introducing nanochat* (for mid-training): https://github.com/karpathy/nanochat/discussions/1
- Hugging Face, *LLM Course*, section on text generation inference (for inference efficiency): https://huggingface.co/learn/llm-course/en/chapter1/8
- Yann Dubois, *Building Large Language Models* (Stanford CS229 guest lecture, 2024), 19:06–28:33 (evaluation; the rest is spread over Chapters 3, 4, 6, 10, 11, 12 and 14, see `plan/sources.md`): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=1146s
- Tools for the explorations: Tiktokenizer (shows how a text is cut into tokens): https://tiktokenizer.vercel.app/; Transformer Explainer (runs the small GPT-2 model in the browser): https://poloclub.github.io/transformer-explainer/

**Subchapters** (details in `plan/primers/ch00.md`)
- 0.1 What is an LLM?
- 0.2 Neural networks and training
- 0.3 Pretraining: from the web to a base model
- 0.4 From base model to assistant
- 0.5 Learning from rewards
- 0.6 Measuring and running a model
- 0.7 The map, and the final check

**Exercises:** no code; short explorations described in the subchapter primers (predict first, then observe). **Project:** none.

**Notes to write:** "What is an LLM", "Map of the pipeline"; first glossary entries.

**Done when:** I can explain each stage of the table in Section 3 in my own words, without notes.

---

### Chapter 1 — The mathematical and numerical toolbox (≈3–4 weeks)

**Why:** the mathematics used in machine learning is familiar in principle but used in a specific form, with specific conventions and numerical concerns. This chapter also introduces the tools: Python for numerical computing and NumPy.

**Questions it answers**
- How are probability and statistics used to describe "predicting the next token"?
- What do entropy, cross-entropy and KL divergence measure, and why is cross-entropy the natural loss?
- How do we differentiate functions of vectors and matrices, and how do we organize the computation efficiently?
- How do computers represent real numbers, and what goes wrong numerically?
- How do I compute with arrays in NumPy?

**Concepts introduced**
- *Probability as used in ML (machine learning):* discrete distributions over a vocabulary (the set of possible tokens); conditional probability; chain rule of probability (a text's probability as a product of next-token probabilities); expectation; **sampling** (drawing a random outcome according to a distribution).
- *Statistics:* the likelihood of data under a model; **maximum likelihood estimation** (choose parameters making the observed data most probable); empirical average over a dataset as a stand-in for the true expectation.
- *Information theory:* **entropy** (average surprise of a distribution); **cross-entropy** (average surprise when using a model's distribution in place of the true one); **KL divergence** (the gap between the two); bits vs nats (the same quantities measured with base-2 or natural logarithms); **perplexity** (exponential of the cross-entropy: "effective number of choices" the model hesitates between).
- *Linear algebra in practice:* vectors as data points; matrices as linear maps and as stacks of data (batches); dot product as similarity; useful facts of high-dimensional geometry (random vectors are nearly orthogonal; norms concentrate).
- *Multivariable calculus:* gradient; Jacobian; chain rule; matrix calculus conventions (layouts); **vector-Jacobian vs Jacobian-vector products**, and why computing gradients "backwards" is efficient when the output is a single number.
- *Numerics:* floating-point numbers and formats (fp64 or "double precision", fp32, and the 16-bit formats fp16 and bf16); rounding, overflow, underflow; **softmax** (the function turning a list of scores into probabilities) and the **log-sum-exp trick** that computes it without overflow; **numerical gradient checking** (compare a computed gradient with finite differences).
- *Tools:* Python environment; NumPy arrays, shapes, **broadcasting** (automatic extension of arrays to compatible shapes), **vectorization** (operating on whole arrays instead of writing Python loops), `einsum` (a compact notation for sums of products of arrays); Jupyter notebooks (interactive documents mixing code, results and text); plotting with matplotlib.

**Sources**
- Goodfellow, Bengio & Courville, *Deep Learning* (2016), ch. 2–4 (linear algebra, probability and information theory, numerical computation): https://www.deeplearningbook.org/
- Simon Prince, *Understanding Deep Learning* (2023), appendices on mathematics and probability (free PDF): https://udlbook.github.io/udlbook/
- David MacKay, *Information Theory, Inference, and Learning Algorithms*, ch. 2 and 4 (free): http://www.inference.phy.cam.ac.uk/mackay/itila/
- Terence Parr & Jeremy Howard, *The Matrix Calculus You Need for Deep Learning*: https://arxiv.org/abs/1802.01528
- David Goldberg, *What Every Computer Scientist Should Know About Floating-Point Arithmetic*: https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html
- 3Blue1Brown, *Compression & Intelligence*, parts 1 and 2 (visual introductions to entropy and cross-entropy): *How to invent entropy*: https://www.3blue1brown.com/lessons/entropy; *Cross-entropy: Compression ratios as loss functions*: https://www.3blue1brown.com/lessons/cross-entropy
- NumPy, *Absolute beginner's guide*: https://numpy.org/doc/stable/user/absolute_beginners.html

**Exercises:** NumPy basics (shapes, broadcasting, `einsum`); entropy and cross-entropy computed on small examples; stable softmax and log-softmax; numerical gradient checker (centered differences in double precision).

**Project:** none.

**Done when:** I can show that minimizing cross-entropy on data is maximum likelihood; derive by hand the gradient of the softmax cross-entropy with respect to its inputs (it is "predicted probabilities minus the one-hot target", where the one-hot target is the vector with 1 at the correct answer and 0 elsewhere) and the gradient of a matrix product; and confirm both numerically to a relative error below $10^{-7}$.

---

### Chapter 2 — Machine learning and neural networks (≈4 weeks)

**Why:** language models are a special case of machine learning with neural networks. This chapter teaches the general framework on simple problems, where everything is visible.

**Questions it answers**
- What does "learning from data" mean formally?
- What is a neural network, and why can it represent complicated functions?
- How is a network trained, and what can go wrong (not learning, memorizing instead of generalizing, unstable training)?

**Concepts introduced**
- *Learning framework:* supervised learning; model, parameters; loss function; **empirical risk minimization** (minimizing the average loss over training data).
- *First models:* linear regression (fitting a linear function to data); logistic regression and softmax classification (predicting a category, with a probability for each).
- *Optimization:* **gradient descent**; **learning rate** (step size); **stochastic / mini-batch gradient descent** (gradient estimated on a small random batch); batch, iteration (step), epoch (one pass over the data).
- *Generalization:* training, validation and test sets; **overfitting** (memorizing training data) and underfitting; **regularization**, including weight decay (pulling parameters towards zero) and **dropout** (randomly zeroing a fraction of values during training).
- *Neural networks:* neuron, layer, weights and biases (the two kinds of parameters of a layer); **activation functions** (ReLU, tanh, GELU) that make the network non-linear; multilayer perceptron (MLP); why depth helps; universal approximation (statement and limits).
- *Backpropagation* (the chain rule applied through the network to get all gradients at once); forward pass (computing the output) and **backward pass** (computing the gradients); first by hand on small networks.
- *Making training work:* better optimizers (momentum; **Adam** and **AdamW**, which adapt the step size of each parameter); **gradient clipping** (capping the size of an update); **learning-rate schedules** (warmup: start small; decay: end small); **initialization** (Xavier/Kaiming: scaling initial parameters so signals neither explode nor vanish); **normalization layers** (rescaling values to mean 0 and variance 1, then applying a learned scale and shift; batch norm averages over the examples of a batch, layer norm over the features of one example); **residual connections** (adding a layer's input to its output to ease training of deep networks); hyperparameters (settings chosen by hand, not learned).

**Sources**
- Simon Prince, *Understanding Deep Learning* (2023), ch. 2–9 and 11 — **main textbook**, precise and mathematical without assuming ML background: https://udlbook.github.io/udlbook/
- Christopher Bishop & Hugh Bishop, *Deep Learning: Foundations and Concepts* (2024), alternative textbook: https://www.bishopbook.com/
- Goodfellow et al., *Deep Learning*, ch. 5–8, reference: https://www.deeplearningbook.org/
- 3Blue1Brown, *Backpropagation, intuitively*: https://www.3blue1brown.com/lessons/backpropagation and *Backpropagation calculus*: https://www.3blue1brown.com/lessons/backpropagation-calculus; *Analyzing our neural network* (text): https://www.3blue1brown.com/lessons/neural-network-analysis (all postponed from Ch. 0)
- Optional original papers: Kingma & Ba 2014, *Adam*: https://arxiv.org/abs/1412.6980; Loshchilov & Hutter 2017, *Decoupled Weight Decay (AdamW)*: https://arxiv.org/abs/1711.05101; Glorot & Bengio 2010, initialization: https://proceedings.mlr.press/v9/glorot10a.html; He et al. 2015, Kaiming initialization: https://arxiv.org/abs/1502.01852; He et al. 2015, residual networks: https://arxiv.org/abs/1512.03385; Ba et al. 2016, layer normalization: https://arxiv.org/abs/1607.06450

**Exercises (NumPy):** linear regression by gradient descent; logistic / softmax classification; a small MLP with hand-written backpropagation on a 2-D toy dataset (e.g. intertwined spirals), visualizing the decision boundary (the frontier where the predicted class changes); experiments showing overfitting, the effect of the learning rate, of initialization, and of Adam vs plain gradient descent.

**Project:** none.

**Done when:** my MLP classifies the toy dataset; its gradients pass the numerical check; I can explain, with my own plots, overfitting, a too-large learning rate and a bad initialization.

---

### Chapter 3 — Automatic differentiation and first language models (≈4 weeks)

**Why:** writing backpropagation by hand for every network does not scale. Automatic differentiation computes gradients for any composition of operations. With it, we build the first real language models, from the simplest one.

**Questions it answers**
- How do libraries compute gradients automatically?
- What exactly is the "next-token prediction" task, how is it set up as a machine learning problem, and how do we generate text from a model?
- Why did neural language models replace counting-based ones?

**Concepts introduced**
- *Automatic differentiation:* computation graph; forward vs reverse mode; topological order; gradient accumulation when a value is used several times; the "tensor" abstraction (multi-dimensional arrays that track their gradients).
- *Language modeling:* the task framed as classification over a vocabulary; character-level models; **n-gram models** (predict from the last n−1 symbols by counting; a bigram uses only the previous symbol); smoothing (giving non-zero probability to combinations never seen in the data); **sampling** text from a model; temperature (sharpening or flattening probabilities).
- *Neural language models:* **embeddings** (each symbol represented by a learned vector, so similar symbols get similar vectors); the MLP language model of Bengio et al. (2003), which predicts from a fixed number of previous symbols; training and validation loss for language models.
- *Practice:* the **"overfit one batch" test** (a correct model must be able to memorize a tiny dataset), as a debugging tool.

**Sources**
- Andrej Karpathy, *Neural Networks: Zero to Hero*, lectures 1–5 (micrograd, makemore, including "Becoming a Backprop Ninja": backpropagation by hand through the MLP language model), and lecture 6, *Building a WaveNet* (a deeper, tree-like version of the MLP): https://karpathy.ai/zero-to-hero.html
- Yann Dubois, *Building Large Language Models*, 0:00–10:38 (what a language model is, and its training loss): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=0s
- Bengio et al. 2003, *A Neural Probabilistic Language Model*: https://www.jmlr.org/papers/volume3/bengio03a/bengio03a.pdf
- Jurafsky & Martin, *Speech and Language Processing* (3rd ed. draft), chapters on n-gram language models and neural networks: https://web.stanford.edu/~jurafsky/slp3/
- 3Blue1Brown, *This algorithm changed how I think about compression* (*Compression & Intelligence*, part 3: a language model's predictions used to compress text): https://www.3blue1brown.com/lessons/arithmetic-codes
- Baydin et al. 2018, *Automatic Differentiation in Machine Learning: a Survey* (theory, optional): https://arxiv.org/abs/1502.05767

**Exercises (NumPy):** a scalar automatic-differentiation engine (micrograd style); a tensor version (matrix product, broadcasting-aware addition, activations, log-softmax, indexing, sums); a counting bigram model (predict a character from the previous one); a neural bigram model; an MLP language model on a list of names and on TinyShakespeare (a small text file of Shakespeare's plays).

**Project:** none.

**Done when:** every operation of my engine passes the gradient check; the neural bigram reaches the loss of the counting bigram (and I can explain why it cannot do better); the MLP model beats both; I can generate names and pseudo-Shakespeare.

---

### Chapter 4 — Tokenization (≈2–3 weeks)

**Why:** characters make sequences very long; whole words make the vocabulary huge and cannot handle new words. Real LLMs use sub-word tokens learned from data. The tokenizer is also the **first component of the real project**: it will be used until the end.

**Questions it answers**
- How is text stored as bytes (Unicode, UTF-8)?
- What are the trade-offs between characters, words and sub-words?
- How does the BPE algorithm learn a vocabulary, and how do encoding and decoding work?
- Why do tokenizers cause odd model behaviors (arithmetic, spelling, cost of non-English text)?

**Concepts introduced:** Unicode, code points, UTF-8 bytes; vocabulary; **byte-pair encoding (BPE)** (start from bytes and repeatedly merge the most frequent adjacent pair into a new token); merge table; pre-tokenization (splitting text into words and punctuation before BPE, with a regular expression); **special tokens** (markers such as "beginning/end of text"); compression ratio (bytes per token); efficient BPE training (counting pre-tokens once, updating pair counts incrementally) and fast encoding (caching, parallel processes); **property-based testing** (testing a property such as "decoding an encoding gives back the text" on many random inputs). *Tools:* the Hugging Face Hub (a public platform hosting datasets and models) and its `datasets` library; OpenAI's `tiktoken` tokenizer library as a reference.

**Sources**
- Andrej Karpathy, *Let's build the GPT Tokenizer* (video): https://www.youtube.com/watch?v=zduSFxRajkE
- Yann Dubois, *Building Large Language Models*, 10:38–19:06 (tokenizers): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=638s
- Sennrich, Haddow & Birch 2016, *Neural Machine Translation of Rare Words with Subword Units* (BPE for language): https://arxiv.org/abs/1508.07909
- Radford et al. 2019, *Language Models are Unsupervised Multitask Learners* (GPT-2; byte-level BPE): https://cdn.openai.com/better-language-models/language_models_are_unsupervised_multitask_learners.pdf
- Extra: Stanford CS336 (2026), lecture 1, *Overview, tokenization*: https://www.youtube.com/watch?v=JuoVZkPBiKk
- Stanford CS336, Assignment 1 handout (BPE section, rigorous specification): https://cs336.stanford.edu/
- tiktoken: https://github.com/openai/tiktoken; Hypothesis (property-based testing in Python): https://hypothesis.readthedocs.io/

**Exercises:** BPE on a tiny corpus (a collection of texts), step by step, printing each merge.

**Project milestone — the tokenizer:** trainable byte-level BPE (training, encoding, decoding, special tokens, saving and loading), trained on TinyStories (simple children's stories), then on a slice of FineWeb-Edu (educational web pages); links in Appendix B.

**Done when:** decoding any encoded text returns it exactly (property-based tests); loaded with the merge table of GPT-2 (OpenAI's 2019 language model, whose tokenizer is public), my tokenizer gives exactly the same tokens as `tiktoken`; I can report compression for English and French text; training on about 1 GB of text and encoding speed are measured, with the CS336 handout's time targets as reference. *Optional:* a bilingual English–French tokenizer, compared with GPT-2's on French.

---

### Chapter 5 — The Transformer, in NumPy (≈5 weeks)

**Why:** the Transformer is the architecture of every modern LLM. Building it by hand, including every gradient, is where its mechanics become clear.

**Questions it answers**
- What is wrong with a fixed-size context (the Chapter 3 MLP), and how did earlier approaches (recurrent networks) try to fix it?
- What is attention, mathematically and intuitively?
- How is a Transformer block built, and why each piece?
- How does a decoder-only model (GPT) generate text?

**Concepts introduced**
- *Sequence modeling:* variable-length context; recurrent networks (networks that read text one token at a time while carrying a memory; historical overview only).
- *Attention:* **queries, keys, values** (three vectors computed for each position: what it looks for, what it offers to be found by, and what it passes on); dot-product similarity turned into weights by a softmax; the $1/\sqrt{d_k}$ scaling, where $d_k$ is the dimension of keys (and its high-dimensional explanation); **self-attention**; **causal masking** (a position may only look at earlier positions); **multi-head attention**.
- *Positions:* why attention alone ignores order; learned **positional embeddings**.
- *The Transformer block:* attention + MLP; the **residual stream** (each layer reads from and adds to a shared vector per position); layer normalization placed before each sub-layer (pre-norm).
- *The full model:* token embedding; final projection to one score per vocabulary token (**logits**), turned into probabilities by softmax; weight tying (using the same matrix for the input embedding and the output projection); **decoder-only** architecture (a model that only generates, reading left to right: the design of GPT, "Generative Pre-trained Transformer"); counting parameters; the generation loop; context window.

**Sources**
- Vaswani et al. 2017, *Attention Is All You Need*: https://arxiv.org/abs/1706.03762
- Jay Alammar, *The Illustrated Transformer* (covers the original encoder–decoder model with normalization after each sub-layer; only the decoder part applies here, with normalization before each sub-layer): https://jalammar.github.io/illustrated-transformer/
- Harvard NLP, *The Annotated Transformer* (the paper with code, line by line): https://nlp.seas.harvard.edu/annotated-transformer/
- Andrej Karpathy, *Let's build GPT: from scratch, in code, spelled out* (video): https://www.youtube.com/watch?v=kCc8FmEb1nY
- Simon Prince, *Understanding Deep Learning*, ch. 12 (transformers): https://udlbook.github.io/udlbook/
- Sebastian Raschka, *Build a Large Language Model (From Scratch)* (2024), ch. 3–4: https://www.manning.com/books/build-a-large-language-model-from-scratch (code: https://github.com/rasbt/LLMs-from-scratch)
- Radford et al. 2018, *Improving Language Understanding by Generative Pre-Training* (GPT-1): https://cdn.openai.com/research-covers/language-unsupervised/language_understanding_paper.pdf
- Optional, for the residual-stream view: Elhage et al. 2021, *A Mathematical Framework for Transformer Circuits*: https://transformer-circuits.pub/2021/framework/index.html
- Andrej Karpathy, *microgpt* (a complete tiny GPT in 200 lines of pure Python; read after building my own version): https://karpathy.github.io/2026/02/12/microgpt/
- 3Blue1Brown, visual introductions (postponed from Ch. 0): *Transformers, the tech behind LLMs*: https://www.3blue1brown.com/lessons/gpt; *Attention in transformers, step-by-step*: https://www.3blue1brown.com/lessons/attention; *How might LLMs store facts*: https://www.3blue1brown.com/lessons/mlp; *Visualizing transformers and attention* (talk): https://www.3blue1brown.com/lessons/transformers-talk
- CuPy overview (for the optional GPU exercise): https://docs.cupy.dev/en/stable/overview.html

**Exercises (NumPy):** each component separately (attention, causal mask, multi-head, layer norm, MLP block), each with its hand-written backward pass and gradient check; then a small GPT trained character by character on TinyShakespeare (2–4 layers, vectors of size 64–128, context of 64–128 characters, under a million parameters). *Optional:* the same code run on the GPU with CuPy (a NumPy look-alike for NVIDIA GPUs), measuring the speedup.

**Project:** none, but the trained weights, outputs and gradients are saved: they become the reference the PyTorch model must reproduce in Chapter 6.

**Done when:** every block passes the gradient check; generated text has word-like structure; validation loss clearly beats the Chapter 3 MLP; the notes contain my full derivation of the attention backward pass.

---

### Chapter 6 — Hardware, GPUs and PyTorch (≈3 weeks)

**Why:** real training needs the GPU. Understanding what limits speed (computation vs moving data in memory) explains many later design choices. NumPy reaches its limits here: it runs only on the processor (CPU, about 1 trillion operations per second on my i7, versus tens of trillions for the 3080 GPU), lacks the low-precision number formats used for fast training, and requires deriving every new gradient by hand.

**Questions it answers**
- Why are GPUs so much faster for neural networks, and what limits them?
- How much memory and computation does training a model of a given size need?
- How does PyTorch work, and how do I keep the "from scratch" spirit with it?
- How fast can my own card train a model?

**Concepts introduced**
- *Hardware:* CPU vs GPU; parallelism; GPU memory (VRAM) and the memory hierarchy (small fast memories close to the compute units, large slow ones further away); **FLOPs** (number of arithmetic operations) and FLOP/s (speed); **memory bandwidth** and the distinction between compute-bound and memory-bound work; tensor cores (specialized units for matrix products).
- *Number formats in practice:* fp32, TF32 (an NVIDIA format for faster matrix products), fp16, bf16; **mixed precision** (computing in a low-precision format while keeping sensitive values in fp32).
- *PyTorch:* tensors; devices (where a tensor lives: CPU or GPU); automatic differentiation; writing my own modules (PyTorch's building blocks for layers and models); "kernels" (programs run on the GPU) and **kernel fusion** (merging several operations into one kernel to avoid memory traffic); **FlashAttention** (an attention implementation that never stores the large intermediate matrices), used through PyTorch's built-in `scaled_dot_product_attention`; `torch.compile` (PyTorch's compiler, which fuses operations automatically).
- *Cost accounting:* memory for parameters, gradients and optimizer state (about 16 bytes per parameter with AdamW in mixed precision); memory for **activations** (intermediate values kept for the backward pass); batch size and **gradient accumulation** (adding gradients over several small batches to simulate a large one); throughput in tokens per second; the rule of thumb "training costs about 6 × (number of parameters) FLOPs per token"; **MFU** (fraction of the GPU's peak speed actually used); profiling (measuring where time and memory go); **activation checkpointing** (discarding some activations during the forward pass and recomputing them in the backward pass, trading computation for memory); 8-bit optimizer states (storing AdamW's running averages in 8 bits; overview only).
- *Training infrastructure:* checkpointing (saving the full training state to resume later); logging.
- *Tools:* **CUDA** (NVIDIA's software layer that lets programs run on the GPU; PyTorch ships with a matching version); the Hugging Face **`transformers`** library (ready-made implementations of public models, used only as references to compare against).

**Sources**
- Horace He, *Making Deep Learning Go Brrrr From First Principles*: https://horace.io/brrr_intro.html
- PyTorch tutorials (Learn the Basics, Autograd): https://docs.pytorch.org/tutorials/
- Google DeepMind, *How to Scale Your Model* (rooflines, compute vs memory), first chapters: https://jax-ml.github.io/scaling-book/
- Micikevicius et al. 2017, *Mixed Precision Training*: https://arxiv.org/abs/1710.03740
- Dao et al. 2022, *FlashAttention* (concept; implementation is Chapter 17): https://arxiv.org/abs/2205.14135
- NVIDIA, *Ampere GA102 GPU Architecture* whitepaper (my card's architecture): https://www.nvidia.com/content/PDF/nvidia-ampere-ga-102-gpu-architecture-whitepaper-v2.1.pdf
- Yann Dubois, *Building Large Language Models*, 1:36:56–1:44:31 (making computation on GPUs faster; topics not covered): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=5816s
- Stanford CS336 (2026), lecture 2, *PyTorch (einops), resource accounting*: https://www.youtube.com/watch?v=kuYAsz7zspQ; lecture 5, *GPUs, TPUs*: https://www.youtube.com/watch?v=izZba4UA7iY

**Exercises:** PyTorch basics; speed of a matrix product on CPU vs GPU and across number formats; memory-use measurements.

**Project milestone:** the Transformer rebuilt in PyTorch from basic operations only (no ready-made layers): my hand-written attention is the reference, and PyTorch's `scaled_dot_product_attention` is allowed as a swappable implementation once it matches; test that it reproduces the NumPy reference outputs and gradients; training loop with gradient accumulation, gradient clipping, learning-rate schedule, checkpointing and logging of speed and memory; **load OpenAI's published GPT-2 (124M parameters) weights into my code and get the same outputs as the reference implementation on Hugging Face** — the strongest test that my architecture is right; a speed table of my card across precision formats, attention implementations and compilation. Appendix A gives the expected figures.

**Done when:** all three tests pass (NumPy reference, GPT-2 weights, and a smoke test: a very short training run checking that everything executes) and I have measured my card's throughput.

---

### Chapter 7 — First pretraining: TinyStories (≈2 weeks)

**Why:** first real training run, on a dataset designed so that tiny models learn coherent English in minutes to hours. The goal is to master the whole loop and learn to read training curves.

**Questions it answers**
- How is a dataset prepared for training at speed?
- What does a training run look like, and how do I read its curves?
- How much does model size matter, and how noisy are results from one run to another?

**Concepts introduced:** preparing data (tokenizing once, storing tokens in a binary file read directly from disk); splitting training and validation data by document; document boundaries (separator tokens between documents, and optionally preventing attention across them); data loader (the code feeding batches to training); anatomy of a run; reading loss curves (noise, plateaus, spikes, overfitting); sampling strategies (temperature, top-k: sampling only among the k most likely tokens); random seeds and run-to-run variance; a first **scaling curve** (loss as a function of model size).

**Sources**
- Eldan & Li 2023, *TinyStories: How Small Can Language Models Be and Still Speak Coherent English?*: https://arxiv.org/abs/2305.07759
- Dataset: https://huggingface.co/datasets/roneneldan/TinyStories

**Project milestone:** models of about 1M, 3M, 10M and 30M parameters trained on TinyStories with my tokenizer.

**Done when:** a model of at most 30M parameters writes coherent multi-sentence stories; I have a plot of loss vs size; I compared my models with the trained models released by the TinyStories authors.

---

### Chapter 8 — Evaluation (≈2–3 weeks, then continuous)

**Why:** every later decision ("is this change better?") depends on measuring models reliably. Measuring small models is hard because they score near chance on most tests.

**Questions it answers**
- What can we measure about a language model, and what do the scores mean?
- How do benchmarks work, mechanically?
- How noisy is a measurement, and when is a difference real?
- How can a score be misleading (contamination, chance level)?

**Concepts introduced:** held-out loss and perplexity (measured on data never used for training); **bits per byte** (a loss that does not depend on the tokenizer, so models with different tokenizers can be compared); **benchmarks** (fixed question sets with a scoring rule); multiple-choice scoring by comparing the probabilities a model gives to each answer; normalization by answer length; generative evaluation with exact-match answers; chance level; statistical noise and confidence intervals; **contamination** (test questions present in the training data); evaluation harness (a program running many benchmarks uniformly); **zero-shot vs few-shot evaluation** (asking the question alone, or after k solved examples placed in the prompt); **in-context learning** (a model picking up a task from examples in its prompt, with no change to its parameters). Benchmarks introduced: HellaSwag (choosing the sensible end of a sentence), ARC (school science questions), PIQA (physical common sense), WinoGrande (deciding which noun a pronoun refers to), MMLU (exam questions across subjects), GSM8K (arithmetic word problems).

**Sources**
- Hugging Face, *LLM Evaluation Guidebook*: https://github.com/huggingface/evaluation-guidebook
- Hugging Face, *The Smol Training Playbook* (2025), evaluation sections: https://huggingfacetb-smol-training-playbook.hf.space/
- Benchmark papers: HellaSwag https://arxiv.org/abs/1905.07830; ARC https://arxiv.org/abs/1803.05457; PIQA https://arxiv.org/abs/1911.11641; MMLU https://arxiv.org/abs/2009.03300; GSM8K https://arxiv.org/abs/2110.14168
- Extra: Stanford CS336 (2026), lecture 12, *Evaluation*: https://www.youtube.com/watch?v=JpAxdTWQJxM
- EleutherAI, *lm-evaluation-harness* (reference tool): https://github.com/EleutherAI/lm-evaluation-harness

**Exercises:** score a handful of HellaSwag questions by hand with the GPT-2 weights loaded in Chapter 6.

**Project milestone:** evaluation harness, first version, with a common scoring interface that accepts any model together with its tokenizer: validation loss, bits per byte, HellaSwag, ARC-Easy (the easier half of ARC), PIQA; every run writes a machine-readable report.

**Done when:** on GPT-2 (124M, run with my own code) and on SmolLM2-135M (a small public model from Hugging Face with a more modern architecture, run through the `transformers` library), my harness reproduces the published scores within noise, checked against `lm-evaluation-harness`.

---

### Chapter 9 — Reproducing GPT-2 (124M) (≈3 weeks; 1–4 days of GPU time)

**Why:** the classic milestone: train, from scratch, a model matching OpenAI's 2019 GPT-2 small. It involves everything a real pretraining run involves, at a size my card can handle.

**Questions it answers**
- What changes when training on billions of tokens of web text?
- How are the training settings chosen?
- How much data should a model of a given size see?
- How do I run, monitor and resume a multi-day run?

**Concepts introduced:** web-scale training data (Common Crawl: a public archive of web pages; FineWeb-Edu: a filtered educational subset of it); data shards (the dataset split into many files); large batches (about half a million tokens per step, through gradient accumulation); hyperparameters inherited from the GPT-3 paper; warmup then cosine decay of the learning rate (decreasing along a cosine curve); weight decay applied to weight matrices only; gradient clipping (capping the size of an update); scaled initialization of residual layers; **compute budget** ($\approx 6 \times$ parameters $\times$ tokens); a first look at the **Chinchilla rule** (about 20 training tokens per parameter for the best result at a fixed compute budget; studied in Chapter 10); monitoring long runs; resuming after interruption; why modern pretraining sets dropout to 0 (data is seen about once, so there is little to overfit).

**Sources**
- Andrej Karpathy, *Let's reproduce GPT-2 (124M)* (video): https://www.youtube.com/watch?v=l8pRSuU81PU and code: https://github.com/karpathy/build-nanogpt
- Karpathy, *Reproducing GPT-2 (124M) in llm.c in 90 minutes for $20*: https://github.com/karpathy/llm.c/discussions/481
- Radford et al. 2019 (GPT-2): https://cdn.openai.com/better-language-models/language_models_are_unsupervised_multitask_learners.pdf
- Brown et al. 2020, *Language Models are Few-Shot Learners* (GPT-3; training settings, in-context learning): https://arxiv.org/abs/2005.14165
- Penedo et al. 2024, *The FineWeb Datasets*: https://arxiv.org/abs/2406.17557

**Project milestone:** GPT-2 small configuration (12 layers, 12 attention heads, vectors of size 768, context of 1024 tokens) trained on FineWeb-Edu for 2.5 billion tokens (Chinchilla amount), and 10 billion if time allows. If the flagship uses GPT-2's vocabulary, the training tokens may be encoded with `tiktoken`, since my tokenizer is proven identical to it in Ch. 4.

**Done when:** the loss curve is smooth with no unexplained spikes; for the 10-billion-token run, HellaSwag accuracy (measured with my harness on both models) is at or above that of OpenAI's GPT-2 124M (llm.c reports 29.4% for GPT-2 and 29.9% for its own 10-billion-token run); for the 2.5-billion-token run, the gap is reported and explained; validation bits per byte are below those of the OpenAI model on held-out FineWeb-Edu text.

---

### Chapter 10 — Modern architecture, optimizers and scaling laws (≈7 weeks)

**Why:** models since GPT-2 (open model families such as Llama from Meta, Qwen from Alibaba, DeepSeek, and SmolLM from Hugging Face) changed several components. Each change is small but has a reason. Learning how labs decide on such changes, through careful experiments and scaling laws, is as important as the changes themselves.

**Questions it answers**
- What changed in Transformer design since 2019, and why?
- How do we decide, experimentally, whether a change helps?
- How does loss depend on model size, data and compute, and how should a compute budget be split between them?
- Why do labs train small models on far more data than the "optimal" amount?

**Concepts introduced**
- *Architecture:* **RoPE** (rotary position embeddings: encoding position by rotating query and key vectors, so attention depends on relative distance); **RMSNorm** (a simpler normalization); **SwiGLU** (a gated MLP: one branch multiplies the other, element by element); **grouped-query attention** (several attention heads share keys and values, to save memory during generation — motivation detailed in Chapter 16); removing biases from layers; QK-normalization (normalizing queries and keys for stability).
- *Optimization:* the **Muon** optimizer (updates matrices along "orthogonalized" directions); the WSD schedule (warmup, stable, decay).
- *Experimental method:* **ablation** (changing one thing and measuring the effect); seeds and error bars; comparing at equal tokens and at equal compute; writing down the expected effect before running.
- *Scaling laws:* power laws; Kaplan et al. and Chinchilla; compute-optimal model size; **IsoFLOP** experiments (many models with the same compute budget but different sizes); **over-training** (Llama 3 8B, with 8 billion parameters, was trained on 15 trillion tokens, about 1,900 tokens per parameter or roughly 90 times the Chinchilla amount, because a smaller model trained longer is cheaper to use afterwards); how hyperparameters such as the learning rate change with model size, and **μP** (maximal update parametrization), which lets settings tuned on small models carry over to large ones (overview).

**Sources**
- Su et al. 2021, *RoFormer* (RoPE): https://arxiv.org/abs/2104.09864
- Zhang & Sennrich 2019, *Root Mean Square Layer Normalization*: https://arxiv.org/abs/1910.07467
- Shazeer 2020, *GLU Variants Improve Transformer*: https://arxiv.org/abs/2002.05202
- Ainslie et al. 2023, *GQA*: https://arxiv.org/abs/2305.13245
- Llama reports: Llama 1 https://arxiv.org/abs/2302.13971; Llama 2 https://arxiv.org/abs/2307.09288; Llama 3 https://arxiv.org/abs/2407.21783
- Kaplan et al. 2020, *Scaling Laws for Neural Language Models*: https://arxiv.org/abs/2001.08361
- Hoffmann et al. 2022, *Training Compute-Optimal Large Language Models* (Chinchilla): https://arxiv.org/abs/2203.15556
- Keller Jordan, *Muon* write-up: https://kellerjordan.github.io/posts/muon/ and the modded-nanogpt speedrun repository: https://github.com/KellerJordan/modded-nanogpt
- Allal et al. 2025, *SmolLM2* (a small model trained far past the Chinchilla amount): https://arxiv.org/abs/2502.02737
- Yang et al. 2022, *Tensor Programs V* (μP): https://arxiv.org/abs/2203.03466
- Hugging Face, *The Smol Training Playbook* (2025), architecture and ablation sections: https://huggingfacetb-smol-training-playbook.hf.space/
- Yann Dubois, *Building Large Language Models*, 40:36–59:31 (scaling laws, and the cost of training a large model): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=2436s
- Stanford CS336 (2026), lecture 9, *Scaling laws (first lecture)*: https://www.youtube.com/watch?v=Q15rhEWZPQ4; lecture 11, *Scaling laws (second lecture)*: https://www.youtube.com/watch?v=vTfEyOyzV9E
- Stanford CS336, Assignment 3: https://cs336.stanford.edu/
- Extra: Stanford CS336 (2026), lecture 3, *Architectures, hyperparameters*: https://www.youtube.com/watch?v=lVynu4bo1rY
- Optional: Tao et al. 2024, *Scaling Laws with Vocabulary: Larger Models Deserve Larger Vocabularies* (choosing the vocabulary size for a compute budget): https://arxiv.org/abs/2407.13623
- Optional, on the length of the training windows: Sun et al. 2021, *Do Long-Range Language Models Actually Use Long-Range Context?* (what a longer context brings): https://arxiv.org/abs/2109.09115; Pouransari et al. 2024, *Dataset Decomposition* (training faster by mixing window lengths): https://arxiv.org/abs/2405.13226

**Exercises:** RoPE, RMSNorm, SwiGLU and grouped-query attention, each implemented and tested in isolation (including checking RoPE's relative-position property numerically). *Optional:* load the published weights of SmolLM2-135M (a Llama-style model) into my own code and match the outputs of the `transformers` library, the same test as GPT-2 in Ch. 6.

**Project milestone:** each change behind a configuration switch; ablations at about 30M parameters and 0.5–1 billion tokens, two seeds each; a scaling-law study (about 15 small models at 3 compute budgets) fitted with $L(N,D)=E+A/N^\alpha+B/D^\beta$; the flagship retrained as a "Llama-style" 124M model (context of 1024 tokens).

**Done when:** I have a table of the effect of each change with error bars; my own estimate of the optimal tokens-per-parameter ratio, compared with Chinchilla's and with the differences explained; the new flagship base model.

---

### Chapter 11 — Data engineering (≈3–4 weeks)

**Why:** with a reliable training and evaluation setup, I can now measure what labs consider the most important ingredient: data quality. Here I build my own dataset from raw web pages.

**Questions it answers**
- How is raw web data turned into training text?
- How is quality judged automatically?
- Why and how are duplicates removed?
- How do labs mix data sources and finish training on the best data?

**Concepts introduced:** Common Crawl file formats (WARC: raw downloaded pages; WET: their extracted text); text extraction from HTML; **language identification**; heuristic quality filters (rules such as "too many symbols" or "too short"); **model-based quality classifiers** (FineWeb-Edu's idea: a large model rates a sample of pages, then a small classifier learns to rate all of them); exact and **near-duplicate removal** (MinHash and locality-sensitive hashing, estimating the Jaccard similarity between documents, i.e. the size of the intersection over the size of the union of their sets of word sequences); removal of personal information; **decontamination** (removing benchmark questions from training data); data mixtures; **synthetic data** (training text generated by another LLM: rewritten web pages, textbook-style text, generated conversations), its benefits and risks; **annealing / mid-training** (finishing pretraining on higher-quality data with a decreasing learning rate).

**Sources**
- Penedo et al. 2024, *The FineWeb Datasets*: https://arxiv.org/abs/2406.17557
- Penedo et al. 2025, *FineWeb2*: https://arxiv.org/abs/2506.20920
- Li et al. 2024, *DataComp-LM (DCLM)*: https://arxiv.org/abs/2406.11794
- Broder 1997, *On the Resemblance and Containment of Documents* (MinHash): https://www.cs.princeton.edu/courses/archive/spring13/cos598C/broder97resemblance.pdf
- Leskovec, Rajaraman & Ullman, *Mining of Massive Datasets*, ch. 3 (MinHash and LSH, free): http://www.mmds.org/
- Yann Dubois, *Building Large Language Models*, 28:33–40:36 (data collection and cleaning): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=1713s
- Stanford CS336 (2026), lecture 13, *Data: sources, datasets*: https://www.youtube.com/watch?v=-qm0ln33G24; lecture 14, *Data: filtering, deduplication, mixing, synthetic data*: https://www.youtube.com/watch?v=5sxHosTLPF8
- Stanford CS336, Assignment 4: https://cs336.stanford.edu/
- Common Crawl: https://commoncrawl.org/
- Gunasekar et al. 2023, *Textbooks Are All You Need* (synthetic data): https://arxiv.org/abs/2306.11644

**Exercises:** MinHash and LSH from scratch on a small set of documents; a few heuristic filters.

**Project milestone:** a pipeline turning Common Crawl WET files into at least 200 million tokens per variant (how many files is decided after measuring one file's yield); identical 30M models trained on raw, filtered, deduplicated and classifier-selected data, compared at equal training tokens; an annealing run: the decay phase of a WSD-scheduled 30M run on a higher-quality mix (e.g. FineWeb-Edu plus FineMath), compared with the same run without it. *Optional:* the same pipeline on French pages, compared with FineWeb-2's French data.

**Done when:** I have a table showing how each cleaning step changes evaluation scores, reproducing in miniature the FineWeb findings.

---

### Chapter 12 — Instruction tuning and chat (≈3 weeks)

**Why:** a base model only continues text. **Supervised fine-tuning (SFT)**, i.e. further training on example conversations, teaches it to behave as an assistant.

**Questions it answers**
- What exactly is the difference between a base model and an assistant?
- How is a conversation turned into a token sequence the model can learn from?
- How do we fine-tune without destroying what pretraining learned?
- How can large open models be fine-tuned on a small GPU?

**Concepts introduced:** **chat templates** (how roles such as "user" and "assistant" are marked with special tokens); **loss masking** (learning only from the assistant's turns); packing several examples into one sequence vs padding (filling unused positions with blank tokens); fine-tuning settings (small learning rate, few passes over the data); **catastrophic forgetting**; mid-training as a bridge between pretraining and SFT; **LoRA** (fine-tuning only small added matrices instead of all parameters, used later on larger open models); **LLM-as-judge** evaluation (a stronger model grades answers) and its biases; running a judge model locally as a black-box tool (e.g. a 7–8B-parameter instruct model compressed to 4 bits, run with llama.cpp; how this compression works is taught in Ch. 16); synthetic SFT data (conversations generated by other models); overview of tool use and agents (models calling external tools such as a calculator or a search engine).

**Sources**
- Ouyang et al. 2022, *Training language models to follow instructions with human feedback* (InstructGPT; read the SFT part now, the rest in Chapter 14): https://arxiv.org/abs/2203.02155
- Wei et al. 2021, *Finetuned Language Models Are Zero-Shot Learners* (FLAN): https://arxiv.org/abs/2109.01652
- Allal et al. 2025, *SmolLM2*, post-training section: https://arxiv.org/abs/2502.02737
- Lambert et al. 2024, *Tülu 3*: https://arxiv.org/abs/2411.15124
- Hu et al. 2021, *LoRA*: https://arxiv.org/abs/2106.09685
- Schick et al. 2023, *Toolformer* (tool use, overview): https://arxiv.org/abs/2302.04761
- Andrej Karpathy, *Intro to Large Language Models*, 27:43–59:48 (overview of tool use, future directions and security; postponed from Ch. 0): https://www.youtube.com/watch?v=zjkBMFhNj_g
- Yann Dubois, *Building Large Language Models*, 59:31–1:09:54 (SFT): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=3571s
- Dataset: https://huggingface.co/datasets/HuggingFaceTB/smol-smoltalk

**Exercises:** chat template and loss masking on a few hand-written conversations; LoRA on a tiny model.

**Project milestone:** chat template added to my tokenizer; SFT training code; a command-line chat with my model.

**Done when:** my 124M model respects turn structure, stops at the end of its answer and follows simple instructions; measured on held-out conversations and with an LLM judge (with its biases noted).

---

### Chapter 13 — Reinforcement learning foundations (≈3 weeks)

**Why:** the remaining stages (preference optimization, reasoning) are built on **reinforcement learning**: learning from rewards rather than from examples. It is a field of its own, with its own concepts, and must be learned before applying it to language models.

**Questions it answers**
- How is "learning from rewards" formalized?
- How can we optimize the expected reward of a random behavior using gradients?
- Why are these methods noisy and unstable, and how are they stabilized?
- How does a language model become an RL "agent"?

**Concepts introduced:** agent, environment, state, action, reward; **policy** (the agent's rule for choosing actions, possibly random); **episode** (one run from start to end) and **return** (the total reward collected in it, possibly discounted); **Markov decision process** (the formal model: states, actions, transition probabilities and rewards, where the next state depends only on the current state and action); **value function** (expected return from a state when following the policy) and **advantage** (how much better an action is than average); exploration vs exploitation (trying actions to learn about them vs choosing the one currently believed best); **multi-armed bandit** (the simplest RL problem: one state, several actions with unknown average rewards); the **policy gradient** theorem and **REINFORCE**; variance and **baselines**; actor-critic methods (a policy trained together with a learned estimate of value); **temporal-difference error** (the gap between a value estimate and the reward plus the next estimate); generalized advantage estimation (GAE: an estimate of the advantage that trades bias against variance with one parameter); trust regions (limiting each update to a region where the estimates stay reliable) and **PPO** (Proximal Policy Optimization: limiting how much the policy changes per update); the language model as a policy (each token is an action, a full answer is an episode).

**Sources**
- Sutton & Barto, *Reinforcement Learning: An Introduction* (2nd ed., free), ch. 1–3, 6.1–6.3 (temporal-difference learning) and 13: http://incompleteideas.net/book/the-book-2nd.html
- OpenAI, *Spinning Up in Deep RL* (practical introduction): https://spinningup.openai.com/
- Schulman et al. 2015, *GAE*: https://arxiv.org/abs/1506.02438
- Schulman et al. 2017, *Proximal Policy Optimization*: https://arxiv.org/abs/1707.06347
- Nathan Lambert, *RLHF Book* (online), RL chapters: https://rlhfbook.com/

**Exercises:** multi-armed bandit strategies; REINFORCE with and without a baseline on a small control problem (e.g. balancing a pole on a moving cart); PPO on the same problem; then REINFORCE on a tiny language model with a trivial reward (e.g. "use many vowels"), to see a policy drift towards a reward.

**Project:** none.

**Done when:** I can derive the policy gradient; my plots show the variance reduction from baselines and the stabilization from PPO.

---

### Chapter 14 — Preference optimization: reward models, RLHF, DPO (≈3 weeks)

**Why:** for most questions there is no single correct answer, only better and worse ones. Labs collect human judgments of the form "answer A is better than answer B" and use them to steer the model.

**Questions it answers**
- How do pairwise preferences become a training signal?
- How does classic RLHF work (reward model, then RL)?
- Why must the model stay close to its starting point, and how is that enforced?
- How does DPO obtain the same goal without any reinforcement learning?
- How does optimizing a learned reward go wrong?

**Concepts introduced:** preference data; the **Bradley–Terry model** (probability that A beats B from their scores); **reward model** (a network trained to score answers); RLHF with PPO; **KL regularization** towards a frozen reference model (a copy of the model before this training, kept fixed); the closed-form optimal policy of the regularized objective; **DPO** (Direct Preference Optimization: rewriting the problem so preferences train the model directly, with an ordinary loss); its variants (overview); **reward hacking / over-optimization** (the model exploits flaws in the reward); length bias (judges tend to prefer longer answers); overview of safety training and RLAIF (RL from AI feedback, where a model following written principles produces the preferences: "Constitutional AI").

**Sources**
- Christiano et al. 2017, *Deep RL from Human Preferences*: https://arxiv.org/abs/1706.03741
- Stiennon et al. 2020, *Learning to Summarize from Human Feedback*: https://arxiv.org/abs/2009.01325
- Ouyang et al. 2022 (InstructGPT), reward model and PPO parts: https://arxiv.org/abs/2203.02155
- Rafailov et al. 2023, *Direct Preference Optimization*: https://arxiv.org/abs/2305.18290
- Gao et al. 2022, *Scaling Laws for Reward Model Overoptimization*: https://arxiv.org/abs/2210.10760
- Bai et al. 2022, *Constitutional AI: Harmlessness from AI Feedback*: https://arxiv.org/abs/2212.08073
- Nathan Lambert, *RLHF Book*: https://rlhfbook.com/
- Yann Dubois, *Building Large Language Models*, 1:09:54–1:36:56 (RLHF, DPO, and evaluation after post-training): https://www.youtube.com/watch?v=9vM4p9NN0Ts&t=4194s
- Extra: Stanford CS336 (2026), lecture 15, *Mid- and post-training: SFT, RLHF*: https://www.youtube.com/watch?v=2oH6PWPrYFo
- Dataset: UltraFeedback, https://arxiv.org/abs/2310.01377 (binarized version: https://huggingface.co/datasets/HuggingFaceH4/ultrafeedback_binarized)

**Exercises:** Bradley–Terry fitted on toy preferences; DPO on a toy problem; derivation of DPO in my notes.

**Project milestone:** a reward model on UltraFeedback (with its accuracy on held-out pairs); DPO training from my SFT model; *optional:* PPO with a simple, cheap reward.

**Done when:** a larger open model, used as judge, prefers my DPO model's answers over my SFT model's; plots of the reward margins (how much more the model favors preferred answers over rejected ones) and of the distance to the reference model.

---

### Chapter 15 — RL for reasoning: RLVR and GRPO (≈4 weeks)

**Why:** since 2024–2025, the biggest gains in maths and code have come from reinforcement learning with rewards that are checked automatically (is the final answer right? do the tests pass?). This is how "reasoning models" such as DeepSeek-R1 were trained.

**Questions it answers**
- What is chain-of-thought, and why does spending more computation at answer time help?
- How does RL with verifiable rewards work, and why is it harder to "hack" than a learned reward model?
- How does GRPO simplify PPO?
- What can and cannot be reproduced at my scale?

**Concepts introduced:** **chain-of-thought** (writing intermediate steps before the answer); **test-time compute**: self-consistency (majority vote over several answers), best-of-N with a checker; **verifiable rewards (RLVR)**; **GRPO** (Group Relative Policy Optimization: sample several answers per question and compare each to the group average, which removes the need for PPO's learned value estimate); **pass@k** (probability that at least one of k attempts is correct) and how RL turns pass@k into pass@1; the recipes of DeepSeek-R1-Zero and DeepSeek-R1 (DeepSeek's 2025 reasoning models); known flaws and fixes (DAPO and Dr. GRPO, two published corrections to GRPO); the open question of whether RL creates new reasoning abilities or only makes existing ones more reliable (base models can win when many attempts are allowed); distilling reasoning into smaller models.

**Sources**
- Wei et al. 2022, *Chain-of-Thought Prompting*: https://arxiv.org/abs/2201.11903
- Wang et al. 2022, *Self-Consistency*: https://arxiv.org/abs/2203.11171
- Shao et al. 2024, *DeepSeekMath* (introduces GRPO): https://arxiv.org/abs/2402.03300
- Guo et al. 2025, *DeepSeek-R1 incentivizes reasoning in LLMs through reinforcement learning*, Nature 645: https://www.nature.com/articles/s41586-025-09422-z
- Lambert et al. 2024, *Tülu 3* (names and describes RLVR): https://arxiv.org/abs/2411.15124
- Yu et al. 2025, *DAPO*: https://arxiv.org/abs/2503.14476
- Liu et al. 2025, *Understanding R1-Zero-Like Training*: https://arxiv.org/abs/2503.20783
- Yue et al. 2025, *Does Reinforcement Learning Really Incentivize Reasoning Capacity in LLMs Beyond the Base Model?*: https://arxiv.org/abs/2504.13837
- Extra: Stanford CS336 (2026), lecture 16, *Post-training: RLVR*: https://www.youtube.com/watch?v=dIFAi87Ws4E
- Sebastian Raschka, *Build a Reasoning Model (From Scratch)* (2026): https://sebastianraschka.com/reasoning-from-scratch/

**Exercises:** GRPO on a toy task with a tiny model; pass@k measurement code.

**Project milestone, two tracks:** (a) my own model on synthetic tasks whose answers are checkable (multi-digit arithmetic, Countdown-style number puzzles: reach a target number by combining given numbers with arithmetic), with difficulty set so that it sometimes succeeds; (b) GRPO with LoRA on a public 0.5–1.5B model (Qwen or SmolLM2) on a subset of GSM8K.

**Done when:** accuracy at first attempt rises during RL; pass@k compared before and after, including at large k; plots of answer length over training; at least one case of reward hacking found and explained.

---

### Chapter 16 — Inference and efficiency (≈7 weeks, modular)

**Why:** for widely used models, serving costs far more over their lifetime than training. This chapter covers how text generation is made fast and cheap. Each module is independent and comes with its own benchmark (speed, memory, quality).

**Questions it answers**
- Why is generating text slow, and what limits it?
- How do the different sampling methods change the output?
- How can a model be made smaller without losing much quality?
- How can a small model speed up a large one without changing its output?
- How do mixture-of-experts models and long-context techniques work?

**Concepts introduced**
- *Generation cost:* prefill (processing the prompt) vs decode (one token at a time); the **KV cache** (storing keys and values of past tokens instead of recomputing them); why decoding is limited by memory bandwidth, not by computation; batching requests; the memory savings of grouped-query attention, measured.
- *Sampling in depth:* greedy (always the most likely token), temperature, top-k, top-p or nucleus (sampling among the most likely tokens whose probabilities add up to p), min-p (discarding tokens much less likely than the best one), repetition penalties.
- *Quantization:* storing weights with fewer bits (8-bit, 4-bit); error analysis and outliers (rare very large values that resist compression); ideas behind GPTQ and AWQ (two widely used 4-bit quantization methods).
- *Speculative decoding:* a small "draft" model proposes tokens, the large model checks them in one pass; the acceptance rule and the proof that the output distribution is unchanged.
- *Distillation:* training a small "student" model to match a large "teacher" model's probabilities.
- *Mixture of experts (MoE):* several MLPs ("experts") with a router choosing a few per token; load balancing (keeping all experts used); router collapse (the router sending everything to the same few experts).
- *Long context:* extending RoPE to longer contexts than seen in training (position interpolation, NTK scaling — named after the "neural tangent kernel" theory that motivated it — and YaRN: three methods for stretching positions); passkey retrieval tests (hiding a number in a long text and asking the model to find it).
- *Conversations longer than the context window:* what the program around the model can do: return an error, cut off the oldest tokens, or use **compaction** (replacing the oldest part of the conversation by a shorter summary, usually written by a language model); what each choice loses.
- *Serving systems:* overview of vLLM (with PagedAttention, its memory management for the KV cache) and llama.cpp, two programs widely used to run models in practice.

**Sources**
- Leviathan et al. 2023, *Fast Inference from Transformers via Speculative Decoding*: https://arxiv.org/abs/2211.17192; Chen et al. 2023, *Accelerating LLM Decoding with Speculative Sampling*: https://arxiv.org/abs/2302.01318
- Holtzman et al. 2019, *The Curious Case of Neural Text Degeneration* (top-p): https://arxiv.org/abs/1904.09751
- Hinton et al. 2015, *Distilling the Knowledge in a Neural Network*: https://arxiv.org/abs/1503.02531
- Dettmers et al. 2022, *LLM.int8()*: https://arxiv.org/abs/2208.07339; Frantar et al. 2022, *GPTQ*: https://arxiv.org/abs/2210.17323; Lin et al. 2023, *AWQ*: https://arxiv.org/abs/2306.00978
- Shazeer et al. 2017, *Outrageously Large Neural Networks* (MoE): https://arxiv.org/abs/1701.06538; Fedus et al. 2021, *Switch Transformers*: https://arxiv.org/abs/2101.03961; DeepSeek-V2 https://arxiv.org/abs/2405.04434 and V3 https://arxiv.org/abs/2412.19437 reports
- Peng et al. 2023, *YaRN*: https://arxiv.org/abs/2309.00071
- Optional, on training with short windows first, then longer ones: Xiong et al. 2023, *Effective Long-Context Scaling of Foundation Models*: https://arxiv.org/abs/2309.16039; Llama 3 report, section 3.4.2: https://arxiv.org/abs/2407.21783
- Anthropic, *Compaction overview* (documentation): https://platform.claude.com/docs/en/build-with-claude/compaction
- Kwon et al. 2023, *vLLM / PagedAttention*: https://arxiv.org/abs/2309.06180; llama.cpp: https://github.com/ggml-org/llama.cpp
- Stanford CS336 (2026), lecture 10, *Inference*: https://www.youtube.com/watch?v=EfM546A79aM
- Extra: Stanford CS336 (2026), lecture 4, *Attention alternatives and mixture of experts*: https://www.youtube.com/watch?v=cKSwj_qZ8Jg; guest lecture by Dan Fu, *serving models (inference)*: https://www.youtube.com/watch?v=9EEm4iMAF5s

**Project milestone:** an inference engine for my model: sampling methods, KV cache, 8-bit and 4-bit quantization, speculative decoding (a 10–30M draft model for the 124M model), and separately a distilled 30M student, a small MoE variant, and a context extension from 1024 to 4096 tokens.

**Done when:** each module has a benchmark table (tokens per second, memory, quality change), and the speculative-decoding proof is written in my notes.

---

### Chapter 17 — Optional extensions

- **GPU programming:** writing a fused softmax and a FlashAttention forward pass in Triton (a language for GPU kernels), to see why computing attention block by block ("tiling") gives exactly the same result. Sources: Dao 2023, *FlashAttention-2* https://arxiv.org/abs/2307.08691; Triton tutorials https://triton-lang.org/main/getting-started/tutorials/index.html; Stanford CS336 Assignment 2 and lecture 6 (extra), *Kernels, Triton, XLA*: https://www.youtube.com/watch?v=xnDHaNUvHBg
- **Training on many GPUs:** data parallelism (each GPU processes different data), sharded optimizer states (ZeRO/FSDP: splitting optimizer memory across GPUs), tensor and pipeline parallelism (splitting each layer, or the sequence of layers, across GPUs) — concepts and accounting. Source: Hugging Face, *The Ultra-Scale Playbook*: https://huggingface.co/spaces/nanotron/ultrascale-playbook; Stanford CS336 (2026), lectures 7 and 8 (extra), *Parallelism*: https://www.youtube.com/watch?v=SzpOcwdIL0Y and https://www.youtube.com/watch?v=6-cXp-aOmdg
- **Interpretability:** looking inside small models; induction heads (attention patterns that find an earlier occurrence of the current token and copy what followed it). Sources: Elhage et al. 2021 (above); Olsson et al. 2022, *In-context Learning and Induction Heads*: https://transformer-circuits.pub/2022/in-context-learning-and-induction-heads/index.html
- **Image and video generation** (outside language models): how diffusion models turn text into images. Source: 3Blue1Brown, *But how do AI images and videos actually work?* (guest video by Welch Labs): https://www.3blue1brown.com/lessons/diffusion-models; Stanford CS336 (2026), lecture 17 (extra), *Alignment, multimodality* (models handling images as well as text): https://www.youtube.com/watch?v=26FtD08ZpOU
- **Capstone:** one rented run of Karpathy's nanochat (the closest public equivalent to this whole project), compared with my pipeline: https://github.com/karpathy/nanochat

---

## 5. Engineering practices (project folder)

These are introduced progressively; each chapter's primer says which ones start applying.

1. **Gradient verification as tests** (from Ch. 1): every hand-written gradient checked against finite differences; later, the PyTorch model checked against the NumPy reference. Run automatically with pytest (Python's standard testing tool).
2. **Reference tests** (Ch. 4–8): my tokenizer vs `tiktoken`; my GPT-2 with OpenAI's weights vs the reference implementation; my evaluation harness vs `lm-evaluation-harness`.
3. **Smoke tests before every long run** (Ch. 3, 6): the "overfit one batch" test, and a 2-minute run of a tiny configuration through the full code path.
4. **Reproducibility** (Ch. 6–7): fixed random seeds; random-number state saved with checkpoints; each run records the code version (git commit), settings, library versions and list of data files; runs can be resumed.
5. **Experiment tracking** (Ch. 7): a tool such as TensorBoard, MLflow or Weights & Biases; always record loss, gradient size, learning rate, speed, memory use and generated samples.
6. **Ablation discipline** (Ch. 10): one change at a time, at least two seeds, comparisons at equal tokens and equal compute, expected effect written down before running.
7. **Clean architecture** (throughout): model mathematics as pure functions; side effects confined to training and data code; typed configuration objects; no global state; model code independent from training code, so inference, quantization and distillation reuse it unchanged.
8. **Environment:** Python project managed with `uv` (a tool managing Python versions and libraries: https://docs.astral.sh/uv/), with pinned versions of PyTorch and CUDA (NVIDIA's GPU software layer).

Suggested layout of `project/src/slm/` (it grows chapter by chapter): `tokenizer/` (Ch. 4), `model/` and `train/` (Ch. 6), `data/` (Ch. 7, 11), `eval/` (Ch. 8), `optim/` (Ch. 6, 10), `post/` for SFT, reward models, DPO and GRPO (Ch. 12–15), `infer/` (Ch. 16).

---

## Appendix A — Planning figures for my hardware

*Readable after Chapter 6. All throughput and duration figures are estimates from other GPUs and specifications, to be replaced by my own measurements in Chapter 6.*

**RTX 3080 capabilities (Ampere architecture)**
- Peak speed (12 GB model): about 61 trillion operations/s for bf16/fp16 matrix products with fp32 accumulation (the mode used for training), 30.6 trillion in TF32 or plain fp32. Real training reaches roughly 35–70% of peak: plan with about 25 trillion/s, i.e. about $2\times10^{18}$ operations per day.
- Supports bf16 and TF32. On Linux or WSL2, PyTorch's `scaled_dot_product_attention` includes a FlashAttention-2 kernel, so no separate `flash-attn` install is needed. On native Windows, check it (`torch.backends.cuda.flash_sdp_enabled()` plus a test call), since Windows builds have often lacked it; `torch.compile` on Windows needs the community `triton-windows` package. FlashAttention-3 only runs on newer data-center GPUs.

**Memory (12 GB)**

| Model size | Parameters + gradients + AdamW state | On 12 GB |
|---|---|---|
| 124M | ≈ 2 GB | comfortable |
| 350M | ≈ 5.6 GB | feasible with smaller batches and/or activation checkpointing |
| 500M and more | — | needs 8-bit optimizer states; full pretraining not sensible on this card |
| 1–1.5B | — | fine-tuning only, with LoRA |

Activations dominate at larger batch sizes: for the 124M model with 1024-token sequences, expect 8–16 sequences per step, and gradient accumulation to reach about 0.5M tokens per optimizer step.

**Disk:** FineWeb-Edu `sample-10BT` is about 28 GB to download and about 20 GB once tokenized (2 bytes per token, which requires a vocabulary of at most 65,536 tokens), plus checkpoints and Common Crawl files: plan for 100 GB or more.

**Throughput references for the 124M model** (measured by others, bf16)

| GPU | Tokens/s |
|---|---|
| A100 (data-center GPU, llm.c) | ≈ 178,000 |
| RTX 4090 | ≈ 118,000–144,000 |
| RTX 4080 Super (llm.c community report) | ≈ 63,000 |
| RTX 3090 | ≈ 66,000 |
| **RTX 3080 12 GB (my estimate)** | **≈ 30,000–40,000** |

Cross-check: at 25 trillion operations/s and about 8.6×10⁸ operations per token (6 × parameters, plus attention), the estimate is about 29,000 tokens/s. Hence about 17–24 hours for 2.5 billion tokens, and 3–4 days for 10 billion.

**Scale ladder**

| Run | Chapter | Parameters | Context (tokens) | Training tokens | Data | Duration (est.) |
|---|---|---|---|---|---|---|
| NumPy Transformer | 5 | 0.1–1M | 64–128 characters | 1–10M characters | TinyShakespeare / names | hours (CPU) |
| TinyStories models | 7 | 1–30M | 256–512 | 0.3–1B | TinyStories | 1–4 h each |
| Ablation models | 10–11 | 20–50M | 512–1024 | 0.5–1B | FineWeb-Edu | 1–3 h each |
| Scaling-law study | 10 | 1–60M, ~15 runs | 512 | fixed compute budgets | FineWeb-Edu | 1–2 days total |
| **Flagship base model** | 9–10 | **≈124M** | 1024 | 2.5–10B | FineWeb-Edu | ≈1–4 days |
| Stretch | — | ≈350M | 1024 | ≈7B | FineWeb-Edu | ≈7 days (consider cloud) |
| Post-training | 12–15 | my 124M; LoRA on 0.5–1.5B public models | 1024–2048 | 10–200M | see Appendix B | hours each |

**Reference points**
- Chinchilla rule: about 20 tokens per parameter. Production small models go far beyond: SmolLM2-135M saw 2 trillion tokens; Llama 3 8B saw 15 trillion. My budget allows 20–80 tokens per parameter: enough to observe the regime, not to exploit it.
- The original (October 2025) nanochat model by Karpathy (561M parameters, about 5 times the compute of my 10-billion-token run and 20 times that of my 2.5-billion-token run) reached only 31.5% on MMLU and 4.6% on GSM8K after SFT; later versions do better (see the leaderboard in the nanochat README). Strong knowledge and reasoning are out of reach at my scale (Appendix C).

---

## Appendix B — Datasets

| Stage | Dataset | Size / note |
|---|---|---|
| NumPy models (Ch. 3, 5) | TinyShakespeare (https://raw.githubusercontent.com/karpathy/char-rnn/master/data/tinyshakespeare/input.txt); makemore names (https://github.com/karpathy/makemore) | tiny |
| First pretraining (Ch. 7) | TinyStories: https://huggingface.co/datasets/roneneldan/TinyStories | ≈2 GB of text |
| Main pretraining (Ch. 9–10) | FineWeb-Edu `sample-10BT`, a 10-billion-token sample (and `sample-100BT`, 100 billion): https://huggingface.co/datasets/HuggingFaceFW/fineweb-edu | ≈10B tokens, ≈28 GB download |
| Alternative | FineWeb `sample-10BT`: https://huggingface.co/datasets/HuggingFaceFW/fineweb | ≈28 GB |
| French (optional) | FineWeb-2 `fra_Latn`: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | take a 1–2B-token slice |
| Raw web data (Ch. 11) | Common Crawl WARC/WET files: https://commoncrawl.org/ | a handful of files |
| Mid-training (Ch. 11–12) | FineMath, Stack-Edu (subsets): https://huggingface.co/datasets/HuggingFaceTB/finemath, https://huggingface.co/datasets/HuggingFaceTB/stack-edu | subsets |
| SFT (Ch. 12) | smol-smoltalk: https://huggingface.co/datasets/HuggingFaceTB/smol-smoltalk; SmolTalk: https://huggingface.co/datasets/HuggingFaceTB/smoltalk | use 50–200k examples |
| Preferences (Ch. 14) | UltraFeedback binarized: https://huggingface.co/datasets/HuggingFaceH4/ultrafeedback_binarized | |
| Verifiable RL (Ch. 15) | GSM8K: https://huggingface.co/datasets/openai/gsm8k; self-generated arithmetic and puzzles | unlimited synthetic data |
| Evaluation (Ch. 8) | HellaSwag, ARC, PIQA, WinoGrande, MMLU, via my harness and lm-evaluation-harness | MMLU near chance at my scale |

---

## Appendix C — What cannot be replicated at this scale

*Readable after Chapter 15.*

| Frontier phenomenon | Why out of reach | Small-scale proxy that still teaches the concept |
|---|---|---|
| Broad world knowledge, exam-level competence (MMLU) | Knowledge grows with parameters × data | Knowledge-acquisition curves on a narrow or synthetic fact corpus |
| "Emergent" abilities | Appear at 10⁹–10¹¹ parameters, partly depending on how they are measured | Induction heads in 2-layer models; TinyStories capability progression; plots showing how the choice of metric creates or removes apparent emergence (Schaeffer et al. 2023, https://arxiv.org/abs/2304.15004; Wei et al. 2022, https://arxiv.org/abs/2206.07682) |
| Long chain-of-thought reasoning from RL (R1-style) | Needs a strong base model that already sometimes succeeds | GRPO on synthetic tasks; GRPO with LoRA on a 0.5–1.5B public model |
| Heavily over-trained small models | About 15,000 tokens per parameter for SmolLM2-135M, 200–700× my ratio | One run to ~80 tokens per parameter, observing continued improvement |
| Very long context (128k+ tokens) | Memory and compute | Context extension 1k → 4k with passkey retrieval |
| Large mixture-of-experts models, multi-GPU training | Single GPU | Tiny MoE; parallelism accounting; optional short cloud rental |
| Proprietary human-feedback data and reward models | Not public | UltraFeedback with my own reward model; Tülu 3 and SmolLM recipes |

Every mechanism of the modern pipeline has a public version I can implement and measure. What is lost is capability that only appears at scale, which can still be studied through scaling curves.

---

## Appendix D — General references

Sources to be covered completely, item by item with their chapters, are in `plan/sources.md`.

**Courses and videos**
- Andrej Karpathy, *Neural Networks: Zero to Hero*: https://karpathy.ai/zero-to-hero.html
- Stanford CS336, *Language Modeling from Scratch* (most rigorous public curriculum; assignment handouts used as specifications): https://cs336.stanford.edu/
- 3Blue1Brown, *Neural networks*: https://www.3blue1brown.com/topics/neural-networks

**Books**
- Simon Prince, *Understanding Deep Learning* (2023): https://udlbook.github.io/udlbook/
- Christopher Bishop & Hugh Bishop, *Deep Learning: Foundations and Concepts* (2024): https://www.bishopbook.com/
- Goodfellow, Bengio & Courville, *Deep Learning* (2016): https://www.deeplearningbook.org/
- Jurafsky & Martin, *Speech and Language Processing* (3rd ed. draft): https://web.stanford.edu/~jurafsky/slp3/
- Sebastian Raschka, *Build a Large Language Model (From Scratch)* (2024): https://www.manning.com/books/build-a-large-language-model-from-scratch
- Sebastian Raschka, *Build a Reasoning Model (From Scratch)* (2026): https://sebastianraschka.com/reasoning-from-scratch/
- Sutton & Barto, *Reinforcement Learning: An Introduction* (2nd ed.): http://incompleteideas.net/book/the-book-2nd.html
- Nathan Lambert, *RLHF Book*: https://rlhfbook.com/
- David MacKay, *Information Theory, Inference, and Learning Algorithms*: http://www.inference.phy.cam.ac.uk/mackay/itila/

**Practitioner guides**
- Hugging Face, *The Smol Training Playbook* (2025): https://huggingfacetb-smol-training-playbook.hf.space/
- Hugging Face, *The Ultra-Scale Playbook*: https://huggingface.co/spaces/nanotron/ultrascale-playbook
- Google DeepMind, *How to Scale Your Model*: https://jax-ml.github.io/scaling-book/

**Reference code (read after building my own version)**
- nanoGPT: https://github.com/karpathy/nanoGPT
- build-nanogpt: https://github.com/karpathy/build-nanogpt
- llm.c: https://github.com/karpathy/llm.c
- nanochat: https://github.com/karpathy/nanochat
- modded-nanogpt: https://github.com/KellerJordan/modded-nanogpt
- LLMs-from-scratch (Raschka): https://github.com/rasbt/LLMs-from-scratch

*All links checked on 2026-12-29.*

---

## Deferred decisions

Decisions deliberately left for later, because they need knowledge from earlier chapters. Each one is taken at the start of the chapter indicated, as part of its primer.

| Decision | When | Why later |
|---|---|---|
| Operating system for GPU work: Windows, Windows with WSL2 (Microsoft's built-in Linux environment), or Linux. Chapters 0–5 run on Windows as is. | Start of Ch. 6 | Some tools used from Ch. 6 (PyTorch's compiler, Triton in Ch. 17) work best on Linux; the trade-offs only make sense once Ch. 6's concepts are known. Main criterion: whether FlashAttention and `torch.compile` work on native Windows. |
| Experiment-tracking tool (TensorBoard, MLflow, Weights & Biases) | Start of Ch. 7 | Requires knowing what a training run logs. |
| Tokenizer and vocabulary size of the flagship model (GPT-2's 50,257 tokens or my own) | Start of Ch. 9 | Depends on Ch. 4 compression results and on the comparisons needed in Ch. 8–9. |
| Optional French tracks (bilingual tokenizer, French data pipeline) | Ch. 4 and Ch. 11 | Depends on time and interest at that point. |
| Optional extensions and cloud capstone | Ch. 17 | Depends on what remains interesting after Ch. 16. |

---

## Postponed content

Content moved from one chapter to a later one. An item is added here **and** to its destination chapter as soon as it is postponed. This table is read when a chapter's primer is written, and checked when a chapter closes. Status: open, or done.

| Item | Postponed from | To | Why | Status |
|---|---|---|---|---|
| 3Blue1Brown, *Backpropagation, intuitively* (https://www.3blue1brown.com/lessons/backpropagation) and *Backpropagation calculus* (https://www.3blue1brown.com/lessons/backpropagation-calculus) | 0.2 | Ch. 2 | Explains how gradients are computed; Chapter 0 only needs the idea that training lowers the loss | open |
| 3Blue1Brown, *Analyzing our neural network* (https://www.3blue1brown.com/lessons/neural-network-analysis) | 0.2 | Ch. 2 | Looks inside a trained network; more useful after training one | open |
| 3Blue1Brown, *Transformers, the tech behind LLMs* (https://www.3blue1brown.com/lessons/gpt), *Attention in transformers* (https://www.3blue1brown.com/lessons/attention), *How might LLMs store facts* (https://www.3blue1brown.com/lessons/mlp) | 0.2 | Ch. 5 | Explains the inside of the Transformer, which Chapter 5 builds | open |
| Karpathy, *Intro to Large Language Models*, 27:43–59:48: tools, future directions, security (https://www.youtube.com/watch?v=zjkBMFhNj_g) | 0.6 | Ch. 12 | Not a stage of the pipeline; tool use is introduced in Chapter 12 | open |
| Dubois, *Building Large Language Models*, everything except 19:06–28:33 (https://www.youtube.com/watch?v=9vM4p9NN0Ts); time ranges in `plan/sources.md` | 0.6 | Ch. 3, 4, 6, 10, 11, 12, 14 | Each part assumes knowledge from its chapter | open |

---

## Changes to this roadmap

Newest first. Every change to this file is listed here, with its reason.

| Date | Change | Reason |
|---|---|---|
| 2026-12-30 | Section 2: the textbook also has parts on maths and software, without notes, and its chapters start at 1 | A reader may lack what I already know, such as the notation of functions; I accept a longer book |
| 2026-12-30 | Section 2: new folder `textbook/`, written after the check of each subchapter; `notes/` are study notes; licences chosen | I want a real book, entirely in my own words; the notes contain text written by Claude. The time to write it is not in the estimates of the chapters |
| 2026-12-30 | Chapters 10 and 16: four sources on the length of the training windows, optional (Sun et al. 2021, Pouransari et al. 2024, Xiong et al. 2023, and a section of the Llama 3 report) | I asked in 0.1c how this length is chosen; the roadmap covered its cost, but not its effect on training time and quality |
| 2026-12-30 | Chapter 16: conversations longer than the context window, with compaction, and one source | It came up in 0.1c, question 8; no chapter covered it |
| 2026-12-30 | Section 2: a notes file for the whole chapter, named like its folder (`00-orientation.md`) | I keep an overview of the chapter next to the notes of its subchapters |
| 2026-12-30 | Section 2, "Study and notes": Claude adds the glossary entries and references, when reviewing a unit | So that it agrees with the new `/review-unit` skill |
| 2026-12-30 | Chapter 10: Tao et al. 2024 (scaling laws with vocabulary size) added, optional | I asked in 0.1b how a vocabulary size is chosen; no source in the roadmap covered it |
| 2026-12-29 | `notes/references.bib` (BibTeX) replaced by `notes/references.md`; notes link directly to their sources instead of citing keys | Markdown cannot link to a BibTeX entry, and I read my notes directly in Markdown |
| 2026-12-29 | Stanford CS336 (2026): all 18 recorded lectures have a chapter. The 11 that had none are added as "extra" to Chapters 4, 8, 10, 14, 15, 16 and 17 (≈15 h more) | Same as below; the extras are not needed for "Done when" |
| 2026-12-29 | Every video is watched entirely: the rest of the Dubois lecture spread over Chapters 3, 4, 6, 10, 11, 12 and 14; videos and lessons of `plan/sources.md` no longer optional; seconds left out of Karpathy's *Intro* talk included | I want no gap, neither in the list of videos nor in their running time |
| 2026-12-29 | Karpathy's *Zero to Hero* added to `plan/sources.md`; its lecture 6 (WaveNet) added to Chapter 3, optional | I want the whole course covered; this lecture was in no chapter |
| 2026-12-29 | New file `plan/sources.md`; five 3Blue1Brown lessons added to Chapters 1 (two), 3, 5 and 17 | I want every lesson of the series on neural networks and LLMs covered; these five were in no chapter |
| 2026-12-29 | Section 2: chapters are divided into subchapters, with a naming rule for primers and notes | Chapters are too large for one session |
| 2026-12-29 | Chapter 0: list of its seven subchapters | Same |
| 2026-12-29 | Chapter 0: short explorations without code, instead of no exercises | Predicting and observing helps understanding, and needs no programming |
| 2026-12-29 | Chapter 0: three sources and two tools added | The original sources say nothing or little about mid-training, inference efficiency and evaluation, which "Done when" requires |
| 2026-12-29 | Six 3Blue1Brown lessons moved to Chapters 2 and 5; part of Karpathy's *Intro* talk moved to Chapter 12 | See "Postponed content" |
| 2026-12-29 | New tables: "Postponed content" and "Changes to this roadmap" | So that nothing postponed or changed is forgotten |
