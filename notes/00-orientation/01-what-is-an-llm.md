# 0.1 What is an LLM? (Time: 4h35)

**Goal:** explain precisely what goes into a language model, what comes out, and how text is generated from it. The inside of the model stays a black box until 0.2.

**Prerequisites:** none, beyond knowing what a probability distribution is.

## 0.1.1 The idea in one paragraph

A language model is a function. Its input is the beginning of a text, cut into pieces called tokens. Its output is a probability for every possible next token. To write text, a program picks one token according to these probabilities, adds it to the input, and calls the function again. Everything a chat assistant writes is produced this way, one token at a time.

## 0.1.2 Overview (Time: 1h25)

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

> **Our note, not from the video:** two files are enough only if the code also contains the rest of the program: the tokenizer with its vocabulary, the draw of each token, and the loop (0.1.3 and 0.1.4).

Llama 2 has **open weights**: its parameter file is published, so anyone can run it. The models behind ChatGPT, in the talk's example, could only be used through a web interface.

The code is short and fully understood. The difficulty is in obtaining good parameters, which takes far more computation than using them.

### 0.1.2.3 Questions

<details>
<summary>1. What are the input and the output of a language model? State it as a mathematical function.</summary>

- **Input:** a sequence of tokens, the beginning of a text.
- **Output:** a probability distribution over the whole vocabulary, for the next token.

Let $V$ be the vocabulary (a finite set), $n$ the context window (the maximum number of tokens in the input), and $\theta$ the parameters. The model is a function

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

## 0.1.3 Tokens (Time: 0h30)

### 0.1.3.1 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 7:47–14:27](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=467s)

**What a neural network needs.** Its input must be a one-dimensional sequence of symbols taken from a finite set. Text is already a sequence, read from left to right and top to bottom. What remains is to choose the symbols.

**The trade-off.** The fewer the symbols, the longer the sequence. Sequence length is a scarce resource, because the context window is limited. So we accept a larger vocabulary in exchange for shorter sequences:

| Symbols | Vocabulary size | Sequence length |
|---|---|---|
| Bits, as the computer stores the text (in an encoding called UTF-8) | 2 | very long |
| Bytes (groups of 8 bits) | 2⁸ = 256 | 8 times shorter |
| Tokens (GPT-4) | 100,277 | shorter still |

The numbers from 0 to 255 are only names for the bytes. They could be replaced by 256 different emojis: their order and size mean nothing.

**Byte pair encoding** goes from bytes to tokens (Chapter 4). Find a pair of consecutive symbols that is very frequent, for example 116 followed by 32. Create a new symbol for it, number 256, and replace the pair everywhere. Each step makes the sequence shorter and the vocabulary larger by one symbol. Repeat until the vocabulary has the chosen size, in practice about 100,000.

