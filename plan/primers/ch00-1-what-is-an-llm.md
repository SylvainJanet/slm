# Primer 0.1: What is an LLM?

**Goal:** explain precisely what goes into a language model, what comes out, and how text is generated from it. The inside of the model stays a black box until 0.2.

**Time:** about 3 hours. **Prerequisites:** none, beyond knowing what a probability distribution is.

---

## 1. The idea in one paragraph

A language model is a function. Its input is the beginning of a text, cut into pieces called tokens. Its output is a probability for every possible next token. To write text, a program picks one token according to these probabilities, adds it to the input, and calls the function again. Everything a chat assistant writes is produced this way, one token at a time.

---

## 2. Terms

| Term | Rough meaning | Taught in |
|---|---|---|
| **Language model** | A function that gives a probability for each possible next token, given the preceding ones | Ch. 3 |
| **LLM** | Large language model: a language model with very many parameters, trained on a very large amount of text. There is no exact threshold | Ch. 5–9 |
| **Token** | A piece of text: a word, part of a word, a character or punctuation. The model receives its number, not its letters | Ch. 4 |
| **Vocabulary** | The fixed, finite set of all tokens a model knows. For example, 50,257 for GPT-2 [1] and 100,277 for GPT-4 [2, at 11:48] | Ch. 4 |
| **Prompt** | The text given to the model, which it continues or answers | Ch. 12 |
| **Context window** | The maximum number of tokens the model can take into account at once. For GPT-2: 1,024 [2, at 32:06]. DD calls it "context length" | Ch. 5 |
| **Parameter**, or weight | One of the adjustable numbers inside the function. They are fixed when the model is used | Ch. 2 |
| **Model size** | The number of parameters: 124M = 124 million (the smallest GPT-2 [1]), 8B = 8 billion | Ch. 5 |
| **Inference** | Using a finished model to generate text. The opposite is **training**, which sets the parameters (0.2) | Ch. 16 |
| **Sampling** | Drawing the next token at random according to the probabilities, instead of always taking the most likely one | Ch. 1, 3 |

---

## 3. Units

### 0.1a: overview videos (≈30 min)

