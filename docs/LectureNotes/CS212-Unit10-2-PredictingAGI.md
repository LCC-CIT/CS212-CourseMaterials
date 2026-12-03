---
title: Predicting AGI
description: What AGI is, how we measure AI capability, and when AGI might arrive
keywords: AI, AGI, superintelligence, benchmarks, perplexity, singularity
generator: Typora
author: Brian Bird
---

<h1>Future of AI&mdash;Predicting AGI</h1>

**CS212, AI Programming 1**

<h2>Table of Contents</h2>

[TOC]

## What Is AGI?

**Artificial general intelligence (AGI)** is AI that can do most of the thinking work that people can do and do it as well as (or better than) people can. Today's AI is very good at some tasks (writing code, answering questions, playing chess) and surprisingly bad at others. For example, today's AI:

- Can't keep learning from experience the way people do. Once a model is trained, it doesn't remember what it learned from one conversation to the next unless it's given notes to read.

- Makes things up (hallucinates) and often doesn't know when it's wrong.

- Has struggled with puzzles that are new to it, even ones a child could solve after seeing a couple of examples.  
  For example, the [ARC-AGI](https://arcprize.org/) puzzles show a few pairs of before-and-after grids, like the one below, and you have to figure out the rule and apply it to a new grid. Here the rule is "fill the inside of each closed shape," but every ARC-AGI puzzle uses a different rule. People can usually figure out the rules quickly, but AI models had a much harder time. When ARC-AGI-2 came out in 2025, the best AI models solved less than 5% of its puzzles. By late 2026, the best models solved over 90%, but it cost them thousands of dollars of computing time. A newer, harder version, ARC-AGI-3, uses interactive games. You can [try the puzzles yourself](https://arcprize.org/play).

  ```
  Before        After
  . . . . .     . . . . .
  . X X X .     . X X X .
  . X . X .     . X O X .
  . X X X .     . X X X .
  . . . . .     . . . . .
  ```

- Has trouble with long projects that take many steps over days or weeks, without a person checking its work.

- Can't reliably do most physical tasks in the real world, like cleaning up a messy kitchen or fixing a leaky faucet. AI-powered robots are far behind chatbots.

AGI would be good at nearly all of the tasks people can do, including learning new tasks on its own.

### Differing Definitions of AGI

There is no single agreed-on definition. Here are a few that are often cited:

- **OpenAI's charter**: "highly autonomous systems that outperform humans at most economically valuable work."
- **Google DeepMind** proposed [Levels of AGI](https://arxiv.org/abs/2311.02462) (2023), comparing an AI to skilled adults:

  | Level        | Performance compared to skilled adults |
  | ------------ | -------------------------------------- |
  | 1. Emerging  | Equal to or somewhat better than an unskilled person |
  | 2. Competent | Better than at least 50% of skilled adults |
  | 3. Expert    | Better than at least 90% of skilled adults |
  | 4. Virtuoso  | Better than at least 99% of skilled adults |
  | 5. Superhuman | Better than 100% of humans |

  By this scale, today's chatbots are "Emerging AGI": they can do a very wide range of tasks, but not yet as well as most skilled people.

#### Related Terms

- **Artificial superintelligence (ASI)**, or just **superintelligence**: AI that is <u>far smarter than the best humans in nearly every area</u>. A stage of AI development that comes after AGI. This is the term AI companies are using more and more as their long-term goal. For example, Meta named its AI research group Meta Superintelligence Labs in 2025.
- **Recursive self-improvement (RSI)**: AI that can design better AI on its own (autonomously) so that each new version designs a better one. This could lead to an "intelligence explosion," a term coined by the mathematician I. J. Good in 1965. Today, AI already *helps* researchers build new AI models, but people still direct the work. RSI is one possible way to get from AGI to superintelligence, but it isn't part of the definition of either one.
- **The Singularity**: Ray Kurzweil's term for the point when AI becomes smarter than humans and technology starts to advance so fast that we can't predict what comes after.
- **Powerful AI** and **transformative AI**: Terms some researchers use instead of AGI, because they describe what AI can *do* (for example, compress decades of scientific progress into a few years) rather than how "intelligent" it is.

Because the definitions are fuzzy, people who predict *when* AGI will arrive are often predicting different things.

## How Do We Measure AI Capability?

Before we can predict when AI will reach human level, we need ways to measure how capable it is now. There are several kinds of measurements, and each one tells only part of the story.

### Computing Power (Hardware)

One way to compare AI with the human brain is by raw computing speed: how many operations per second the hardware can do. This is measured in Tera Operations per Second (TOPs), 1 x 10<sup>12</sup> operations per second, or in FLOPS (floating-point operations per second).

#### What is the Computing Power of the Brain?

#### Estimation Range for Brain’s Computing Power

1. Neural Activity Basis:
   - The brain has roughly 86 billion neurons, each with an average of 1,000 to 10,000 synaptic connections.
   - Neurons communicate through electrical and chemical signals, firing at rates ranging from 0.1 to 200 Hz.
   - Researchers' estimates range from about 10<sup>13</sup> to 10<sup>17</sup> operations per second. A detailed 2020 report by Joe Carlsmith for Open Philanthropy concluded that about 10<sup>15</sup> operations per second (1 peta operation per second, or PetaOp) is probably enough to match the brain.
2. Energy Efficiency:
   - The human brain uses about 20 watts of power, making it incredibly energy-efficient compared to current computers.
   - Equivalent digital systems today require far more energy to approach even a fraction of the brain’s capability.
3. Translation to TOPs:
   - To express this in terms of tera operations per second, the best guess for the brain’s performance is about 1,000 TOPs, though it could be as high as 100,000 TOPs.

#### Challenges in Precise Estimation

The estimates cover a wide range because they multiply together several numbers that are each uncertain:

- **The number of synapses**: 86 billion neurons with 1,000 to 10,000 connections each is roughly 100 trillion to 860 trillion synapses.
- **How often neurons fire**: Neurons *can* fire up to about 200 times a second, but on average most fire only about once a second or less. The brain doesn't have enough energy to run all its neurons at full speed. In fact, the brain's energy budget means that only about 1% of the neurons in the cortex can be highly active at the same time ([Lennie, 2003](https://doi.org/10.1016/S0960-9822%2803%2900135-0)).
- **How much computing each synapse event is worth**: If each signal crossing a synapse counts as one operation, you get the low end of the range. If the chemistry inside synapses and neurons does important computing too, each event could be worth many operations.

This is why the high end of the range isn't a good estimate. It assumes that neurons fire much more often than they really do, and that each synapse event needs many operations.

Other challenges:

- Different Architectures:
  Biological neurons and digital processors operate fundamentally differently. The brain excels at massively parallel processing, pattern recognition, and adaptability, while computers are optimized for linear and high-speed calculations.
- Analog vs. Digital:
  The brain processes information in an analog-like, probabilistic manner, while computers are digital and deterministic. Defining “operation” in the context of the brain isn’t straightforward. Neural spikes, synaptic events, or high-level cognitive processes may all be considered operations, but they differ vastly in complexity.

#### Context with Modern AI Hardware

- NVIDIA’s B200 GPU, widely used in AI data centers today, can perform about 4,500 TOPs (using 8-bit numbers) for specialized tasks like deep learning, but it uses about 1,000 watts of power. GPUs are still far behind the brain in terms of generality and efficiency.
- The fastest supercomputers, such as El Capitan, reach more than an exaflop (10<sup>18</sup> operations per second), but they use tens of megawatts of power, compared to the brain's 20 watts. El Capitan is owned by the U.S. Department of Energy and is at Lawrence Livermore National Laboratory in Livermore, California, where it is used mainly for nuclear weapons research.

#### Conclusion: Brain vs. AI Hardware

The human brain’s computing power is probably about 1,000 TOPs, and possibly up to 100,000 TOPs. By the best guess, a single B200 GPU already matches the brain’s raw computing speed, which shows that raw speed isn’t what’s holding AI back. The brain’s qualitative capabilities, adaptability, and energy efficiency far surpass those of current artificial systems. These differences highlight the significant challenges in replicating human cognition through AI.

### Training Compute and Model Size

Two other common measures describe how big a model is:

- **Training compute**: The total number of calculations used to train a model, measured in FLOP (floating-point operations). The largest models are now trained with more than 10<sup>26</sup> FLOP. According to [Epoch AI](https://epoch.ai/trends), the compute used to train the largest models has grown about 4 to 5 times every year since 2010.
- **Parameters**: The number of weights in the neural network. GPT-2 (2019) had 1.5 billion parameters. Today's largest models are estimated to have trillions.

Researchers discovered **scaling laws** ([Kaplan et al., 2020](https://arxiv.org/abs/2001.08361)): when you train a bigger model on more data with more compute, its performance gets better in a predictable way. This is a big reason why AI companies are building such huge data centers, and why many people expect AI to keep improving.

But scaling has **diminishing returns**. Making a model 10 times better takes far more than 10 times the compute. Instead, each time you multiply the training compute by 10, the model gets better by only about the same fixed *amount*. For example, suppose 10 times more compute lowers the model's error by one step. To get the next step of the same size, you need 100 times the original compute, and the step after that needs 1,000 times. Each step forward costs about 10 times as much as the last one. There are other limits too:

- **Data**: Bigger models need more training data. Researchers found that many early LLMs were too big for the amount of data they were trained on, and that a smaller model trained on more data can do better for the same cost ([Hoffmann et al., 2022](https://arxiv.org/abs/2203.15556)). But AI companies have already used most of the high-quality text on the internet, and [Epoch AI estimates](https://arxiv.org/abs/2211.04325) that the supply of public human-written text will be used up sometime between 2026 and 2032.  
  When there isn't enough new text, AI companies try other ways to get training data:
  - **Reuse the same data**: Training on the same text a few times works almost as well as using new text, but repeating it many more times helps less and less ([Muennighoff et al., 2023](https://arxiv.org/abs/2305.16264)).
  - **Use other kinds of data**: Images, video, audio, and private data that isn't on the public web, such as books, news archives, and other content that AI companies pay to license.
  - **Synthetic data**: Text written by AI models, such as practice problems with worked solutions. This can work well when the answers can be checked (like math or code). But if models are trained over and over on text from other models, without enough real human text mixed in, they can get worse, a problem called *model collapse* ([Shumailov et al., 2024](https://www.nature.com/articles/s41586-024-07566-y)).
- **Cost and power**: Training the largest models costs billions of dollars and needs as much electricity as a small city.

Because of these limits, AI companies have turned to other ways to make models smarter, not just bigger. For example, *reasoning models* (starting with OpenAI's o1 in 2024) spend more computing time "thinking" through a problem step by step before they answer, and they are trained with reinforcement learning to solve problems that have clear right answers, like math and coding problems.

Bigger isn't the same as smarter, so we also need to measure what a model can actually do.

### Perplexity

**Perplexity** measures how well a language model predicts text. Remember that an LLM generates text one token at a time, by predicting the probability of each possible next token. To measure perplexity, we give the model some text it hasn't seen before and check what probability it gave to each token that actually came next.

- A **lower** perplexity is better. It means the model was less "perplexed" (surprised) by the text.
- A perplexity of 1 would mean the model predicted every token perfectly, with 100% confidence.
- A perplexity of 10 means that, on average, the model was as uncertain as if it were choosing between 10 equally likely tokens each time.

Here's how to calculate perplexity: take the natural log of each probability, average them, make the result positive, and raise *e* to that power. This Python example compares two models predicting the words after "The" in "The cat sat on the mat":

```python
import math

# The probability each model gave to the correct next word
# in the sentence "The cat sat on the mat"
good_model = [0.20, 0.30, 0.60, 0.90, 0.50]
weak_model = [0.05, 0.10, 0.20, 0.30, 0.10]

def perplexity(probabilities):
    total = 0.0
    for p in probabilities:
        total = total + math.log(p)
    average = total / len(probabilities)
    return math.exp(-average)

print("Good model perplexity:", round(perplexity(good_model), 1))
print("Weak model perplexity:", round(perplexity(weak_model), 1))
# Output:
# Good model perplexity: 2.3
# Weak model perplexity: 8.0
```

Perplexity is very useful to AI developers for comparing models while training them, but it has limits. It only measures how well a model predicts text, not whether it can reason, solve problems, or tell the truth. Also, perplexity can only be compared between models that break text into tokens the same way.

### Benchmarks

A **benchmark** is a standard set of test questions or tasks. Every model takes the same test, so their scores can be compared. Here are some important ones:

| Benchmark | What it tests |
| --------- | ------------- |
| [MMLU](https://arxiv.org/abs/2009.03300) (2020) | Multiple-choice questions on 57 subjects, from high school to professional level |
| [GPQA Diamond](https://arxiv.org/abs/2311.12022) (2023) | Very hard graduate-level science questions. PhD experts score only about 65% in their own field. |
| [Humanity's Last Exam](https://lastexam.ai/) (2025) | 2,500 questions at the frontier of human knowledge, written by experts to be as hard as possible for AI |
| [FrontierMath](https://epoch.ai/frontiermath) (2024) | Original research-level math problems that take expert mathematicians hours or days |
| [SWE-bench Verified](https://www.swebench.com/) (2024) | Fixing real bugs from real open-source Python projects on GitHub |
| [ARC-AGI](https://arcprize.org/) (2019&ndash;2026) | Visual puzzles that are easy for people but hard for AI, testing whether AI can learn new skills from a few examples |

Here are some recent scores for the top models from three leading AI companies (as of late 2026):

| Benchmark | Claude Fable 5.2 (Anthropic) | GPT-6.2 Astra (OpenAI) | Gemini 4 Carbon (Google) |
| --------- | ---------------------------- | ---------------------- | ------------------------ |
| GPQA Diamond | Not reported | [97.0%](https://deploymentsafety.openai.com/gpt-6-2-astra-sol) | Not reported |
| Humanity's Last Exam (with tools) | [74.2%](https://www.anthropic.com/claude-fable-and-mythos-5-2) | Not reported | Not reported |
| FrontierSWE v2 (coding tasks done by an AI agent) | [69.9%](https://www.anthropic.com/claude-fable-and-mythos-5-2) | Not reported | [61.2%](https://deepmind.google/models/gemini/) |
| ARC-AGI-2 (tested by the ARC Prize Foundation) | [93.8%](https://arcprize.org/results/anthropic-claude-fable-5-2) | [95.8%](https://arcprize.org/results/openai-gpt-6-2-astra) | [94.2%](https://arcprize.org/results/google-gemini-4-carbon) |

Notice that only ARC-AGI-2 has scores for all three models, and it's the only one tested by an independent organization. The other scores were reported by the AI companies themselves, and each company chooses which benchmarks to report. Older benchmarks like MMLU aren't reported at all anymore, because every top model gets nearly all of the questions right.

Benchmarks have some problems:

- **Saturation**: AI improves so quickly that benchmarks get "used up." When MMLU came out in 2020, the best model scored about 44%. Within a few years, top models scored over 90%, so MMLU can no longer tell them apart. That's why harder benchmarks, like Humanity's Last Exam, keep being created.
- **Contamination**: If the test questions end up on the internet, they can end up in the model's training data. Then the model may have memorized the answers instead of figuring them out.
- **Teaching to the test**: Companies may tune their models to do well on popular benchmarks, which may not reflect how useful the models are in real life.

### Human Preference

[LMArena](https://lmarena.ai/) (formerly Chatbot Arena) shows people the answers from two anonymous models side by side and asks them which one is better. From millions of these votes, it ranks the models using an Elo rating, the same kind of rating system used to rank chess players. This measures what real users prefer, but people may prefer answers that are longer, friendlier, or more confident, not necessarily more correct.

### Real-World Tasks

Newer measures test whether AI can do real work:

- **Task length**: [METR](https://arxiv.org/abs/2503.14499) measures the length of tasks (measured by how long they take a human expert) that an AI agent can complete successfully half of the time. In 2019, AI could only do tasks that take a person a few seconds. By 2026, the best models could do some tasks that take a person more than a full workday. This *time horizon* doubled about every 7 months from 2019 to 2025, and it has been doubling even faster since then.
- **Economically valuable work**: OpenAI's [GDPval](https://openai.com/index/gdpval/) (2025) has AI do real work tasks from 44 occupations, like writing a legal brief or a nursing care plan, and has experts in those jobs compare the AI's work to work done by people.

These measures connect most directly to definitions of AGI like OpenAI's, which are about doing economically valuable work.

### The Turing Test

In 1950, Alan Turing proposed that if a person chatting by text can't tell a computer from a human, the computer should be considered intelligent. In 2025, researchers at UC San Diego found that [people chatting with GPT-4.5 judged it to be human 73% of the time](https://arxiv.org/abs/2503.23674), more often than they picked the real human. Most AI researchers don't think passing the Turing test means AI has reached AGI, though. Being able to sound human is not the same as being able to do what humans can do.

### Summary: Comparing the Measures

This table compares estimates for the human brain with the most capable AI models as of late 2026. The top AI model is **Anthropic's Claude Fable 5.2** (released November 2026), the public version of the model Anthropic calls Claude Mythos 5.2 (which has fewer safeguards and is only available to approved organizations). Where Fable 5.2 hasn't been measured, the table uses the best model that has.

| Measure | Human brain (estimate) | Top AI model (late 2026) |
| ------- | ---------------------- | ------------------------ |
| Computing power (TOPs) | About 1,000 TOPs (best guess), possibly up to 100,000 TOPs, using about 20 watts | Not disclosed. Estimate: training uses 100,000 or more GPUs, roughly 500 million TOPs in total. Running one copy of a model takes a server of about 8 GPUs, roughly 36,000 TOPs (a single B200 GPU does about 4,500 TOPs using about 1,000 watts). |
| Training compute | About 10<sup>24</sup> operations (possibly up to 10<sup>26</sup>) to "train" a brain over the first 20 years of life[^brain-train] | Not disclosed. Estimate: about 10<sup>27</sup> FLOP. Epoch AI estimates that OpenAI's GPT-6 Astra (2026) used about 9 x 10<sup>26</sup> FLOP, the largest known training run. |
| Parameters | About 100 trillion to 860 trillion synapses (connections between neurons) | Not disclosed. Estimate: roughly 1 trillion to 5 trillion parameters, though outside estimates vary widely. The largest open-weight models, whose sizes are published, have more than 1 trillion. |
| Perplexity | People are worse at predicting the next word than even small LLMs. When guessing the next token, people were right 29% of the time, compared to 56% for GPT-3 ([Shlegeris et al., 2022](https://arxiv.org/abs/2212.11281)). | Not published by AI companies. Estimate: in the single digits on typical web text. For comparison, a 6-billion-parameter model from 2021 (GPT-J) had a perplexity of about 5 on a large collection of web and book text (the Pile). |
| Benchmarks | GPQA Diamond: PhD experts score about 65% in their own field. ARC-AGI-2: every puzzle was solved by at least two people in two tries or less. | Humanity's Last Exam (with tools): 74.2% (Fable 5.2). ARC-AGI-2: 93.8% (Fable 5.2) and 95.8% (GPT-6.2 Astra). ARC-AGI-3: 81.2% (Fable 5.2). |
| Human preference | Not applicable | Elo rating of about 1,530 (Google's Gemini 4 Carbon led LMArena in November 2026). The leader changes every few weeks. |
| Real-world tasks (METR time horizon) | Human experts are the yardstick. METR has skilled professionals do each task and records how long it takes them, from seconds to days. People can also complete projects that take weeks or months. | About 27 hours (late 2026): the best models succeed about half the time on programming tasks that take a skilled human expert about 27 hours to do.[^time-horizon] This doubles about every 3.6 months. |
| Turing test | In the 2025 study, when paired with GPT-4.5, the real human was picked as the human only 27% of the time | GPT-4.5 was picked as the human 73% of the time |

[^brain-train]: This is a rough calculation: about 10<sup>15</sup> operations per second (possibly up to 10<sup>17</sup>) times about 630 million seconds in 20 years.

[^time-horizon]: The *time horizon* is the length of task, measured by how long it takes a human expert, that an AI can complete successfully half of the time. The 27 hours is how long the task takes a *person*, not the AI, which usually finishes much faster. The AI succeeds more often on shorter tasks and less often on longer ones, and its time horizon for succeeding 80% of the time is much shorter. These tasks are mostly software tasks whose results can be checked automatically, so they don't cover all kinds of work.

## Exponential Growth

Most measures of AI capability have been growing *exponentially*: doubling over and over on a regular schedule. Humans aren't good at understanding exponential growth, which is one reason AI progress keeps surprising people.

### Rice on a Chessboard

The story of rice grains on a chessboard is a famous illustration of exponential growth, often referred to as the "rice (or wheat) and chessboard problem". Here's how the story goes:

A wise ruler wanted to reward a servant for an act of extraordinary bravery. The servant requested the following: "Master, I ask you for just one thing. Take your chessboard and place on the first square one grain of rice. On the second day, place on the second square 2 grains for me to take home. On the third day, cover the third square with four grains for me to take. Each day double the number of grains you give me until you have placed rice on every square of the chessboard. Then my reward will be complete."

The ruler, thinking this was a small price to pay, agreed. However, the power of exponential growth soon became apparent. By the time the ruler reached the 64th square, he owed the servant over 18 quintillion (18 X 10<sup>18</sup>) grains of rice! That's approximately  350 billion tons of rice!

This story illustrates the concept of exponential growth, showing how small quantities can quickly become extraordinarily large when they're repeatedly doubled. It's particularly relevant to concepts like Moore's Law and to AI progress.

### Moore's Law

Moore's Law is an empirical observation named after Gordon Moore, the co-founder of Fairchild Semiconductor and Intel. Here are some key points about it:

- **Observation**: Moore's Law is the observation that the number of transistors in an integrated circuit (IC) doubles approximately every two years.
- **Historical Trend**: Rather than a law of physics, it is an empirical relationship linked to gains from experience in production.
- **Impact**: This trend has led to rapid improvements in computing speed, efficiency, and cost, as well as related technologies like artificial intelligence.
- **Origins**: In 1965, Moore posited a doubling every year in the number of components per integrated circuit, and projected this rate of growth would continue for at least another decade. In 1975, he revised the forecast to doubling every two years.
- **End of Moore's Law**: According to MIT Professor Charles Leiserson, Moore’s Law, which predicted the doubling of transistors every two years, has been over since 2016.

Moore's Law has been used in the semiconductor industry to guide long-term planning and to set targets for research and development, thus functioning to some extent as a self-fulfilling prophecy. Despite its end, the number of transistors in a chip continues to increase, partly because chip makers now put more than one die in a chip.[^die] For example, NVIDIA's B200 GPU (2024), used in AI data centers, has 208 billion transistors on two dies, compared to 80 billion on the single die of the H100 GPU it replaced (2022). For comparison, each compute die in AMD's Ryzen 9000 desktop CPUs (2024) has about 8.3 billion transistors.

[^die]: A *die* is a single piece of silicon with a circuit on it. A *chip* is the package you install on a circuit board, and it can contain one die or several dies connected together. Dies can't be made bigger than about 800 mm<sup>2</sup> (the limit of the equipment that makes them), so putting several dies in one chip is how manufacturers keep adding transistors.

### What Happens When Growth Keeps Doubling?

If a measure of AI capability, like METR's time horizon, keeps doubling every few months, it doesn't take many doublings to go from tasks that take a few minutes to tasks that take weeks. That's why some forecasters <u>expect AGI soon</u>. Others point out that <u>exponential trends can't continue forever</u>: they eventually run into limits, like the cost of building data centers, the supply of electricity and computer chips, and the amount of high-quality training data.

## When Will AGI Arrive?

### Ray Kurzweil's Prediction: The Singularity

Ray Kurzweil (born in 1948), a futurist and inventor who joined Google in 2012, made some of the best-known predictions about when AI would reach human level. In *The Singularity Is Near* (2005), and again in *The Singularity Is Nearer* (2024), he predicted that:

- **By 2029**, a computer will pass the Turing test and reach human-level intelligence.
- **By 2045**, the **Singularity** will arrive: <u>machine intelligence will be vastly more powerful than all human intelligence combined</u>, and humans will merge with machines.

Kurzweil bases this on his <u>*law of accelerating returns*</u>: technology improves exponentially, so progress keeps getting faster. He is an optimist who expects the Singularity to cure diseases, extend human lifespans, end poverty, and greatly expand human intelligence through brain-computer interfaces.

### Other Predictions

Many people now expect AGI much sooner than they did just a few years ago:

- **AI company leaders**: In early 2025, Sam Altman wrote that OpenAI was confident it knew how to build AGI. Dario Amodei has said that "powerful AI" could arrive as early as 2026 or 2027. In March 2025, Demis Hassabis estimated that AGI is 5 to 10 years away (2030 to 2035).
- **Surveys of AI researchers**: In a [2023 survey of 2,778 AI researchers](https://arxiv.org/abs/2401.02843), the average estimate was a 50% chance that AI could do every task better and more cheaply than humans by 2047. That was 13 years earlier than the same survey found just one year before.
- **Forecasting websites**: On [Metaculus](https://www.metaculus.com/questions/5121/date-of-artificial-general-intelligence/), where people compete to make accurate predictions, the average forecast for the first general AI system was around 2030 as of late 2026, decades sooner than forecasters expected in 2020.
- **Skeptics**: Yann LeCun and others argue that today's LLMs are missing key abilities, like understanding the physical world, remembering, and planning, and that reaching AGI will take new breakthroughs, not just bigger models.

Caveat: AI company leaders have a financial interest in convincing investors that AGI is close, and that each of these predictions uses a different definition of AGI.

### A Warning: Superintelligence Could Lead to Human Extinction

Most predictions are about *when* AGI will arrive. Eliezer Yudkowsky and Nate Soares, of the Machine Intelligence Research Institute, focus on what happens next. In their 2025 book, *If Anyone Builds It, Everyone Dies: Why Superhuman AI Would Kill Us All*, they warn about **superintelligence**, AI that is far smarter than humans. They expect it could follow soon after AGI, once AI can help build better AI (possibly through recursive self-improvement (RSI), though their argument applies to superintelligence however it is built).

Their main arguments are:

- **AI is grown, not crafted.** Nobody writes the billions of numbers inside a neural network; they come <u>from training</u>. So nobody can look inside a model and understand or fix its goals.
- **You don't get what you train for.** Training rewards good answers, but the AI may end up wanting things that only loosely match what its trainers intended.
  - **The evolution analogy:**  Evolution "trained" humans only on whether they survived and reproduced, but we ended up wanting things that loosely track that goal, like the taste of sugar. Now we like to eat sweets, which can defeat the original purpose. 
- **Humans would be in the way.** A superintelligent AI wouldn't need to hate us. If it doesn't care about us, we would be competitors for resources, a threat that might shut it down, or just raw material.
- **We would lose, and we only get one try.** Just as people can't beat the best chess programs, humanity couldn't outsmart a superintelligent AI. And if it has the wrong goals, there's no chance to learn from the mistake.

The authors call for an international treaty to stop the development of more powerful AI, enforced by monitoring the powerful computer chips used to train it. Many AI researchers think their conclusion is too extreme, but some leading researchers share their concern. <u>Geoffrey Hinton, for example, has estimated a 10% to 20% chance that AI leads to human extinction within 30 years</u>.


## AI Industry and Thought Leaders on the Future of AI

Not everyone is as optimistic as Kurzweil. Here's how some of the most influential people in AI see its future, grouped from most to least optimistic.

### Optimists: AI Will Make the World Much Better

- **Sam Altman**: CEO of OpenAI.  
  Altman has discussed the potential of AGI to fundamentally alter society, advocating for collaborative efforts to ensure positive outcomes. In his 2025 blog post "The Gentle Singularity," he predicts that superintelligence will arrive gradually and bring a <u>world of abundance</u>.
- **Bill Gates**: Co-founder of Microsoft, philanthropist.  
  Gates is optimistic about the future of AI, particularly in its potential to address global challenges like <u>healthcare, education, and inequality</u>. While acknowledging the possibility of the singularity with its radical benefits, he is more focused on AI’s capacity to enhance human capabilities rather than surpass them.
- **Peter Diamandis**: Founder of XPRIZE.
  As co-founder of Singularity University, Diamandis often speaks about the exponential growth of technology leading to <u>transformative changes</u>.
- **Marc Andreessen**: Venture capitalist and co-creator of Mosaic, one of the first web browsers.  
  In his 2023 essay "Why AI Will Save the World," he argues that AI will <u>make everything better</u> and that fears about it are overblown. He opposes most AI regulation.
- **Yann LeCun**: Winner of the 2018 Turing Award, former chief AI scientist at Meta, and founder of the startup AMI Labs.  
  LeCun says fears that AI will wipe out humanity are nonsense, because we will learn to make AI safe as we build it. He also argues that LLMs will <u>never reach human-level intelligence</u>, and that a different kind of AI, called <u>world models</u>, is needed.

### Mixed: Hopeful, but Worried About the Risks

- **Dario Amodei**: Co-founder and CEO of Anthropic, maker of Claude.  
  In his 2024 essay "Machines of Loving Grace," Amodei describes how AI could <u>compress decades of progress in medicine and science</u> into a few years. But he also warns about serious risks, and in 2025 he estimated there is a <u>25% chance that things go "really, really badly</u>."
- **Demis Hassabis**: Co-founder and CEO of Google DeepMind. He shared the 2024 Nobel Prize in Chemistry for AlphaFold, which predicts the shapes of proteins.  
  Hassabis believes AI could help <u>cure diseases and solve problems like climate change</u>, but he calls for international cooperation and safety standards before AGI arrives.
- **Elon Musk**: CEO of Tesla and SpaceX, and co-founder of Neuralink. In 2026, his AI company, xAI (maker of Grok), merged into SpaceX and is now called SpaceXAI.  
  Musk is more cautious than Kurzweil; he has expressed concerns about advanced AI and the need for regulations to prevent its misuse. He has estimated a <u>10% to 20% chance that AI goes badly</u> for humanity, while still building AI himself. He acknowledges the <u>transformative potential of AI</u> and supports human-AI symbiosis through his Neuralink project.
- **Nick Bostrom**: Philosopher and former director of the Future of Humanity Institute at Oxford University (closed in 2024).  
  As author of *Superintelligence: Paths, Dangers, Strategies* (2014), Bostrom examines the risks and opportunities of superintelligent AI, advocating for ethical considerations in its development. His later book, *Deep Utopia* (2024), looks at what life could be like if AI goes well.

### Pessimists: AI Could Lead to Disaster

- **Geoffrey Hinton**: One of the "godfathers of AI," winner of the 2018 Turing Award and the 2024 Nobel Prize in Physics.  
  Hinton left Google in 2023 so he could speak freely about the dangers of AI. He has estimated a 10% to 20% chance that AI leads to human extinction within 30 years.
- **Yoshua Bengio**: Another "godfather of AI" and 2018 Turing Award winner.  
  Bengio led the *International AI Safety Report* and started LawZero, a nonprofit working on AI that is safe by design.
- **Max Tegmark**: MIT physicist and founder of the Future of Life Institute.  
  Tegmark explores AI futures, including scenarios where advanced AI reshapes human life. He discusses these ideas in his book *Life 3.0*. His institute organized open letters calling for a pause on the most powerful AI (2023) and a ban on developing superintelligence until it can be done safely (2025).
- **Eliezer Yudkowsky**: Co-founder of the Machine Intelligence Research Institute.  
  Yudkowsky is the most pessimistic of all. His 2025 book with Nate Soares, *If Anyone Builds It, Everyone Dies*, argues that superhuman AI built with today's methods would almost certainly wipe out humanity.

## References

### AGI and Its Definitions

[Artificial general intelligence](https://en.wikipedia.org/wiki/Artificial_general_intelligence)&mdash;Wikipedia.

[Superintelligence](https://en.wikipedia.org/wiki/Superintelligence)&mdash;Wikipedia.

[Technological singularity](https://en.wikipedia.org/wiki/Technological_singularity)&mdash;Wikipedia. Covers I. J. Good's "intelligence explosion" and Kurzweil's Singularity.

[OpenAI Charter](https://openai.com/charter/)&mdash;OpenAI.

[Mark Zuckerberg Announces Creation of Meta Superintelligence Labs. Read the Memo](https://www.nbcnewyork.com/news/business/money-report/mark-zuckerberg-announces-creation-of-meta-superintelligence-labs-read-the-memo/6320911/)&mdash;CNBC, 2025.

[Levels of AGI for Operationalizing Progress on the Path to AGI](https://arxiv.org/abs/2311.02462)&mdash;Meredith Ringel Morris et al., Google DeepMind, 2023.

### Measuring AI Capability

[How Much Computational Power Does It Take to Match the Human Brain?](https://www.openphilanthropy.org/research/how-much-computational-power-does-it-take-to-match-the-human-brain/)&mdash;Joe Carlsmith, Open Philanthropy, 2020.

[The Cost of Cortical Computation](https://doi.org/10.1016/S0960-9822%2803%2900135-0)&mdash;Peter Lennie, *Current Biology*, 2003.

[Nvidia's next-gen AI GPU revealed: Blackwell B200 GPU delivers up to 20 petaflops of compute](https://www.tomshardware.com/pc-components/gpus/nvidias-next-gen-ai-gpu-revealed-blackwell-b200-gpu-delivers-up-to-20-petaflops-of-compute-and-massive-improvements-over-hopper-h100)&mdash;Tom's Hardware, 2024.

[El Capitan (supercomputer)](https://en.wikipedia.org/wiki/El_Capitan_%28supercomputer%29)&mdash;Wikipedia.

[Machine Learning Trends](https://epoch.ai/trends)&mdash;Epoch AI.

[Data on AI Models](https://epoch.ai/data/ai-models)&mdash;Epoch AI. Training compute estimates for notable models.

[Scaling Laws for Neural Language Models](https://arxiv.org/abs/2001.08361)&mdash;Jared Kaplan et al., OpenAI, 2020.

[Training Compute-Optimal Large Language Models](https://arxiv.org/abs/2203.15556)&mdash;Jordan Hoffmann et al., DeepMind, 2022.

[Will We Run Out of Data? Limits of LLM Scaling Based on Human-Generated Data](https://arxiv.org/abs/2211.04325)&mdash;Pablo Villalobos et al., Epoch AI, 2024.

[Scaling Data-Constrained Language Models](https://arxiv.org/abs/2305.16264)&mdash;Niklas Muennighoff et al., 2023.

[AI Models Collapse When Trained on Recursively Generated Data](https://www.nature.com/articles/s41586-024-07566-y)&mdash;Ilia Shumailov et al., *Nature*, 2024.

[Learning to Reason with LLMs](https://openai.com/index/learning-to-reason-with-llms/)&mdash;OpenAI, 2024. Introduces o1, the first reasoning model.

[Perplexity](https://en.wikipedia.org/wiki/Perplexity)&mdash;Wikipedia.

[Language Models Are Better Than Humans at Next-Token Prediction](https://arxiv.org/abs/2212.11281)&mdash;Buck Shlegeris et al., 2022.

[Cerebras-GPT: Open Compute-Optimal Language Models Trained on the Cerebras Wafer-Scale Cluster](https://arxiv.org/abs/2304.03208)&mdash;Nolan Dey et al., Cerebras, 2023. Table 2 gives GPT-J's loss on the Pile test set (1.613), which is a perplexity of about 5.

[Measuring Massive Multitask Language Understanding](https://arxiv.org/abs/2009.03300)&mdash;Dan Hendrycks et al., 2020. The MMLU benchmark.

[GPQA: A Graduate-Level Google-Proof Q&A Benchmark](https://arxiv.org/abs/2311.12022)&mdash;David Rein et al., 2023.

[Humanity's Last Exam](https://arxiv.org/abs/2501.14249)&mdash;Long Phan et al., Center for AI Safety and Scale AI, 2025.

[FrontierMath: A Benchmark for Evaluating Advanced Mathematical Reasoning in AI](https://arxiv.org/abs/2411.04872)&mdash;Elliot Glazer et al., Epoch AI, 2024.

[SWE-bench: Can Language Models Resolve Real-World GitHub Issues?](https://arxiv.org/abs/2310.06770)&mdash;Carlos E. Jimenez et al., 2023.

[ARC Prize Leaderboard](https://arcprize.org/leaderboard)&mdash;ARC Prize Foundation.

[Introducing Claude Fable 5.2 and Claude Mythos 5.2](https://www.anthropic.com/claude-fable-and-mythos-5-2)&mdash;Anthropic, 2026. Benchmark results for the top model in the summary table.

[Measuring AI Ability to Complete Long Software Tasks](https://arxiv.org/abs/2503.14499)&mdash;METR, 2025.

[GDPval](https://openai.com/index/gdpval/)&mdash;OpenAI, 2025.

[Large Language Models Pass the Turing Test](https://arxiv.org/abs/2503.23674)&mdash;Cameron Jones and Benjamin Bergen, UC San Diego, 2025.

### Exponential Growth

[Wheat and chessboard problem](https://en.wikipedia.org/wiki/Wheat_and_chessboard_problem)&mdash;Wikipedia.

[Moore's law](https://en.wikipedia.org/wiki/Moore's_law)&mdash;Wikipedia.

[What is Moore's Law?](https://ourworldindata.org/moores-law)&mdash;Our World in Data.

[The Death of Moore's Law: What it means and what might fill the gap](https://cap.csail.mit.edu/death-moores-law-what-it-means-and-what-might-fill-gap-going-forward)&mdash;MIT CSAIL. Charles Leiserson on the end of Moore's Law.

[AMD's Zen 5 chips pack in 8.315 billion transistors per compute die, a 28% increase in density](https://www.tomshardware.com/pc-components/cpus/amds-zen-5-chips-pack-in-8315-billion-transistors-per-compute-die-a-28-increase-in-density)&mdash;Tom's Hardware, 2024.

### Predicting AGI

[The Singularity Is Near](https://en.wikipedia.org/wiki/The_Singularity_Is_Near)&mdash;Wikipedia.

[The Singularity Is Nearer](https://en.wikipedia.org/wiki/The_Singularity_Is_Nearer)&mdash;Wikipedia.

[Reflections](https://blog.samaltman.com/reflections)&mdash;Sam Altman, 2025. "We are now confident we know how to build AGI."

[Machines of Loving Grace](https://www.darioamodei.com/essay/machines-of-loving-grace)&mdash;Dario Amodei, 2024.

[AI That Can Match Humans at Any Task Will Be Here in Five to 10 Years, Google DeepMind CEO Says](https://www.nbcnews.com/business/business-news/ai-can-match-humans-task-will-five-10-years-google-deepmind-ceo-says-rcna196771)&mdash;NBC News, 2025.

[Thousands of AI Authors on the Future of AI](https://arxiv.org/abs/2401.02843)&mdash;Katja Grace et al., 2024.

[If Anyone Builds It, Everyone Dies](https://ifanyonebuildsit.com/)&mdash;Eliezer Yudkowsky and Nate Soares, 2025. The book's website.

### Thought Leaders on the Future of AI

[The Gentle Singularity](https://blog.samaltman.com/the-gentle-singularity)&mdash;Sam Altman, 2025.

[Why AI Will Save the World](https://a16z.com/ai-will-save-the-world/)&mdash;Marc Andreessen, 2023.

[Yann LeCun's AMI Labs Raises $1.03 Billion to Build World Models](https://techcrunch.com/2026/03/09/yann-lecuns-ami-labs-raises-1-03-billion-to-build-world-models/)&mdash;TechCrunch, 2026.

[Amodei on AI: "There's a 25% Chance That Things Go Really, Really Badly"](https://www.axios.com/2025/09/17/anthropic-dario-amodei-p-doom-25-percent)&mdash;Axios, 2025.

[Elon Musk Says There's a 10% to 20% Chance That AI 'Goes Bad'](https://fortune.com/2024/10/30/elon-musk-ai-could-go-bad-existential-threat-xai-fundraising/)&mdash;Fortune, 2024.

[SpaceXAI](https://en.wikipedia.org/wiki/SpaceXAI)&mdash;Wikipedia. How xAI merged into SpaceX in 2026.

[Superintelligence: Paths, Dangers, Strategies](https://en.wikipedia.org/wiki/Superintelligence:_Paths,_Dangers,_Strategies)&mdash;Wikipedia. Nick Bostrom's 2014 book.

[Geoffrey Hinton](https://en.wikipedia.org/wiki/Geoffrey_Hinton)&mdash;Wikipedia. Includes his estimate of a 10% to 20% chance of human extinction.

[International AI Safety Report](https://internationalaisafetyreport.org/)&mdash;Chaired by Yoshua Bengio, 2025.

[Life 3.0](https://en.wikipedia.org/wiki/Life_3.0)&mdash;Wikipedia. Max Tegmark's 2017 book.

[Pause Giant AI Experiments: An Open Letter](https://futureoflife.org/open-letter/pause-giant-ai-experiments/)&mdash;Future of Life Institute, 2023.

[Statement on Superintelligence](https://superintelligence-statement.org/)&mdash;Future of Life Institute, 2025.




*GPT-4 and GPT-4o were used to draft parts of these notes and Claude Opus 5.5 for revisions.*

---

[![Creative Commons License](https://i.creativecommons.org/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/) AI Programming 1 lecture notes by [Brian Bird](https://profbird.dev), written in 2024, revised in <time>2026</time>, are licensed under a [Creative Commons Attribution-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-sa/4.0/). 

---