**Tokenization** is the conversion of a text into these symbols, the tokens. [Tiktokenizer](https://tiktokenizer.vercel.app/) shows the result: with `cl100k_base`, the tokenizer of GPT-4, `hello world` becomes two tokens, `hello` (15339) and ` world` (1917). The space belongs to the second one. Changing the spaces or the capital letters can change the tokens: `Hello` is number 9906, not 15339.

### 0.1.3.2 What we will cover later

**How is the vocabulary size chosen?** (Chapters 4 and 10)

- It is a compromise found by experience and experiments, not given by a theory. Byte pair encoding does not find a best size: someone decides when to stop. For GPT-4, it was after 100,000 merges. With the 256 bytes and 21 numbers set aside for special tokens (markers such as "end of text"), this gives 100,277.
- The gain gets smaller and smaller. From Llama 2 to Llama 3, the vocabulary became 4 times larger, but English sequences only about 20% shorter ([Llama 3 report](https://arxiv.org/abs/2407.21783)). Besides, rare tokens are seen too few times in training to be learned well.
- Formulas fitted to experiments suggest that larger models should have larger vocabularies ([Tao et al. 2024](https://arxiv.org/abs/2407.13623)).

**How does the cost depend on the vocabulary size $|V|$ and the sequence length $k$?** (Chapters 5, 6 and 16)

- A larger $|V|$ adds parameters, because each token has its own list of numbers, and adds computation for each token, because the model returns $|V|$ probabilities.
- A longer $k$ adds little or no parameters, but more computation: one part grows like $k$, and attention grows like $k^2$, because it compares pairs of tokens.

### 0.1.3.3 Questions

<details>
<summary>4. Why not give the model whole words, or single characters? One drawback of each.</summary>

- **Whole words:** the vocabulary would be enormous, and still incomplete: a new name or a typing mistake would not be in it.
- **Single characters:** the sequences would be very long, so the context window would hold much less text.

Tokens are a compromise between vocabulary size and sequence length. A frequent word is often a single token, and a rare one is cut into several.

</details>

<details>
<summary>5. What does the model actually receive when you type <code>Hello</code>?</summary>

A sequence of numbers, the IDs of the tokens, and not letters. `Hello` is frequent enough to be a single token, so the model receives a sequence of one number: `9906`.

A longer example, `Hello, tokenization!`, with the tokenizer `cl100k_base`:

| Token | `Hello` | `,` | ` token` | `ization` | `!` |
|---|---|---|---|---|---|
| **ID** | 9906 | 11 | 4037 | 2065 | 0 |

The model receives `9906, 11, 4037, 2065, 0`. Another tokenizer could cut the text differently and use other numbers.

</details>

## 0.1.4 Probabilities and generation (Time: 0h25)

### 0.1.4.1 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 14:27–20:11](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=867s)

**The input is a sequence of tokens, called the context.** Its length can vary, up to a maximum chosen by the designers, for example 8,000 tokens. There is a maximum because long sequences are expensive to compute.

**The output is one probability per token of the vocabulary.** With the vocabulary of GPT-4, that is 100,277 numbers, for one position only: the next one. In the video, the context is `|Viewing Single`, which is four tokens: `|` (91), `View` (860), `ing` (287) and ` Single` (11579). Here are three of the 100,277 probabilities, with the video's illustrative values:

| Possible next token | ID | Probability |
|---|---|---|
| ` Direction` | 19438 | 4% |
| ` Post` | 3962 | 3% |
| ` Case` | 11799 | 2% |

**Training adjusts these probabilities (0.2).** At first, the parameters are random, so the probabilities are too. But the context was taken from a real text, so the true next token is known: here, ` Post`. The parameters are changed slightly so that its probability goes up and the others go down. This is repeated over the whole training text, until the probabilities reflect how tokens really follow each other.

### 0.1.4.2 Karpathy, [*Deep Dive into LLMs like ChatGPT*, 26:01–31:09](https://www.youtube.com/watch?v=7xTGNNLPyMI&t=1561s)

**Inference is using the finished model to generate text.** The parameters no longer change. When we talk to ChatGPT, there is only inference: the training was finished long before.

**Generating is a loop.** Give the model a first sequence of tokens, draw the next token at random according to the probabilities, add it to the sequence, and start again:

| Step | Input | Token drawn |
|---|---|---|
| 1 | `\|` | `View` |
| 2 | `\|View` | `ing` |
| 3 | `\|Viewing` | ` Single` |
| 4 | `\|Viewing Single` | ` Article` |

**Drawing is like flipping a biased coin,** with one side per token: a likely token comes out more often, but not always. In step 4, the original text continued with ` Post`, but the draw gave ` Article`, which is also plausible.

**One different token changes everything after it.** The token drawn becomes part of the next input, so all the following probabilities change too. The generated text therefore moves away quickly from the training texts: it resembles them statistically, and only sometimes repeats a short passage of them.

**The program and the model have different roles.** The model only computes probabilities. The program around it draws the token, extends the sequence, and makes sure that the sequence is never longer than the context window (question 8).

### 0.1.4.3 What we will cover later

**How is the length of the training windows chosen?** (Chapters 5, 6, 10 and 16)

- It is a compromise settled by experiments and by the limits of the hardware. We found no theory that gives the best value. "8K" usually means 8,192 = 2¹³: powers of two are a habit.
- **A longer window costs more.** For a window of $n$ tokens, the work of attention grows like $n^2$. The training text has a fixed size, so doubling $n$ also halves the number of windows: over the whole text, the work of attention doubles, and the rest does not change. Longer windows also need more memory.
- **A longer window is useful, but less and less.** The model cannot learn a link between two tokens that are never in the same window. But in two models that accepted 8K tokens, the context beyond the previous 2K improved the prediction of only a small set of tokens ([Sun et al. 2021](https://arxiv.org/abs/2109.09115)).
- **The length does not have to be fixed.** Starting with short windows and finishing with long ones is more efficient than long ones from the start, and similarly effective ([Xiong et al. 2023](https://arxiv.org/abs/2309.16039)). Llama 3 was trained this way: 8K first, then up to 128K at the end ([Llama 3 report](https://arxiv.org/abs/2407.21783)). Mixing lengths also saves time: an 8K model was trained for the cost of a 2K one ([Pouransari et al. 2024](https://arxiv.org/abs/2405.13226)).

**What can a program do with a conversation that is too long?** (Chapter 16) Compaction and the other choices of question 8, and what each one loses.

### 0.1.4.4 Questions

<details>
<summary>6. For a vocabulary of 50,257 tokens, how many numbers does the model return for the next token, and what do they add up to?</summary>

The model returns a probability distribution for the next token: one number for each token of the vocabulary $V$, so $|V|$ = 50,257 numbers. Since it is a probability distribution, they add up to 1.

These numbers are for a single position, the next one. For the token after that, the model must be called again.

</details>

<details>
<summary>7. Why can the same prompt give two different answers?</summary>

Because each token is sampled: it is drawn at random from a distribution given by the model. Generation is a stochastic (random) process.

- The model itself is not random: the same prompt always gives the same distribution. The draw is.
- One different token is enough to make the rest of the answer different, because it becomes part of the next input.
- If the most likely token were always chosen, the answer would always be the same.

The distribution used for the draw is the model's, or one closely related to it: settings can modify it before the draw (0.1.5.2).

</details>

<details>
<summary>8. What happens to the beginning of a conversation longer than the context window?</summary>

The model cannot process it, and cannot ignore it either. The function $f_\theta$ of question 1 is only defined for sequences of at most $n$ tokens, where $n$ is the context window: for a longer sequence, it is undefined. The program around the model must therefore act before calling it. It can:

- **return an error,** as many web APIs do. For example, the Claude API answers "prompt is too long" ([documentation](https://platform.claude.com/docs/en/build-with-claude/context-windows), accessed 2026-12-30);
- **cut off the oldest tokens,** and keep the most recent ones;
- **use compaction:** replace the oldest part by a shorter summary, usually written by a language model ([documentation](https://platform.claude.com/docs/en/build-with-claude/compaction), accessed 2026-12-30).

The model only knows what is in its input. Suppose I gave my name at the beginning of a long conversation. If that message was cut off, the model no longer has my name, unless it was repeated later. With compaction, it has it only if the summary kept it.

The tokens that the model generates count too, since they are added to the input.

</details>

<details>
<summary>9. What changes in the model between the first and the last token it generates? What stays the same?</summary>

- **What stays the same:** the parameters $\theta$, so the function $f_\theta$ itself. Nothing changes inside the model.
- **What changes:** its input. It starts as the prompt, or the conversation so far, and each step adds the token just generated. Since the input changes, the output distribution changes too.

</details>

## 0.1.5 Explore (Time: 1h)

For each one, **write your prediction before looking.** A wrong prediction is the useful part.

### 0.1.5.1 How is text cut?

Tool: [Tiktokenizer](https://tiktokenizer.vercel.app/), with the tokenizer `cl100k_base`. Predict the number of tokens, and where the cuts are, for:

<details>
<summary>1. <code>The children are playing in the garden.</code></summary>

- **Prediction:** 'The' ' children' ' are' ' play' 'ing' ' in' ' the' ' garden' '.'
- **Observation:** almost correct, ' playing' is a single token. 8 tokens instead of 9.

</details>

<details>
<summary>2. <code>strawberry</code>, then <code>Strawberry</code>, then <code> strawberry</code> with a space before it. Are they the same tokens? Compare the numbers.</summary>

- **Prediction:** They are not the same token, they are case-sensitive.
- **Observation:** indeed, they are different:

| Text | Tokens | IDs |
|---|---|---|
| `strawberry` | 'str' 'aw' 'berry' | 496, 675, 15717 |
| `Strawberry` | 'Str' 'aw' 'berry' | 2645, 675, 15717 |
| ` strawberry` | ' strawberry' | 73700 |

- **Explanation:** the version with the space is longer, but it is a single token. A word without a capital letter is usually in the middle of a sentence, so with a space before it. This form is the frequent one, so byte pair encoding merged it completely.

</details>

<details>
<summary>3. <code>1234567</code></summary>

- **Prediction:** one token per number. Maybe a token with multiple digits but I find it unlikely.
- **Observation:** '123' '456' '7'
- **Explanation:** this does not come from frequent patterns. `cl100k_base` has a fixed rule that first cuts digits into groups of at most three, starting from the left.

</details>

<details>
<summary>4. <code>antidisestablishmentarianism</code></summary>

- **Prediction:** 'anti' 'dis' 'establish' 'mentarian' 'ism'. This is too long and too uncommon to be a token by itself. However, the "anti" prefix and the "ism" (or maybe "ianism") suffix is more common. I don't really know about the rest, except maybe the word 'establish' that is part of the whole word.
- **Observation:** 'ant' 'idis' 'establish' 'ment' 'arian' 'ism'
- **Explanation:** a rare word is cut into several frequent pieces. The cuts follow frequency, not meaning: the prefix "anti" is split between two tokens.

</details>

<details>
<summary>5. A paragraph of about 100 words in English, then its translation into French. Which needs more tokens?</summary>

- **Prediction:** French may need more token, especially if the training is heavily skewed towards the English language. The Byte pair encoding process looks for common patterns, and language influence the patterns present in the training data. If most of the training data (especially the data used to set the vocabulary) is in English, it'll be more token efficient to use English.
- **Observation:** French needs 37% more tokens, for almost the same number of words:

| | Words | Tokens | Tokens per word |
|---|---|---|---|
| English | 92 | 113 | 1.23 |
| French | 94 | 155 | 1.65 |

The English text is a quotation from J. K. Rowling, *Harry Potter and the Philosopher's Stone* (1997), beginning of chapter 2:

> Nearly ten years had passed since the Dursleys had woken up to find their nephew on the front step, but Privet Drive had hardly changed at all. The sun rose on the same tidy front gardens and lit up the brass number four on the Dursleys' front door; it crept into their living room, which was almost exactly the same as it had been on the night when Mr. Dursley had seen that fateful news report about the owls. Only the photographs on the mantelpiece really showed how much time had passed.

French translation, by [Google Translate](https://translate.google.com/):

> Près de dix ans s’étaient écoulés depuis que les Dursley avaient découvert leur neveu sur le pas de leur porte, mais Privet Drive n’avait pratiquement pas changé. Le soleil se levait sur les mêmes jardins impeccables et illuminait le numéro quatre en laiton fixé sur la porte d’entrée des Dursley ; il se glissait dans leur salon, qui était resté quasiment identique à ce qu’il était la nuit où M. Dursley avait vu ce fameux reportage au sujet des hiboux. Seules les photographies posées sur la cheminée témoignaient réellement du temps qui avait passé.

</details>

Then:

<details>
<summary>How would you explain to someone that a model may struggle to count the letters of a word?</summary>

The model never sees letters. Before it, the tokenizer breaks the text down into tokens, small units that often contain several letters, and the model only receives their numbers.

For example, `strawberry` alone is cut into 'str' 'aw' 'berry', but the model receives 496, 675, 15717. In the question `How many r are in strawberry?`, the word has a space before it, so the model receives a single number for it: 73700. Nothing in these numbers says which letters the tokens contain, or how many.

The model would need to learn the letters of each token separately, from its training data. It is like asking you how many pixels a word uses on a screen: you do not read in this way. You could learn the number of pixels of each letter, but you do not know it immediately, and it would be expensive knowledge with little value on its face.

</details>

### 0.1.5.2 What comes next?

Open [Transformer Explainer](https://poloclub.github.io/transformer-explainer/). It runs the smallest GPT-2 (124M) in your browser. The first visit downloads about 600 MB; wait until the message about the download disappears. Ignore the diagram in the middle (Chapter 5) and look only at the **Probabilities** column on the right. Use a wide window, or it may be out of view.

**Settings first:** Temperature `1`, Sampling `Top-p`, and `p=1`. The other settings change the probabilities before drawing: with the default (`Top-k`, `k=5`), all tokens but five show 0%.

**Limits of this tool.** It keeps only the 50 most likely tokens out of 50,257 and rescales them to add up to 100% ([source code](https://github.com/poloclub/transformer-explainer/blob/main/src/utils/data.ts)). The real probabilities are therefore lower than those shown. The order is right.

**What I did.** I explored the tool freely, without written predictions.

**What the probabilities measure.** After `The capital of France is`, ` Paris` is not the most likely next token. The probabilities do not measure whether a sentence is true. They estimate how often each token follows this context in texts like the training data.

For example, imagine two identical networks. One is trained only on geography quizzes, the other only on travel blogs full of sentences like "The capital of France is a wonderful place". The first would put ` Paris` first, and the second probably ` a`, although the fact is the same for both. A true statement gets a high probability only if texts often state it in that form.

It is an estimate, not a stored count: most inputs never appear word for word in the training data, so the model has to generalize from similar ones (0.2).

## 0.1.6 Check (Time: 1h15)

### 0.1.6.1 Questions

<details>
<summary>C1. A model has a vocabulary of 1,000 tokens and a context window of 50. The prompt has 5 tokens, and the program generates 3 more. How many times is the model called, how many tokens does it receive at each call, and how many numbers does it return in total?</summary>

The model is called 3 times, once per token: each token generated is added to the input before the next call. It receives 5 tokens, then 6, then 7.

Each call returns a probability distribution over the whole vocabulary, so 1,000 numbers. In total, 3 × 1,000 = 3,000 numbers.

Easy to get wrong: 5 + 6 + 7 = 18 is the number of tokens *received*, not of numbers returned.

</details>

<details>
<summary>C2. In <code>cl100k_base</code>, <code> token</code> is number 4037. Is token 4038 close to it in meaning? And can a model trained with this tokenizer be used with another one, since the numbers are only names?</summary>

- **No, the neighbouring number means nothing.** An ID is only a name. Besides, the meaning of a token also depends on its context.
- **No, the tokenizer cannot be changed.** The numbers are arbitrary before training, but the model learned with these ones. Suppose another tokenizer gives ` token` the number 12345, which was ` mouse` in `cl100k_base`: given "a token is", the model would receive "a mouse is". The input would be gibberish for the model, and its output would be converted back into the wrong text.

</details>

<details>
<summary>C3. Program A always picks the most likely token, program B draws at random. With the same model and the same prompt, each one generates 10 texts. How do the texts compare, and do A and B receive the same probabilities at the first and second calls?</summary>

- **Texts:** the 10 texts of A are identical, because the model is deterministic and A adds no randomness. Those of B are probably all different.
- **First call:** the input is the same, so the distribution is the same.
- **Second call:** it is the same only if B happened to draw the most likely token. Otherwise the inputs differ, and the distributions almost surely do too.

</details>

<details>
<summary>C4. File X takes 28 GB with 4 bytes per parameter, file Y takes 14 GB with 1 byte per parameter. Which model is larger? How large is file X after generating one million tokens?</summary>

- X has 28 × 10⁹ ÷ 4 = 7 × 10⁹ parameters: 7B. Y has 14 × 10⁹ ÷ 1 = 14 × 10⁹: 14B. Y is the larger model, although its file is smaller.
- X still takes 28 GB. The parameters are set during training, then only used: generating text does not change them.

Easy to get wrong: the letter. M is a million (10⁶), B is a billion (10⁹).

</details>

<details>
<summary>C5. On Monday, I tell an assistant my dog's name, and it can repeat it ten minutes later. On Tuesday, in a new conversation, it cannot. Why is it wrong to say that the model learned the name, then forgot it?</summary>

On Monday, the whole conversation is sent to the model at each call, so the name is in its input. On Tuesday, the conversation is new, so the name is no longer in the input.

The model did not forget, because it had not learned anything: its parameters did not change on Monday. It used the context. Some real assistants have a memory feature, but it is part of the program around the model.

</details>

<details>
<summary>C6. The context window is 1,024 tokens. The prompt has 1,000 and begins with "Answer only in French." The program generates 100 tokens, cutting off the oldest ones when necessary. When does it cut for the first time, how many tokens are cut off at the last call, and what can happen to the answer?</summary>

Call number $i$ receives the prompt and the $i - 1$ tokens already generated, so $1000 + i - 1$ tokens before any cut.

- **First cut:** call 25 would receive 1,024 tokens, which still fits. Call 26 is the first with too many.
- **Last call:** 1,000 + 99 = 1,099 tokens, so 75 are cut off.
- **Effect:** the instruction is at the beginning, so it is lost first. The answer could switch to another language. This is not very likely, because the French already written pushes the model towards French.

Easy to get wrong: the last token generated is never sent back to the model, so the result is 75 and not 76.

</details>

<details>
<summary>C7. A computer without internet has only the parameter file and a program that computes the function of question 1. What is missing to type a text and read a story? Are the training texts needed?</summary>

Everything around the model is missing:

- the tokenizer, to convert the text typed into token IDs, and the IDs generated back into text;
- the sampling, to pick a token from the distribution;
- the loop, which adds this token to the input and calls the model again;
- a rule to stop: a number of tokens, or a special token.

The training texts are not needed. They were used to set the parameters, and are not read afterwards.

</details>

<details>
<summary>C8. After "Many people used to think that the Earth is", a model gives 40% to <code> flat</code> and 2% to <code> round</code>. Does it believe that the Earth is flat? What changes after "Photographs taken from space show that the Earth is"?</summary>

The model has no beliefs and no measure of truth: it predicts text. The 40% is a **conditional** probability: it estimates how often ` flat` comes next *given this context*.

- The first sentence is about a past mistake. Even texts written by people who know that the Earth is round continue it with "flat", so the 40% shows neither a bad model nor biased data.
- After the second context, ` round` should be more likely than ` flat`, unless the training data is biased.

Easy to get wrong: thinking that the probabilities measure how much the training data talks about each idea in general, and so hardly depend on the context.

</details>

<details>
<summary>C9. All the training texts are true. Find a context containing "The capital of Australia is" after which <code> Sydney</code> is a likely next token, and one after which it is unlikely.</summary>

- **Likely:** `Misconception: The capital of Australia is`. The first word announces a false statement, and true texts that report this mistake continue with ` Sydney`.
- **Unlikely:** `The capital of Australia is`. True texts that state the capital's name continue with ` Canberra`.

One word at the beginning is enough to change the distribution. The context must not end with a space, because the space is already part of the token ` Sydney`.

</details>

<details>
<summary>C10. The parameter file is filled with random numbers, and the model has never been trained. What does it return, does it return the same thing twice for the same input, and what does its text look like? What must training change?</summary>

- It returns a probability distribution, but a meaningless one.
- For the same input, it returns the same distribution. The parameters were drawn at random once, then they are fixed: the model is still deterministic.
- The text is nonsense, a series of unrelated tokens.
- Training must change the parameters, so that in the training texts, the true next token becomes more probable given the tokens before it (0.2).

</details>

<details>
<summary>C11. What does a vocabulary made only of the 256 bytes gain and lose? And one made only of the words of a dictionary? How does byte pair encoding avoid both problems?</summary>

- **Bytes only:** any text can be written, since every text is stored as bytes. But the sequences are very long, so the context window fills up very fast.
- **Dictionary words only:** the sequences are short, but typing mistakes, new words and other languages cannot be written. Adding them would make the vocabulary enormous.
- **Byte pair encoding:** it starts from the 256 bytes and creates tokens for the most frequent pairs, one after the other. Frequent text becomes short. The bytes are kept in the vocabulary, so a strange word can still be written, with more tokens.

</details>

<details>
<summary>C12. Explain to a beginner what happens between the question typed in a chat assistant and the last piece of its answer. Why does the answer appear little by little, and why can it be different the next time?</summary>

1. An LLM is a text prediction machine: it takes a text and predicts what comes next.
2. The text is first converted into a list of tokens. They are units of text, a bit like words but not exactly, and each one is represented by a number.
3. The LLM takes this list and gives a probability to every token of its vocabulary, the list of all the tokens it knows.
4. The program around it draws the next token at random according to these probabilities (or closely related ones), and converts it back into text.
5. This gives only one token. It is added to the input, and everything starts again.
6. The process stops after a set number of tokens, or when a special token marks the end.

- **Little by little:** the tokens are generated one at a time, and displayed as they come, sometimes several together. The program could wait for the end, but it is more pleasant to see that it is working.
- **Different the next time:** the same input gives the same probabilities, but the draw is random. One different token then changes the rest.

</details>

### 0.1.6.2 Common mistakes

- **"The model outputs a word."** It outputs a probability for every token of the vocabulary. A separate step, outside the model, picks one.
- **"A token is a word."** Often, but not always. And ` garden` with its space is not the same token as `garden`.
- **"The model looks up its answer in the texts it was trained on."** When it is used, only its parameters and the prompt are available.
- **"The model learns from my conversation."** Its parameters do not change during inference. It only sees the earlier messages because they are still in its context window.
- **"The most likely token is always chosen."** Usually it is drawn at random, so the same prompt can give different answers.
- **Confusing two GPT-2 models.** Karpathy's *Deep Dive* discusses the largest one, with about 1.5 billion parameters. The exploration uses the smallest, with 124 million.

### 0.1.6.3 Exercises

<details>
<summary>E1. (On paper) A tiny model with three tokens: which generated sequence is the most probable?</summary>

The vocabulary is `A`, `B`, `END`, and the probabilities depend only on the last token of the input:

| Last token of the input | P(`A`) | P(`B`) | P(`END`) |
|---|---|---|---|
| `A` | 0.1 | 0.6 | 0.3 |
| `B` | 0.5 | 0.1 | 0.4 |

The prompt is `A`. The program stops when it picks `END`, or after 3 generated tokens.

1. What is generated if the most likely token is always picked, and why does it stop?
2. If tokens are drawn at random, what are the probabilities of generating exactly `END`, exactly `B`, `END`, and the sequence of part 1?
3. Which complete sequence is the most probable? Prove it without listing them all. What does this say about always picking the most likely token?

**Solution**

1. `B`, `A`, `B`. It stops because the limit of 3 tokens is reached. Otherwise, it would continue `B`, `A`, `B`, `A`... for ever.
2. The probability of a sequence is the product of the probabilities of its tokens, each one given what comes before it: $P(x, y) = P(x) \cdot P(y \mid x)$.
   - `END`: 0.3
   - `B`, `END`: 0.6 × 0.4 = 0.24
   - `B`, `A`, `B`: 0.6 × 0.5 × 0.6 = 0.18
3. `END`, with 0.3. Every other sequence has at least two tokens, so its probability is at most the product of its first two factors:
   - starting with `A`: at most 0.1 × 0.6 = 0.06;
   - starting with `B`: at most 0.6 × 0.5 = 0.3. This is reached only by `B`, `A`, which is not complete: a third factor, smaller than 1, makes the probability strictly smaller than 0.3.

Always picking the most likely token gives `B`, `A`, `B`, with probability 0.18. So the best choice at each step does not necessarily give the most probable sequence.

Easy to get wrong: writing $P(x, y) = P(x) \cdot P(y)$. The probability of `B` is 0.6 after `A`, but 0.1 after `B`: "$P(y)$" alone has no meaning here. In a real model, the condition is the whole input, not only the last token.

</details>

<details>
<summary>E2. (Exploration) How do typing mistakes, capital letters, Chinese characters and separators change the number of tokens?</summary>

Tool: [Tiktokenizer](https://tiktokenizer.vercel.app/), with the tokenizer `cl100k_base`. For comparison, `The children are playing in the garden.` takes 8 tokens.

| Input | Predicted | Observed | Cuts |
|---|---|---|---|
| `The childern are playnig in the gardne.` | 14 | 12 | 'The' ' child' 'ern' ' are' ' play' 'n' 'ig' ' in' ' the' ' gard' 'ne' '.' |
| `THE CHILDREN ARE PLAYING IN THE GARDEN.` | 13 | 12 | 'THE' ' CHILD' 'REN' ' ARE' ' PLAY' 'ING' ' IN' ' THE' ' G' 'ARD' 'EN' '.' |
| `孩子们在花园里玩。` (9 characters) | 9, or a multiple of 8 plus 1 | 13 | 5 characters take one token, 4 take two |
| `1000000` | 3 | 3 | '100' '000' '0' |
| `1,000,000` | 5 | 5 | '1' ',' '000' ',' '000' |

**Predictions and explanations**

- **Typing mistakes.** I predicted more tokens, because the words would not be recognized. This is right: a misspelled word is rare, so it is cut into smaller, more frequent pieces.
- **Capital letters.** I predicted that each word would be one token, and the spaces separate. Neither is right in general: the spaces stay attached to the word that follows, and only short, frequent words such as ` THE` are one token. For the tokenizer, `garden` and `GARDEN` have nothing in common, and the capitals are rarer, so they were merged less.
- **Chinese.** I predicted one token per character, or the same number of bytes for each. In UTF-8, each of these characters is stored on 3 bytes ([RFC 3629](https://www.rfc-editor.org/rfc/rfc3629)). For a frequent character, byte pair encoding merged the three: one token. For a less frequent one, it merged only two: two tokens. So a token can be less than a character.
- **Numbers.** I predicted both: digits are grouped by at most three from the left, and the commas are separate tokens.

One idea explains the first three: what was frequent when the vocabulary was built takes few tokens, and what was rare takes many.

**Variant: an emoji stored on 4 bytes.** It takes from 1 token, if it is frequent enough for its 4 bytes to be merged, to 4, if none of them are. It can always be tokenized, because each byte is in the vocabulary.

</details>
