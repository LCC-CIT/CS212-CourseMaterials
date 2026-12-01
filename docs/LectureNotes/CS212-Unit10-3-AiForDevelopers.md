---
title: Effect of AI on Devs
description: What the future of AI means for software developers
keywords: AI, software development, ethics, security
generator: Typora
author: Brian Bird
---

<h1>How AI Will Affect Software Devs</h1>

**CS212, AI Programming 1**

<h2>Table of Contents</h2>

[TOC]

You are preparing to be a software developer at a time when AI is changing how software gets written. Here are some things to keep in mind.

## The Job Market

- AI coding tools can now do much of the routine coding that used to be done by entry-level programmers, and there are fewer entry-level programming jobs than there were a few years ago.
- The skills that are becoming more valuable are the ones AI is weaker at: breaking a problem down, designing a solution, testing, reviewing code, understanding what users need, and knowing the domain (healthcare, finance, etc.) that the software is for.
- Learning to use AI coding tools well is now part of being a developer, but you still need to understand the code well enough to know when the AI is wrong.

## You Are Responsible for Your Code

- Treat AI-generated code like code from a stranger on the internet: read it, test it, and check it for security problems before you use it.
- AI tools sometimes suggest packages that don't exist. Attackers register these made-up package names and fill them with malware, so check that a package is real and trustworthy before you install it.
- Give credit to AI when it helps you, in your code comments, commit messages, or documentation, and check your employer's policy on using AI tools.

## Security and Privacy

- **Prompt injection**: When an LLM reads text from a web page, file, or email, that text might contain instructions that take over your app. This is especially dangerous when the LLM can use tools, like the MCP tools you used in week 9. See the [OWASP Top 10 for LLM Applications](https://owasp.org/www-project-top-10-for-large-language-model-applications/).
- Never put API keys or passwords in your code or in prompts. Keep them in environment variables or a secrets manager.
- Be careful about sending users' personal data to an AI API. It leaves your control and may be logged or stored by the AI company.

## Bias in the Models You Build

- A model is only as fair as the data it was trained on. When you train a model, like the classifiers you trained this term, ask who is missing or under-represented in your training data.
- Test your model's accuracy separately for different groups of users, not just its overall accuracy.

## Energy and Cost

- Every API call uses energy and costs money. Choosing a model is an engineering decision, just like choosing an algorithm.
- Use the smallest model that does the job well, save (cache) responses you will need again, and don't send more text in a prompt than you need to.

## Laws and Professional Ethics

- Laws like the [EU AI Act](https://artificialintelligenceact.eu/implementation-timeline/) put requirements on the companies and developers who build AI systems, not just on the people who use them.
- The [ACM Code of Ethics](https://www.acm.org/code-of-ethics) is a good guide for the professional responsibilities of anyone who works in computing.

## References

[OWASP Top 10 for LLM Applications](https://owasp.org/www-project-top-10-for-large-language-model-applications/)&mdash;OWASP Foundation.

[EU AI Act Implementation Timeline](https://artificialintelligenceact.eu/implementation-timeline/)&mdash;Future of Life Institute.

[ACM Code of Ethics and Professional Conduct](https://www.acm.org/code-of-ethics)&mdash;Association for Computing Machinery.



*Claude Opus 5.5 (2026) was used to draft these notes.*

---

[![Creative Commons License](https://i.creativecommons.org/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/) AI Programming 1 lecture notes by [Brian Bird](https://profbird.dev), written in <time>2026</time>, are licensed under a [Creative Commons Attribution-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-sa/4.0/). 

---

