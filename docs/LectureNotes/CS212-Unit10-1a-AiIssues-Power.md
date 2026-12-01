---
title: AI Issues—Power
description: Power used by AI data centers
keywords: AI
generator: Typora
author: Brian Bird
---

<h1>Dangers of AI&mdash;Power</h1>

**CS212, AI Programming 1**

<h2>Table of Contents</h2>

[TOC]

This page takes a closer look at one of the [dangers of AI](CS212-Unit10-1-AiIssues.md#potential-dangers-of-ai): environmental damage due to the power and water used by data centers.

## The Power Problem

### Power Used by Data Centers

- Power used by all U.S. data centers in 2024: 183 terawatt-hours (TWh), about 4% of all U.S. electricity use
  - Natural gas supplied over 40% of electricity for U.S. data centers, [according to the IEA](https://www.iea.org/reports/energy-and-ai/energy-supply-for-ai). Renewables such as wind and solar supplied about 24% of electricity at  data centers, while nuclear power supplied around 20% and coal around  15%.

- Projected power use by U.S. data centers by 2030: 426 TWh
  - An increase of 133%
- US Power generation capacity: 1.3 TW
  - How does this translate to max power consumption?

#### Power vs. Energy: TW vs. TWh

A watt (W) measures *power*, how fast electricity is being used at one moment. A watt-hour (Wh) measures *energy*, the total amount used over a period of time. So, to compare generation capacity in TW to yearly use in TWh, multiply by the number of hours in a year:

- 1.3 TW × 8,760 hours per year ≈ 11,400 TWh per year. This is the theoretical maximum if every power plant ran at full power all year.
- Power plants don't run at full power all the time (solar plants don't generate at night, for example), so actual U.S. generation in 2025 was about 4,400 TWh.
- That means data centers' projected 426 TWh in 2030 would be close to 10% of all the electricity the U.S. generates today.

### Water Used by Data Centers

Data centers use water in two ways:

- **Directly**, for cooling. U.S. data centers used about 17 billion gallons of water for cooling in 2023, and this could double or even quadruple by 2028.
- **Indirectly**, at the power plants that generate their electricity. This added about 211 billion gallons in 2023, more than ten times the direct use.

Water use is a bigger concern where data centers are built in dry areas, like Arizona and Texas, because they compete with homes and farms for the same water.

### Nuclear Power

Tech companies are turning to nuclear power because it generates electricity around the clock without carbon emissions. One option is small modular reactors (SMRs), which are built in factories and shipped to the power plant site.

- [NuScale](https://www.nuscalepower.com/) is the only SMR design approved by the U.S. Nuclear Regulatory Commission. Its 77 megawatt design was approved in May 2025.
- NuScale's first project, in Utah, was cancelled in 2023 because costs went up and too few utilities signed up to buy the power.
- In 2025, the Tennessee Valley Authority (TVA) and ENTRA1 announced a non-binding agreement to build up to 6 gigawatts of NuScale reactors.
- Nuclear power still has an unsolved problem: what to do with the radioactive waste.

[Nuclear Waste Is Piling Up. Here’s How to Fix the Problem](https://www.scientificamerican.com/article/nuclear-waste-is-piling-up-heres-how-to-fix-the-problem/)

[New U.S. nuclear power boom begins with old, still-unsolved problem: What to do with radioactive waste](https://www.cnbc.com/2025/11/09/nuclear-power-energy-radioactive-waste-storage-disposal.html)



## Reference

[What we know about energy use at U.S. data centers amid the AI boom](https://www.pewresearch.org/short-reads/2025/10/24/what-we-know-about-energy-use-at-us-data-centers-amid-the-ai-boom/)&mdash;Pew Research Center, Oct. 24, 2025

[AMERICA’S ELECTRICITY GENERATION CAPACITY 2025 UPDATE](https://www.publicpower.org/system/files/documents/Americas-Electricity-Generation-Capacity-2025-Update.pdf)&mdash;LINDSEY BUTTEL, AMERICAN PUBLIC POWER ASSOCIATION, APRIL 2025

[We did the math on AI’s energy footprint. Here’s the story you haven’t heard.](https://www.technologyreview.com/2025/05/20/1116327/ai-energy-usage-climate-footprint-big-tech/)&mdash;by James O'Donnell and Casey Crownhart, May 20, 2025. 
The emissions from individual AI text, image, and video queries seem small—until you add up what the industry isn’t tracking and consider where it’s heading next.

[2024 United States Data Center Energy Usage Report](https://eta-publications.lbl.gov/sites/default/files/2024-12/lbnl-2024-united-states-data-center-energy-usage-report.pdf)&mdash;Lawrence Berkeley National Laboratory, Dec. 2024. Source of the water use figures.

[Electricity in the United States](https://www.eia.gov/energyexplained/electricity/electricity-in-the-us.php)&mdash;U.S. Energy Information Administration.

[TVA and ENTRA1 to deploy 6 GW of NuScale SMRs](https://www.ans.org/news/2025-09-03/article-7342/tva-and-entra1-to-deploy-6-gw-of-nuscale-smrs/)&mdash;American Nuclear Society, Sept. 3, 2025.



*GPT-4 and GPT-4o (2024) were used to draft parts of these notes and Claude Opus 5.5 for revisions.*

---

[![Creative Commons License](https://i.creativecommons.org/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/) AI Programming 1 lecture notes by [Brian Bird](https://profbird.dev), written in 2024, revised in <time>2026</time>, are licensed under a [Creative Commons Attribution-ShareAlike 4.0 International License](http://creativecommons.org/licenses/by-sa/4.0/). 

---
