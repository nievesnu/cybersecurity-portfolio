# Introduction to generative AI and agents (Microsoft Learn)

> 🇪🇸 [Versión en español](../README.md)

Notes on the Microsoft Learn module **"Introduction to generative AI and agents"** (Fundamentals of generative AI).

- **Course:** [Fundamentals of generative AI](https://learn.microsoft.com/en-us/training/modules/fundamentals-generative-ai/)
- **Provider:** Microsoft Learn
- **Length:** about 37 minutes, in 7 units
- **Format:** video or text and images (the text goes into more detail than the videos)
- **When I took it:** December 2026
- **Status:** ✅ Completed: module assessment passed (6/6) and achievement earned on December 14, 2026

## 🏆 Achievement

<img src="../img/logro.png" width="500" alt="Achievement: Introduction to generative AI and agents">

Microsoft Learn achievement **"Introduction to generative AI and agents"**, tagged *Module assessment passed*. It's saved in the **Achievements** section of my Microsoft Learn profile.

🔗 **Verify achievement:** <https://learn.microsoft.com/api/achievements/share/es-es/NievesNez-5711/FP75YBCX?sharingId=A45009EBB7C60B27>

## Contents

| # | Unit | Length |
|---|------|--------|
| 1 | Introduction | 1 min |
| 2 | Large language models (LLMs) | 5 min |
| 3 | Prompts | 5 min |
| 4 | AI agents | 5 min |
| 5 | Exercise: explore generative AI | 15 min |
| 6 | Module assessment | 5 min |
| 7 | Summary | 1 min |

---

## 1. Introduction

Generative AI can look like "magic" because it produces original, human-like content (text, poetry, code). In reality it rests on mathematical techniques from statistics, data science and machine learning that have been refined over many years. The module explains the key concepts behind that "magic" and how generative AI powers a new generation of **AI agents**.

---

## 2. Large language models (LLMs)

**LLMs** (and their more compact relatives, **SLMs** or small language models) capture the linguistic and semantic relationships between words and phrases. They use them to reason over natural language and generate relevant responses.

At their core, LLMs generate **completions** from a **prompt**: think of the predictive text on a phone, only far more powerful. The model works out which previous words have the most influence on the next one and predicts the most likely continuation.

> Example: given "I heard a dog…", the words *heard* and *dog* are the most useful clues for predicting *bark*.

### Tokenization

- LLMs don't work with words but with **tokens**: words, sub-words (e.g. "un" in *unbelievable*), punctuation and common character sequences.
- The first training step is to split the text into tokens and give each one a **unique integer ID**.
- Current models have vocabularies of **hundreds of thousands of tokens**.

### Transformers

Each token is given a **vector** (a list of numeric values). These vectors are transformed into **embeddings**: vectors that encode the token's meaning based on the contexts it appears in.

A **transformer** has two blocks:

- **Encoder:** creates the embeddings using **attention** (it evaluates how each token is influenced by the tokens around it). **Multi-head attention** processes several elements in parallel, and the result goes through a fully connected neural network.
- **Decoder:** uses the embeddings to predict the most likely next token in a sequence started by a prompt (also with attention and a feed-forward network).

### Initial vectors and positional encoding

- The initial vector values are assigned **randomly**.
- A **positional encoding** is added to show where each token appears in the sequence, because order matters.
- The example uses 3-dimensional vectors; real ones have **thousands**.

### Attention and embeddings

- The attention layer weights neighbouring tokens by their influence. In "I heard a dog bark", *heard* and *dog* weigh more than *I* or *a* for the token *bark*.
- With large volumes of text, the model learns which tokens tend to appear together.
- Embeddings can be seen as **vectors in a multi-dimensional space**: tokens used in similar contexts point in similar directions (*dog* ≈ *puppy* ≈ *cat*, but far from *car* or *skateboard*).
- Semantic closeness is measured with **cosine similarity**.

### Predicting completions

- The decoder predicts one token at a time; at each step it only looks at the **preceding** tokens.
- Training uses **masked attention** (later tokens are ignored), and the prediction is compared with the real token to adjust the weights.
- At inference time, the predicted token is added to the sequence and the process repeats until the model predicts the end.

> Example: given "When my dog was a…", the model predicts *puppy* rather than *cat* or *skateboard*.

---

## 3. Prompts

A **prompt** is the input given to an LLM (a question, a command or a comment); the model replies with a **completion**.

### Types of prompt

| Type | Purpose | Who sets it |
|------|---------|-------------|
| **System prompt** | Sets the model's behaviour, tone and constraints | Usually the application |
| **User prompt** | Asks for a response to a specific question or instruction | The user (or the app on their behalf) |

The model answers the user prompt while following the system prompt's guidance.

### Conversation history

Apps usually keep the history and send summarized versions of it in later prompts. That way a follow-up question is understood in the context of what came before.

### RAG (Retrieval Augmented Generation)

A technique that **retrieves information** (documents, emails…) and adds it to the prompt so the response is **grounded** in that data.

> Example: an expenses assistant first searches the company's expenses policy for the sections on travel and includes them in the prompt, so the model gives a specific answer instead of a generic one.

### Tips for better prompts

- **Be clear and specific:** explicit instructions work better than vague language.
- **Add context:** topic, audience or desired format.
- **Use examples** of the style you want.
- **Ask for structure:** bullet points, tables, numbered lists.

---

## 4. AI agents

**Agents** are applications built on generative AI that reason over and generate natural language, **automate tasks using tools** and act based on context.

### Components

1. **Language model (LLM):** the "brain" for understanding and reasoning.
2. **Instructions:** a system prompt that defines the agent's role and behaviour (its "job description").
3. **Tools:**
   - **Knowledge tools:** access to information (search engines, databases).
   - **Action tools:** carry out tasks (sending emails, updating calendars, controlling devices).

### Multi-agent systems

Several specialized agents work together (one gathers data, another analyzes it, another acts), like a human team. They talk to each other through prompts, and generative AI decides which tasks are needed and which agent handles each one.

---

## 5. Exercise: explore generative AI and agents

A ~15-minute lab in the browser. A generative AI model is used for a sample scenario: a **computing history** agent that finds information about people, events and technologies.

- **Lab instructions:** <https://microsoftlearning.github.io/mslearn-ai-concepts/Instructions/exercises/02-generative-ai.html>
- **Apps used:** [Chat Playground](https://aka.ms/chat-playground) and [Model Coder](https://aka.ms/model-coder)

### Requirements

- 64-bit CPU with 8 cores; GPU recommended
- At least 8 GB of RAM (16 GB recommended)
- About 300–800 MB free to cache the model
- Up-to-date Chrome, Edge or Firefox with WASM SIMD (WebGPU recommended)
- Microphone and speakers, only for the speech features

> The Chat Playground runs **Microsoft Phi 4 Mini** on the GPU if the browser supports WebGPU; otherwise it runs on the CPU, with lower-quality responses. If that also fails, it switches to **Basic mode**: no model, with answers pulled from Wikipedia.

### Step 1: chat with a model

1. Open the Chat Playground and wait for the model to download (the first time can take several minutes; after that it's cached).
2. Enter `Who was Ada Lovelace?` and review the response.
3. Follow up with `Tell me more about her work with Charles Babbage.` The model understands that *her* means Ada Lovelace because **the conversation history is included in the prompt**. Basic mode keeps no history.
4. Click **New chat (💬)** to clear the history.
5. Enter `List three facts about Ada Lovelace.` With the Phi model, the prompt changes the style of the response; Basic mode just searches Wikipedia for keywords.

> **Key idea:** an LLM generates its response on the fly, so the prompt has a big influence on the output. That makes it more flexible than a traditional search engine, but it also means the response may not be grounded in reliable sources.

### Step 2: give instructions (system prompt)

1. Click **New chat** to start over.
2. In the left pane, under **Instructions**, enter:
   ```text
   You are an expert in the history of computing and AI. You provide succinct and concise responses.
   ```
3. Ask `What can you tell me about ELIZA?` and then `How did it compare to modern LLMs?`

### Step 3: add a web search tool

1. In the left pane, expand **Tools**.
2. In the **Add** list, select **Web search** (not *File_search*).
3. Ask `Find a vintage computer store near Seattle` (or your city). The model searches the web for current information.

### Step 4: view token usage

1. Click the **Monitor** button (bar chart icon), at the top right of the chat, to see the session's input and output tokens.
2. Close the dialog.

> A local model costs nothing. With a hosted model (for example, in **Microsoft Foundry**) you're charged by tokens, so tracking usage is key to managing costs.

### Step 5: explore client code (OpenAI SDK in Python)

1. Open **Model Coder**: an in-browser Python environment with a library that mimics the main classes of the OpenAI SDK.
2. Select the **Simple chat (Responses API)** template.
3. Change the model's instructions to the ones from step 2:

```python
# import namespace
from openai import OpenAI

def main():
    try:
        # Configuration settings
        endpoint = "https://local/openai"
        key = "key123"
        model_name = "phi"

        # Initialize the OpenAI client
        openai_client = OpenAI(
            base_url=endpoint,
            api_key=key
        )

        # Loop until the user wants to quit
        while True:
            input_text = input('\nEnter a prompt (or type "quit" to exit): ')
            if input_text.lower() == "quit":
                print("Goodbye!")
                break
            if len(input_text) == 0:
                print("Please enter a prompt.")
                continue

            # Get a response
            response = openai_client.responses.create(
                model=model_name,
                instructions="You are an expert in the history of computing and AI. You provide succinct and concise responses.",
                input=input_text
            )
            print(response.output_text)

    except Exception as ex:
        print(ex)

if __name__ == '__main__':
    main()
```

4. Run the code with **▶ (Run code)**; the output appears in the **Terminal** pane.
5. Try questions such as:
   - `Tell me about the Commodore 64`
   - `What can you tell me about the ZX Spectrum?`
   - `Who was Grace Hopper?`
   - `What was Alan Turing's contribution to AI?`
6. Enter `quit` to finish.

> **Extra:** Model Coder includes more examples: the **ChatCompletions** API (older, but still widely used) and Responses API examples with conversation history, *streaming* and asynchronous processing.

### Exercise takeaway

A model's responses change depending on the **instructions**, **tools** and **knowledge** it's given. Developers build apps and agents with OpenAI-compatible APIs in Python. Microsoft Foundry, in Azure, offers a similar interface and can also be used with the OpenAI SDK.

---

## 6. Module assessment

6 multiple-choice questions (~5 min, 200 XP). The correct answer is marked with ✅ (checked against Microsoft Learn's official grading).

**1. What is a large language model (LLM)?**
- ✅ A type of AI model designed to generate human-like text.
- A model that only processes images, not text.
- A small, efficient model for mobile devices.

**2. What is the purpose of tokenization?**
- To sort the words in a sentence alphabetically.
- ✅ To break down text into smaller units.
- To convert text into binary code for processing by computers.

**3. What are embeddings?**
- Extra words added by a transformer model to enhance text generation.
- Small language models used for specific tasks.
- ✅ Vector-based representations of tokens that capture their semantic meaning.

**4. What does an attention layer do in a transformer model?**
- Removes irrelevant words from the input text.
- ✅ Examines the relationships between each token and the tokens around it.
- Flags inappropriate content in the generated text.

**5. What is the purpose of a system prompt?**
- ✅ To provide context and instructions to the AI model.
- To configure a generative AI model to run on a particular operating system.
- To store user preferences for future interactions.

**6. What is an agent in the context of AI?**
- ✅ An AI system that can perform tasks on behalf of a user.
- A generative AI model that operates in secret.
- A human operator to whom generative AI models escalate requests they can't handle.

---

## 7. Summary

- Generative AI is a fast-moving field that can generate language, code, images and more.
- **LLMs** make sense of language through tokens, embeddings and transformers.
- You interact with them through **prompts** (system and user), enriched with history and **RAG**.
- **AI agents** combine an LLM + instructions + tools to act as digital assistants.

## Quick glossary

| Term | Definition |
|------|------------|
| **Token** | Smallest unit of text the model processes (word, sub-word, punctuation…) |
| **Embedding** | Vector representing a token's meaning based on its context |
| **Transformer** | Architecture with encoder and decoder blocks based on attention |
| **Attention** | Mechanism that weights how much tokens influence each other |
| **Cosine similarity** | Measure of semantic closeness between two vectors |
| **Prompt / Completion** | Input to the model / generated response |
| **RAG** | Retrieving relevant data and adding it to the prompt |
| **Agent** | App that uses an LLM, instructions and tools to carry out tasks |

## Further resources

- [Course on Microsoft Learn](https://learn.microsoft.com/en-us/training/modules/fundamentals-generative-ai/)
- *Attention Is All You Need* (the original paper on the transformer architecture)
- What are large language models (LLMs)? (Microsoft)
- What is retrieval-augmented generation (RAG)? (Microsoft)
- Agent Factory: The new era of agentic AI (Microsoft)
