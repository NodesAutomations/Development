# AI Basics

## Overview

## Different Parameters of AI and their practical implications

### Models
- Refers to the type AI model being used, which determines its capabilities and limitations.
- Each model have its own strengths, weaknesses, and optimal use cases.
- Some are better suited for coding, some have better natural language understanding, some are better at visual stuff.

### Context Size
- Refers to the amount of information the AI can consider at once, impacting its ability to understand and generate coherent responses over long conversations or documents.

### Thinking Effort
- Refers to the amount of computational effort the AI applies to solve a problem, which can affect the quality and depth of its responses.
- As a generalization each time you increase the thinking effort you also increase how many times the model loops internally on the task
- So yes you’re essentially comparing a smarter model to think once versus a dumber model to loop 3-10 times.

### Different Modes
- Refers to the different operational modes the AI can be set to, which affect how it interacts with the user and executes tasks.
- Plan Mode: Focus on planning and figuring out details before implementation.
- Manual Mode: User manually approve each command and edits before execution.
- AutoMode: AI executes commands and edits automatically without user approval.
- My personal tips for choosing different modes
  -  Always Start with Plan mode to figure out details before moving to implementation
  -  Most of the time, just use auto mode to execute your plan, only choose manual mode when you're doing something critical that requires careful oversight.
  -  If you'll use manual mode as default then you'll soon get exhausted from approving every single action and you'll stop reviewing properly, so reserve it for critical tasks.
 
 ### Cost
| Provider | Model | Input | Output | Example cost |
| --- | --- | --- | --- | --- |
| Anthropic | Fable 5.2 | $8.00 | $40.00 | $1.20 |
| Anthropic | Opus 5.5 | $4.00 | $20.00 | $0.60 |
| Anthropic | Sonnet 5.5 | $2.00 | $10.00 | $0.30 |
| Anthropic | Haiku 5.5 (up to 100K) | $0.10 | $0.50 | $0.015 |
| OpenAI | GPT-6.2 Astra | $8.00 | $40.00 | $1.20 |
| OpenAI | GPT-6 Astra | $10.00 | $50.00 | $1.50 |
| OpenAI | GPT-6.2 Sol / 6.1 Sol | $2.00 | $10.00 | $0.30 |
| OpenAI | GPT-6.1 Terra † | $1.00 | $5.00 | $0.15 |
| OpenAI | GPT-6 Luna † | $0.10 | $0.50 | $0.015 |
| Google | Gemini 4 Carbon † | $4.00 | $20.00 | $0.60 |
| Google | Gemini 4 Argon † | $4.00 | $20.00 | $0.60 |
| Google | Gemini 4 Neon † | $3.00 | $15.00 | $0.45 |
| Google | Gemini 4 Hydrogen † | $1.50 | $7.50 | $0.225 |
| Google | Gemini 3.8 Flash † | $0.75 | $3.75 | $0.113 |
| Google | Gemini 3.1 Pro Preview (up to 200K) | $2.00 | $12.00 | $0.32 |
| Google | Gemini 2.5 Flash-Lite | $0.10 | $0.40 | $0.014 |
| DeepSeek | V4 Pro, peak | $1.32 | $3.96 | $0.172 |
| DeepSeek | V4 Pro, off-peak | $0.66 | $1.98 | $0.086 |
| DeepSeek | V4.1 Flash, peak | $0.30 | $1.20 | $0.042 |
| DeepSeek | V4.1 Flash, off-peak | $0.15 | $0.60 | $0.021 |
| Microsoft | MAI-Thinking-1 (preview) † | $2.00 | $8.00 | $0.28 |