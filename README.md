![Turn reviews into new customers](assets/banner.png)

# Review Analysis Kit

Made by [Zeb Visser](https://www.linkedin.com/in/zeb-visser-81b470231/) at [Sprints & Sneakers](https://sprintsandsneakers.com).

Seven Claude skills, tested on 100+ brands, that read the reviews, forums and competitor ads in your market and show you how your audience thinks, feels and talks. You get their exact words, their pains and their doubts, so your ads, landing pages and emails sound like your customers instead of like you.

Works in the Claude app, Claude Code, and the Claude API. No coding required.

> **New to this? Read [HOW-TO.md](HOW-TO.md).** It walks you through everything step by step.
>
> **Wondering what data you need? Read [CONNECTIONS.md](CONNECTIONS.md).** That is the important one.

This is the research half of the pipeline. The copy half lives in the **[Creative Copywriting Bundle](https://github.com/Sprints-and-Sneakers/creative-copywriting-bundle)**. Run this one first, then hand its output to that one.

---

## What makes this different

Ask any model to research a market and it will hand back something plausible. The problem is that plausible and true look identical on the page, and you usually cannot tell which one you got.

This pipeline is built to make that difference visible. Every stage checks its own output before the next one runs, so a thin stage gets flagged and retried rather than passed quietly downstream where the damage becomes untraceable. Every angle carries a link back to the review, thread or ad it came from, and anything that cannot be traced gets marked speculative instead of dressed up as a finding.

It also names its gaps. When a source turns up empty the brief says so, because "nobody is discussing this publicly" is genuinely useful information. It usually means the category needs educating rather than persuading. A brief that stays silent about what it could not find reads as coverage that was never actually there.

---

## Install

**[SETUP.md](SETUP.md)** walks you through it with screenshots. The short version:

- **Claude app:** Plugins → Add → Upload plugin → [`dist/review-analysis-kit.zip`](dist/review-analysis-kit.zip). Then connect Apify under Connectors.
- **Claude Code:** `/plugin marketplace add zcv11/review-analysis-kit`, then `/plugin install review-analysis-kit@review-analysis-kit`.

The single skills are in `dist/` too, if you only want one.

---

## The skills

| Skill | What it does |
|---|---|
| `research-director` | Runs the whole pipeline: intake, dispatch, gate checks between stages, and the compiled brief. Start here. |
| `customer-intelligence` | Reviews, forums and communities, unprompted customer language, organic audience mining. |
| `market-intelligence` | Competitor ads across three tiers (direct, indirect, audience-overlap), plus their organic content and the gap analysis. |
| `performance-analyst` | The brand's own historical ad data. Winner DNA, anti-patterns, benchmarks. Skipped explicitly when no data exists. |
| `deep-researcher` | Cross-source synthesis. Builds the VOC dictionary and the competitive gap matrix, and finds what the sources disagree about. |
| `blueprint-builder` | Audience segments, 9-point ICP profiles, awareness-level mapping, humanized personas. Loops to strengthen weak segments. |
| `angle-architect` | The angle bank. Evidence-linked, 40/40/20 split, stress-tested, ranked, strongest flagged. |

`research-director` orchestrates the rest. In Claude Code it dispatches them concurrently; in the Claude app it walks you through the identical sequence one stage at a time. Same gates either way.

## The sequence

```
intake  →  ┌ customer-intelligence ┐
           │ market-intelligence   │ →  gate  →  deep-researcher  →  blueprint-builder  →  angle-architect  →  brief
           └ performance-analyst   ┘
```

The first three are independent and can run together. Everything after that is sequential, because each stage consumes the one before it, with a gate check in between.

## Output

One folder in your Google Drive per run, `Review Research - {Brand} - {date}`, formatted and ready to share:

```
Review Research - {Brand} - {date}/
├── Creative Brief           Doc    the compiled 17-section brief
├── VOC Dictionary           Doc    customer language, 8 categories
├── Audience Segments        Doc    segments, ICPs, personas, awareness mapping
├── Angle Bank               Sheet  every angle scored, ranked, evidence-linked
├── Competitive Gap Matrix   Sheet  what customers want vs what competitors say
├── Review Analysis          Sheet  12 sections, your brand and each competitor
├── Raw Reviews              Sheet  every review gathered, so each quote can be checked
├── Reddit & Forums Research Sheet
├── Competitor Ads           Sheet
├── Script Element Bank      Sheet  copy building blocks
└── Research Sources         Sheet  every source with a credibility rating
```

Sheets get a dark header row, a frozen top row, filters and colour rules; Docs get real headings. The house style lives in [`shared/google-drive-output.md`](shared/google-drive-output.md). No Google Drive connected? You get the same documents as markdown files.

---

## Scope is yours to set

This bundle deliberately does not tell you to gather 200 reviews, or analyse 11 competitors, or produce 50 angles. Those are agency service levels, not method.

The structure is fixed: three competitor tiers, the 40/40/20 angle split, eight VOC categories, nine ICP attributes, and a gate between every stage. The volume is yours. Gather what you can actually reach, then say plainly in the brief what you covered and what you did not.

A brief built on fifty real reviews with the gaps named is more useful than one built on two thousand with the gaps hidden.

---

## What you need

Claude, and some way to get data. Almost none of it requires a paid API. Meta Ad Library, TikTok Creative Center and the LinkedIn Ad Library are free public tools, Reddit is publicly readable, and the brand already owns its own reviews and performance data.

[CONNECTIONS.md](CONNECTIONS.md) maps every data class to the free path, the paid path, and what degrades if you skip it. It also has a browser-only walkthrough that needs no tooling at all.

Paid scraping buys volume and repeatability. It does not buy access.

---

## Credits

This is the research method Sprints & Sneakers runs for its partners, packaged so you can run it yourself.

Want it run at full depth for your brand, across every competitor and refreshed month over month? [Talk to Sprints & Sneakers](https://sprintsandsneakers.com).

MIT licensed. © 2026 Zeb Visser.
