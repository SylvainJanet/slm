# Glossary

"Chapter" is where the term is first met. "Source" links to the entry in [the references](references.md).

| Term | Definition | Chapter | Source |
|---|---|---|---|
| **Context window** (context length) | The maximum number of tokens the model can take into account at once: 1,024 for GPT-2 | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Inference** | Using a finished model to generate text. Its parameters do not change, unlike in training | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Language model** | A function that takes a sequence of tokens and returns a probability for every possible next token | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **LLM** (large language model) | A language model with very many parameters, trained on a very large amount of text. There is no exact threshold | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Model size** | The number of parameters of a model: 124M is 124 million (the smallest GPT-2), 8B is 8 billion. It is not the size of the file, which also depends on the bytes used per parameter | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2023](references.md#karpathy2023intro) |
| **Parameter** (weight) | One of the adjustable numbers that determine what the model computes. Set by training, then fixed when the model is used | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Prompt** | The text given to the model, which it continues or answers | 0.1 | [Sanderson 2024](references.md#sanderson2024llm) |
| **Sampling** | Drawing the next token at random according to the model's probabilities, instead of always taking the most likely one | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Token** | A piece of text: a word, part of a word, a character or punctuation. The model receives its number, not its letters | 0.1 | [Karpathy 2025](references.md#karpathy2025deepdive) |
| **Vocabulary** | The fixed, finite set of all the tokens a model knows: 50,257 for GPT-2, 100,277 for GPT-4 | 0.1 | [GPT-2 card](references.md#gpt2card), [Karpathy 2025](references.md#karpathy2025deepdive) |
