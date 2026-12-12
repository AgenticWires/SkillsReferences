# Source register

Every fact in `references/` cites an ID from this table. Fetched 2026-11-04 unless the Depth column gives another date. Re-fetch only when a fact looks stale; the markdown endpoints (`.md` suffix) of Anthropic and agentskills.io docs return clean text.

Tier order, strongest first: **A** authority (specs, vendor docs, vendor engineering posts) → **B** research (papers, measured studies) → **C** named experts → **D** community. When tiers disagree the higher tier wins; the disagreement is logged in `rules.md` § Tensions.

Read depth: *full* = read end to end, *part* = relevant sections only, *abstract* = abstract page only, *raw text* = quotes matched against the page text and not a model's summary of it, *secondary* = read through a summary of the original.

## A. Authority

| ID | Source | URL | Depth |
| --- | --- | --- | --- |
| A1 | Agent Skills specification | https://agentskills.io/specification.md | full |
| A2 | Agent Skills: best practices for skill creators | https://agentskills.io/skill-creation/best-practices.md | full |
| A3 | Agent Skills: optimizing skill descriptions | https://agentskills.io/skill-creation/optimizing-descriptions.md | full |
| A4 | Agent Skills: evaluating skill output quality | https://agentskills.io/skill-creation/evaluating-skills.md | part |
| A5 | Agent Skills: using scripts in skills | https://agentskills.io/skill-creation/using-scripts.md | part |
| A6 | Agent Skills: adding skills support to an agent (client guide) | https://agentskills.io/client-implementation/adding-skills-support.md | part |
| A7 | `skills-ref` reference validator, `validator.py` and `parser.py` | https://github.com/agentskills/agentskills/tree/main/skills-ref/src/skills_ref | full |
| A8 | Anthropic: Skill authoring best practices | https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices | full |
| A9 | Anthropic: Agent Skills overview | https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview | part |
| A10 | Claude Code: Extend Claude with skills | https://code.claude.com/docs/en/skills | part |
| A11 | Claude Code: Create custom subagents | https://code.claude.com/docs/en/sub-agents | part |
| A12 | Claude Code: Best practices | https://code.claude.com/docs/en/best-practices | part |
| A13 | Anthropic: Prompting best practices for Claude | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices | part |
| A14 | Anthropic Engineering: Equipping agents for the real world with Agent Skills | https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills | full |
| A15 | Anthropic Engineering: Effective context engineering for AI agents | https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents | part |
| A16 | Anthropic Engineering: How we built our multi-agent research system | https://www.anthropic.com/engineering/multi-agent-research-system | part |
| A17 | Anthropic Engineering: Building effective agents | https://www.anthropic.com/engineering/building-effective-agents | fetched, not read in depth; no rule depends on it |
| A18 | Anthropic Engineering: Writing tools for agents | https://www.anthropic.com/engineering/writing-tools-for-agents | fetched, not read in depth; no rule depends on it |
| A19 | `anthropics/skills`: `skill-creator/SKILL.md` | https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md | part |
| A20 | OpenAI Codex: Agent Skills | https://developers.openai.com/codex/skills | part |
| A21 | OpenAI Codex: AGENTS.md guide | https://developers.openai.com/codex/guides/agents-md | part |
| A22 | agents.md (open format) | https://agents.md/ | part |
| A23 | Gemini CLI: Creating Agent Skills | https://geminicli.com/docs/cli/creating-skills.md | part |
| A24 | Zed: Skills | https://zed.dev/docs/ai/skills.md | part |
| A25 | Digital.gov (US GSA), Plain language guide: principles, writing, clear-short, style, design/lists, design/tables (successor of plainlanguage.gov) | https://digital.gov/guides/plain-language/ | full for principles, writing, lists, tables; first 2,600 chars of clear-short and style |
| A26 | Google developer documentation style guide: highlights, procedures | https://developers.google.com/style/highlights | part |
| A28 | Federal Plain Language Guidelines (March 2011) and National Archives plain-writing principles, archived copies | https://webarchive.library.unt.edu/web/20120915090932/http:/www.plainlanguage.gov/howto/guidelines/FederalPLGuidelines/TOC.cfm | search-result summaries only |
| A27 | ISO 24495-1:2023, Plain language, governing principles and guidelines | https://www.standards.govt.nz/shop/iso-24495-12023 (catalogue page; also https://www.iplfederation.org/the-iso-plain-language-standard-part1) | search-result summaries only; standard text not read (paywalled) |
| A29 | OpenAI Cookbook: Using PLANS.md for multi-hour problem solving (ExecPlans) | https://developers.openai.com/cookbook/articles/codex_exec_plans | part; fetched 2026-12-12, quotes matched on raw text |
| A30 | Anthropic Engineering: Effective harnesses for long-running agents | https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents | part; fetched 2026-12-12, raw text |
| A31 | Cursor: Agent best practices; Plan Mode | https://cursor.com/blog/agent-best-practices (also https://cursor.com/blog/plan-mode) | part; fetched 2026-12-12, raw text for the first |
| A32 | Rust RFC template | https://github.com/rust-lang/rfcs/blob/master/0000-template.md | full; fetched 2026-12-12 |
| A33 | PEP 12, Sample reStructuredText PEP template | https://peps.python.org/pep-0012/ | part (section order and abstract length); fetched 2026-12-12 through a model-summarizing fetch |
| A34 | GitHub Spec Kit: `spec-driven.md` | https://github.com/github/spec-kit/blob/main/spec-driven.md | part; fetched 2026-12-12 |
| A35 | OpenSpec README | https://github.com/Fission-AI/OpenSpec | part; fetched 2026-12-12 |
| A36 | Gemini CLI: Plan Mode (with Jules and Devin planning docs read for the same fact) | https://geminicli.com/docs/cli/plan-mode/ | part; fetched 2026-12-12 through a model-summarizing fetch |

