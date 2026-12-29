# 0.1 What is an LLM? (Time: 1h35)

**Goal:** explain precisely what goes into a language model, what comes out, and how text is generated from it. The inside of the model stays a black box until 0.2.

**Prerequisites:** none, beyond knowing what a probability distribution is.

## 0.1.1 The idea in one paragraph

A language model is a function. Its input is the beginning of a text, cut into pieces called tokens. Its output is a probability for every possible next token. To write text, a program picks one token according to these probabilities, adds it to the input, and calls the function again. Everything a chat assistant writes is produced this way, one token at a time.

## 0.1.2 Overview

### 0.1.2.1 From predicting to chatting

Source: 3Blue1Brown, [*Large Language Models explained briefly*](https://www.3blue1brown.com/lessons/mini-llm). The video says "word" where the precise term is "token".

**A chatbot completes a script.** The program prepares a text describing a dialogue between a user and an AI assistant, and inserts the user's message. The model then predicts, token after token, what the assistant would say next.

**The model is deterministic, the answer is not.** The same input always gives the same probabilities. But the next token is usually drawn at random from them, sometimes a less likely one, because the text then sounds more natural. So the same prompt can give different answers.

**The parameters determine everything.** The model's behaviour depends on up to hundreds of billions of numbers, its parameters. Nobody sets them by hand: they start at random, and training adjusts them little by little so that the true next token of real texts becomes more probable (0.2).

**The scale is enormous.** Reading the training text of GPT-3 without stopping would take a person more than 2,600 years. At one billion operations per second, training the largest models would take well over 100 million years. This is only feasible on GPUs, chips that do many operations in parallel (0.2).

**There are two stages of training.** Pretraining teaches the model to continue any text (0.3). That does not make it a good assistant, so it is trained further, in particular using human judgments of its answers: this is RLHF (0.5).

**Inside: the transformer.** Most of today's LLMs use this design, published by Google researchers in 2017. Each token becomes a list of numbers, and all the tokens are processed in parallel. Two operations alternate (Chapter 5):

- *attention* lets the lists influence each other, so that "bank" can take the meaning of "riverbank" from its context;
- a *feed-forward network* gives the model more capacity to store what it learned about language.

**We know how it is built, not why it answers what it does.** People design the structure, but the behaviour emerges from the values of the parameters, which are very hard to interpret.

### 0.1.2.2 A model is two files

Source: Karpathy, [*Intro to Large Language Models*, 0:20–4:17](https://www.youtube.com/watch?v=zjkBMFhNj_g&t=20s). The talk dates from November 2023, so its rankings of models are out of date.

The example is Llama 2 70B: version 2 of Meta's Llama models, with 70 billion parameters.

1. **The parameters.** Each one is stored on 2 bytes (a format called float16, Chapter 1), so the file takes 70 × 10⁹ × 2 bytes = 140 GB.
2. **The code that runs the model.** About 500 lines of C are enough, with no other dependency.

These two files are all that is needed to generate text: no internet connection, and no access to the training texts. A laptop can run a small model; the one in the demonstration has 7 billion parameters, and the 70B would be about 10 times slower.

Llama 2 has **open weights**: its parameter file is published, so anyone can run it. The models behind ChatGPT, in the talk's example, could only be used through a web interface.

The code is short and fully understood. The difficulty is in obtaining good parameters, which takes far more computation than using them.

### 0.1.2.3 Questions

<details>
<summary>1. What are the input and the output of a language model? State it as a mathematical function.</summary>

- **Input:** a sequence of tokens, the beginning of a text.
- **Output:** a probability distribution over the whole vocabulary, for the next token.

Let $V$ be the vocabulary (a finite set), $n$ the context window, and $\theta$ the parameters. The model is a function

$$f_\theta : \bigcup_{k=1}^{n} V^k \longrightarrow \Delta(V), \qquad \Delta(V) = \Big\{\, p : V \to [0,1] \;\Big|\; \sum_{v \in V} p(v) = 1 \,\Big\}$$

- $k$ is the number of tokens in the input. The union means that $k$ can be any length from 1 to $n$: the context window does not have to be full.
- An element of $V$ is one whole token, whatever its number of characters: `the` and ` garden` are each one element, so together they form an element of $V^2$.

If $p = f_\theta(t_1, \dots, t_k)$, then $p(v)$ is the probability that the model gives to $v$ being the next token, $t_{k+1}$. Training chooses $\theta$; afterwards $\theta$ is fixed.

</details>

<details>
<summary>2. If the model only predicts the next token, how does it write a whole page?</summary>

By repeating the same steps:

1. The model computes the distribution $p = f_\theta(t_1, \dots, t_k)$.
2. A separate step, outside the model, picks one token $t_{k+1}$, usually by drawing it at random according to $p$.
3. This token is added to the end of the text, and the longer sequence $(t_1, \dots, t_{k+1})$ becomes the next input.

It stops at a chosen length, or when the token picked is a special one that marks the end of the text.

</details>

<details>
<summary>3. What are the two files that make up a model? If each parameter takes 2 bytes, how large is the parameter file of an 8B model?</summary>

The file of parameters, and the code that runs the model with them.

For an 8B model, the parameter file takes 8 × 10⁹ parameters × 2 bytes = 16 × 10⁹ bytes = 16 GB.

</details>

## 0.1.3 Tokens

### 0.1.3.1 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 7:47–14:27](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=467s)

### 0.1.3.2 Questions

<details>
<summary>4. Why not give the model whole words, or single characters? One drawback of each.</summary>

</details>

<details>
<summary>5. What does the model actually receive when you type <code>Hello</code>?</summary>

</details>

## 0.1.4 Probabilities and generation

### 0.1.4.1 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 14:27–20:11](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=867s)

### 0.1.4.2 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 26:01–31:09](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=1561s)

### 0.1.4.3 Questions

<details>
<summary>6. For a vocabulary of 50,257 tokens, how many numbers does the model return for the next token, and what do they add up to?</summary>

</details>

<details>
<summary>7. Why can the same prompt give two different answers?</summary>

</details>

<details>
<summary>8. What happens to the beginning of a conversation longer than the context window?</summary>

</details>

<details>
<summary>9. What changes in the model between the first and the last token it generates? What stays the same?</summary>

</details>

## 0.1.5 Explore

For each one, **write your prediction before looking.** A wrong prediction is the useful part.

### 0.1.5.1 How is text cut?

Open [Tiktokenizer](https://tiktokenizer.vercel.app/) and choose **`cl100k_base`** in the menu at the top right. This is the plain tokenizer with nothing added around your text. The default choice, `gpt-4o`, adds the markers of a chat conversation, which come in 0.4.

Predict the number of tokens, and where the cuts are, for:

1. `The children are playing in the garden.`
2. `strawberry`, then `Strawberry`, then ` strawberry` with a space before it. Are they the same tokens? Compare the numbers.
3. `1234567`
4. `antidisestablishmentarianism`
5. A paragraph of about 100 words in English, then its translation into French. Which needs more tokens?

Then: how would you explain to someone that a model may struggle to count the letters of a word?

### 0.1.5.2 What comes next?

Open [Transformer Explainer](https://poloclub.github.io/transformer-explainer/). It runs the smallest GPT-2 (124M) in your browser. The first visit downloads about 600 MB; wait until the message about the download disappears. Ignore the diagram in the middle (Chapter 5) and look only at the **Probabilities** column on the right. Use a wide window, or it may be out of view.

**Settings first:** Temperature `1`, Sampling `Top-p`, and `p=1`. The other settings change the probabilities before drawing: with the default (`Top-k`, `k=5`), all tokens but five show 0%.

Predict the most likely next tokens and roughly how probable the first one is, then click Generate:

1. `Once upon a`
2. `The capital of France is`
3. `I went to the`

Then, for one of them:

4. Put the same text back and click Generate several times. What changes, and what does not?
5. Keep clicking Generate about ten times without resetting. Does the text stay sensible?

**Limits of this tool.** It keeps only the 50 most likely tokens out of 50,257 and rescales them to add up to 100% ([source code](https://github.com/poloclub/transformer-explainer/blob/main/src/utils/data.ts)). The real probabilities are therefore lower than those shown. The order is right.

## 0.1.6 Check

### 0.1.6.1 Questions

### 0.1.6.2 Common mistakes

- **"The model outputs a word."** It outputs a probability for every token of the vocabulary. A separate step, outside the model, picks one.
- **"A token is a word."** Often, but not always. And ` garden` with its space is not the same token as `garden`.
- **"The model looks up its answer in the texts it was trained on."** When it is used, only its parameters and the prompt are available.
- **"The model learns from my conversation."** Its parameters do not change during inference. It only sees the earlier messages because they are still in its context window.
- **"The most likely token is always chosen."** Usually it is drawn at random, so the same prompt can give different answers.
- **Confusing two GPT-2 models.** Karpathy's *Deep Dive* discusses the largest one, with about 1.5 billion parameters. The exploration uses the smallest, with 124 million.