1. 3Blue1Brown, [*Large Language Models explained briefly*](https://www.3blue1brown.com/lessons/mini-llm) (8 min). Watch it all once. It also shows training, RLHF, GPUs and attention: let these pass, they come back later.
2. Karpathy, [*Intro to Large Language Models*, 0:00–4:17](https://www.youtube.com/watch?v=zjkBMFhNj_g). It shows that a model is concretely two files. Stop there: the rest of the talk comes in 0.3, 0.4, 0.6 and Chapter 12 (time ranges in [`plan/sources.md`](../sources.md)).

**Result:** answers to questions 1 to 3 (section 6), one or two sentences each.

### 0.1b: tokens (≈25 min)

Karpathy, [*Deep Dive into LLMs like ChatGPT*, 7:47–14:27](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=467s). He goes from characters to bytes to tokens. How the vocabulary is built (the "byte pair encoding" algorithm) is the subject of Chapter 4: only retain that it is built from data, by merging frequent pieces.

**Result:** answers to questions 4 and 5.

### 0.1c: probabilities and generation (≈30 min)

1. Same video, [14:27–20:11](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=867s): the input and output of the network. He also starts explaining training, which is 0.2.
2. Skip 20:11–26:01, the inside of the network: it is in 0.2.
3. Same video, [26:01–31:09](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=1561s): inference.

**Result:** answers to questions 6 to 9.

### 0.1d: explore (≈40 min)

See section 4.

**Result:** your predictions and observations, in the notes file.

### 0.1e: write the notes (≈40 min)

- `notes/00-orientation/01-what-is-an-llm.md`: your explanation of the subject, in your own words, for someone who knows nothing about it. One page is enough. Include the exploration results.
- `notes/glossary.md`: written during the reviews of the units. Check that each term in section 2 is there, and that you could define it yourself.
- `notes/references.md`: also written during the reviews. Check that each source used is there. Details are in section 6 of [the chapter primer](ch00.md).

Write from memory first, then check against the sources.

### 0.1f: check (≈20 min)

Command: `/review-unit 0.1f`. Your notes are reviewed, then you are quizzed one question at a time. Then report your hours, and tell me which questions to park for later chapters.

---

## 4. Explorations

For each one, **write your prediction before looking.** A wrong prediction is the useful part.

### A. How is text cut?

Open [Tiktokenizer](https://tiktokenizer.vercel.app/) and choose **`cl100k_base`** in the menu at the top right. This is the plain tokenizer with nothing added around your text. The default choice, `gpt-4o`, adds the markers of a chat conversation, which come in 0.4.

Predict the number of tokens, and where the cuts are, for:

1. `The children are playing in the garden.`
2. `strawberry`, then `Strawberry`, then ` strawberry` with a space before it. Are they the same tokens? Compare the numbers.
3. `1234567`
4. `antidisestablishmentarianism`
5. A paragraph of about 100 words in English, then its translation into French. Which needs more tokens?

Then: how would you explain to someone that a model may struggle to count the letters of a word?

### B. What comes next?

Open [Transformer Explainer](https://poloclub.github.io/transformer-explainer/). It runs the smallest GPT-2 (124M) in your browser. The first visit downloads about 600 MB; wait until the message about the download disappears. Ignore the diagram in the middle (Chapter 5) and look only at the **Probabilities** column on the right. Use a wide window, or it may be out of view.

**Settings first:** Temperature `1`, Sampling `Top-p`, and `p=1`. The other settings change the probabilities before drawing: with the default (`Top-k`, `k=5`), all tokens but five show 0%.

Predict the most likely next tokens and roughly how probable the first one is, then click Generate:

1. `Once upon a`
2. `The capital of France is`
3. `I went to the`

Then, for one of them:

4. Put the same text back and click Generate several times. What changes, and what does not?
5. Keep clicking Generate about ten times without resetting. Does the text stay sensible?

**Limits of this tool.** It keeps only the 50 most likely tokens out of 50,257 and rescales them to add up to 100% [3]. The real probabilities are therefore lower than those shown. The order is right.

---

## 5. Common mistakes

- **"The model outputs a word."** It outputs a probability for every token of the vocabulary. A separate step, outside the model, picks one.
- **"A token is a word."** Often, but not always. And ` garden` with its space is not the same token as `garden`.
- **"The model looks up its answer in the texts it was trained on."** When it is used, only its parameters and the prompt are available.
- **"The model learns from my conversation."** Its parameters do not change during inference. It only sees the earlier messages because they are still in its context window.
- **"The most likely token is always chosen."** Usually it is drawn at random, so the same prompt can give different answers.
- **Confusing two GPT-2 models.** DD discusses the largest one, with about 1.5 billion parameters. The exploration uses the smallest, with 124 million.

---

## 6. Questions

You should be able to answer these without notes at the end.

1. What are the input and the output of a language model? State it as a mathematical function.
2. If the model only predicts the next token, how does it write a whole page?
3. What are the two files that make up a model? If each parameter takes 2 bytes, how large is the parameter file of an 8B model?
4. Why not give the model whole words, or single characters? One drawback of each.
5. What does the model actually receive when you type `Hello`?
6. For a vocabulary of 50,257 tokens, how many numbers does the model return for the next token, and what do they add up to?
7. Why can the same prompt give two different answers?
8. What happens to the beginning of a conversation longer than the context window?
9. What changes in the model between the first and the last token it generates? What stays the same?

---

## 7. Sources

1. GPT-2 model card, Hugging Face: https://huggingface.co/openai-community/gpt2
2. Andrej Karpathy, *Deep Dive into LLMs like ChatGPT* (2025): https://www.youtube.com/watch?v=7xTGNNLPyMI
3. Transformer Explainer, source code, file `src/utils/data.ts`: https://github.com/poloclub/transformer-explainer/blob/main/src/utils/data.ts