## B. Research

| ID | Source | URL | Depth |
| --- | --- | --- | --- |
| B1 | Gloaguen et al., *Evaluating AGENTS.md: Are Repository-Level Context Files Helpful for Coding Agents?* (arXiv 2602.11988, v3 Sep 2026) | https://arxiv.org/abs/2602.11988 | abstract + intro |
| B2 | Li et al., *SkillsBench* (arXiv 2602.12670, v4 Jun 2026) | https://arxiv.org/abs/2602.12670 | abstract + results tables |
| B3 | Han et al., *SWE-Skills-Bench* (arXiv, Mar 2026) | https://liner.com/review/sweskillsbench-do-agent-skills-actually-help-in-realworld-software-engineering | secondary (quick review of the abstract) |
| B4 | Yang and Ding, *Signal or Noise? A Benchmark Study of Agent Skills in Web Development* (arXiv 2608.23067, Aug 2026) | https://arxiv.org/abs/2608.23067 | abstract |
| B5 | Liu et al., *Lost in the Middle* (arXiv 2307.03172, TACL 2023) | https://arxiv.org/abs/2307.03172 | abstract |
| B6 | Chroma Research, *Context Rot* | https://research.trychroma.com/context-rot | part |
| B7 | Sweller, cognitive load theory (split-attention and redundancy effects; Chandler and Sweller 1991, 1992; Sweller 2011) | secondary: teaching-resource summaries returned by web search; primary papers not retrieved | secondary |
| B8 | Cemri et al., *Why Do Multi-Agent LLM Systems Fail?* (MAST; arXiv 2503.13657 v3, 2025) | https://arxiv.org/abs/2503.13657 | abstract on raw text; per-mode shares through a model-summarizing fetch of the HTML |
| B9 | Arike et al., *Evaluating Goal Drift in Language Model Agents* (arXiv 2505.02709, 2025) | https://arxiv.org/abs/2505.02709 | abstract |
| B10 | Jaroslawicz et al., *How Many Instructions Can LLMs Follow at Once?* (arXiv 2507.11538, 2025) | https://arxiv.org/abs/2507.11538 | abstract |
| B11 | Vijayvargiya et al., *Interactive Agents to Overcome Underspecificity in Software Engineering* (Ambig-SWE; arXiv 2502.13069 v3, ICLR 2026) | https://arxiv.org/abs/2502.13069 | abstract |
| B12 | Yang et al., *What Prompts Don't Say* (arXiv 2505.13360 v3, 2026) | https://arxiv.org/abs/2505.13360 | abstract |
| B13 | Zhong, Raghunathan and Carlini, *ImpossibleBench* (arXiv 2510.20270, 2025) | https://arxiv.org/abs/2510.20270 | abstract; no cheating rates retrieved |
| B14 | He, Demartini and Gadiraju, *Plan-Then-Execute: An Empirical Study of User Trust and Team Performance When Using LLM Agents As A Daily Assistant* (CHI 2025; arXiv 2502.01390) | https://arxiv.org/abs/2502.01390 | abstract + introduction |
| B15 | Kazemitabaar et al., *Improving Steering and Verification in AI-Assisted Data Analysis with Interactive Task Decomposition* (UIST 2024; arXiv 2407.02651) | https://arxiv.org/abs/2407.02651 | abstract |
| B16 | Vasconcelos et al., *Explanations Can Reduce Overreliance on AI Systems During Decision-Making* (CSCW 2023; arXiv 2212.06823) | https://arxiv.org/abs/2212.06823 | abstract |
| B17 | Buçinca, Malaya and Gajos, *To Trust or to Think: Cognitive Forcing Functions Can Reduce Overreliance on AI in AI-assisted Decision-making* (2021; arXiv 2102.09692) | https://arxiv.org/abs/2102.09692 | abstract |
| B18 | Vasconcelos et al., *Generation Probabilities Are Not Enough: Uncertainty Highlighting in AI Code Completions* (TOCHI 2024; arXiv 2302.07248) | https://arxiv.org/abs/2302.07248 | abstract |
| B19 | Mozannar et al., *Magentic-UI* (arXiv 2507.22358, 2025 preprint) | https://arxiv.org/abs/2507.22358 | abstract + user-study section |
| B20 | Fox et al., *LLM Judges Verify Presence, Not Absence* (arXiv 2608.31016, 2026 preprint) | https://arxiv.org/abs/2608.31016 | abstract |
| B21 | Cowan, *The magical number 4 in short-term memory* (Behavioral and Brain Sciences, 2001) | https://pmc.ncbi.nlm.nih.gov/articles/PMC2864034/ | abstract (primary; replaces the secondary reading of working-memory limits in B7) |
| B22 | Kalyuga, *Expertise Reversal Effect and Its Implications for Learner-Tailored Instruction* (Educational Psychology Review, 2007) | https://www.uky.edu/~gmswan3/EDC608/Kalyuga2007_Article_ExpertiseReversalEffectAndItsI.pdf | part, through a model-summarizing fetch of an author-hosted copy (primary review of the split-attention, redundancy and expertise-reversal effects in B7) |
| B23 | Nielsen Norman Group: Progressive Disclosure (2006); Inverted Pyramid (2018); F-Shaped Pattern of Reading | https://www.nngroup.com/articles/progressive-disclosure/ , https://www.nngroup.com/articles/inverted-pyramid/ , https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content/ | part; raw text |
| B24 | Rana, *Semantic Gravity Wells: Why Negative Constraints Backfire* (arXiv 2601.08070, 2026) | https://arxiv.org/abs/2601.08070 | abstract through a model-summarizing fetch; one small model |

