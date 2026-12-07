# SkillsReferences agent guide

## What this is

A Markdown repository (plus one helper script in `tools/`) of best-practice notes on authoring skills and subagents. Every fact cites a source ID from `sources.md`. The notes interpret public sources in our own words; they never copy them.

## Purpose

Let a maintainer or agent read the researched practice instead of searching the web again. The main consumer, AgenticWires/Orchestrate, mounts this repository as `references/` and audits its skills and agents against `rules.md`.

## Develop and contribute

- Start at `INDEX.md`. Keep `rules.md` and `INDEX.md` in step with any file you change.
- New fact: add it to the file that owns that topic, cite its source ID, and add the source to `sources.md` (URL, tier A-D, read depth, fetch date) if it is new.
- Re-fetch a source only when a fact looks stale. Update the fetch date and the fact together.
- Record disagreement between sources in `rules.md` (Tensions); the higher tier wins.
- Write plain, short, active sentences. Each fact has one owner file; link to it, do not repeat it.
- Name no model, provider-specific setting or harness unless the fact is about that harness and cites its source.
- Before committing: every source ID cited exists in `sources.md`; every link and path resolves; `ACKNOWLEDGEMENTS.md` lists the terms of any new source group.
- Consumers pin this repository as a submodule. Commit here first, then bump the pointer there.

- To create or check a skill's evals, use `tools/skill-evals.sh` (usage in `tools/README.md`); do not write `evals.json` by hand.

## Do not

- Do not paste or mirror source pages, PDFs, code, tables, datasets or long quotes. A quote is short, rare and attributed. Never reproduce lyrics or paywalled text (for example ISO standards).
- Do not add a fact without a source ID, or cite a source you did not read; state the read depth honestly.
- Do not upgrade a source's tier or hide a conflict between sources.
- Do not save fetched copies, caches or screenshots in this repository. Link the original and, if useful, an Internet Archive snapshot.
- Do not add claims of endorsement by a source's author.
- Do not store secrets, personal data or local paths (for example plugin caches) in the notes.
- Do not bloat: no overviews that repeat another file, no opinions without evidence.
