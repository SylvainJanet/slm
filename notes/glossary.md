# Glossary

"Chapter" is where the term is first met. "Source" links to the entry in [the references](references.md).

| Term | Definition | Chapter | Source |
|---|---|---|---|
| **Byte** | A group of 8 bits (zeros and ones), so one of 2⁸ = 256 possible values. A computer stores text as a sequence of bytes | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Byte pair encoding** (BPE) | The algorithm that builds a vocabulary from data: starting from bytes, it repeatedly replaces a very frequent pair of consecutive symbols with a new symbol. Details in Chapter 4 | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Compaction** | Replacing the oldest part of a conversation by a shorter summary, usually written by a language model, so that the conversation fits in the context window. What the summary omits is lost for the model | 0.1 | [Anthropic 2026](references.md#anthropic2026compaction) |
| **Context** | The sequence of tokens given to the model as input, from which it predicts the next one | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Context window** (context length) | The maximum number of tokens the model can take into account at once: 1,024 for GPT-2. The model is not defined for a longer sequence, so the program around it must shorten the sequence or return an error | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Inference** | Using a finished model to generate text. Its parameters do not change, unlike in training | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Language model** | A function that takes a sequence of tokens and returns a probability for every possible next token. These probabilities estimate how often each token follows such a context in texts like the training data, not whether a statement is true | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **LLM** (large language model) | A language model with very many parameters, trained on a very large amount of text. There is no exact threshold | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Model size** | The number of parameters of a model: 124M is 124 million (the smallest GPT-2), 8B is 8 billion. It is not the size of the file, which also depends on the bytes used per parameter | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2023](references.md#karpathy2023intro) |
| **Parameter** (weight) | One of the adjustable numbers that determine what the model computes. Set by training, then fixed when the model is used | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Prompt** | The text given to the model, which it continues or answers | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Sampling** | Drawing the next token at random according to the model's probabilities, instead of always taking the most likely one. The program around the model does it, not the model | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Token** | A piece of text: a word, part of a word, a character, punctuation, or sometimes only some of the bytes of a character. The model receives its number, not its letters | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Token ID** | The number that identifies a token in the vocabulary. It is only a name: its size means nothing | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Tokenization** | Converting a text into a sequence of tokens. The program that does it is a **tokenizer** | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive), [Tiktokenizer](references.md#tiktokenizer) |
| **UTF-8** | The usual encoding of text as bytes: each character takes 1 to 4 bytes, for example 1 for `a` and 3 for `园` | 0.1 | [RFC 3629](references.md#rfc3629) |
| **Vocabulary** | The fixed, finite set of all the tokens a model knows: 50,257 for GPT-2, 100,277 for GPT-4 | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2025](references.md#karpathy2025deepdive) |