## C. Experts

| ID | Source | URL | Depth |
| --- | --- | --- | --- |
| C1 | Simon Willison, *Claude Skills are awesome, maybe a bigger deal than MCP* (2025-10-16) | https://simonwillison.net/2025/Oct/16/claude-skills/ | full |
| C2 | Yichao Ji (Manus), *Context Engineering for AI Agents: Lessons from Building Manus* | https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus | part |
| C3 | Walden Yan (Cognition), *Don't Build Multi-Agents* (2025-06) | https://cognition.com/blog/dont-build-multi-agents | part |
| C4 | Cognition, *Multi-Agents: What's Actually Working* (2026-04) | https://cognition.com/blog/multi-agents-working | part |
| C5 | Drew Breunig, *How Long Contexts Fail* (2025-06-22) | https://www.dbreunig.com/2025/06/22/how-contexts-fail-and-how-to-fix-them.html | full |
| C6 | Jesse Vincent (obra), `superpowers` skill `writing-skills` | https://github.com/obra/superpowers/blob/main/skills/writing-skills/SKILL.md | full |
| C7 | Birgitta Böckeler, *Understanding Spec-Driven-Development: Kiro, spec-kit, and Tessl* | https://martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html | part; raw text |
| C8 | Thoughtworks Technology Radar, *Spec-driven development* (Assess) | https://www.thoughtworks.com/radar/techniques/spec-driven-development | full blip; raw text |
| C9 | Kent Beck on spec-driven development, quoted by Martin Fowler (Fragments, 2026-01-08) | https://martinfowler.com/fragments/2026-01-08.html | secondary (the original post was not read) |
| C10 | Dex Horthy (HumanLayer), *Advanced Context Engineering for Coding Agents* | https://github.com/humanlayer/advanced-context-engineering-for-coding-agents/blob/main/ace-fca.md | part; raw text |
| C11 | Malte Ubl, *Design Docs at Google* | https://www.industrialempathy.com/posts/design-docs-at-google/ | part; raw text |
| C12 | Michael Nygard, *Documenting Architecture Decisions* (2011) | https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions | part; raw text |
| C13 | Jesse Vincent (obra), `superpowers` skill `writing-plans` | https://github.com/obra/superpowers/blob/main/skills/writing-plans/SKILL.md | part; raw text |

## D. Community

| ID | Source | URL | Depth |
| --- | --- | --- | --- |
| D1 | claudefa.st, *Skill listing budget* (third-party blog; its settings were later documented by A10) | https://claudefa.st/blog/guide/mechanics/skill-listing-budget | part |
| D3 | Chisle plugin v3.8.1, `skills/chisle/SKILL.md`, `skills/chisle-audit/SKILL.md`, `rules/chisle-activate.md` (named by the maintainer as the prose reference; local copy under the user's plugin cache) | local files | full |
| D2 | Mario Zechner, `pi` coding agent: skills doc | https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/skills.md | part |

Not used: search-engine summaries of pages that were not fetched. Several 2026 arXiv IDs surfaced in searches were only cited here after the abstract page itself was fetched (B1, B2, B4).
