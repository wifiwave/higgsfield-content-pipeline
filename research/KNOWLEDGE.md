# Higgsfield Knowledge Base (repo memory)

This is the durable index of what we learned by studying Higgsfield AI's own tutorials and porting their methods into this skill. Built 2026-06-23 by deep-watching 3 flagship Higgsfield YouTube tutorials frame-by-frame (transcript + on-screen prompt reading) and harvesting every resource they link "in the description," exactly as a human creator would.

## What was studied (priority pass)

| Video | Length | What it teaches |
|---|---|---|
| 3-Step Workflow To Make Ultra-Realistic AI Ads (`3rDs6FhFoUQ`) | 35 min | Asset build (GPT Image 2 + Soul Cinema) → shotlist via Claude skill → generate + iterate. 25 verbatim prompts harvested. |
| How to Make AI Films That Don't Look AI (`-scKERL7PK0`) | 3 hr | The full Cannes-film production loop, shotlist-builder skill, set dressing, slop-vs-cinema judgment, frame-by-frame continuity editing, credit economics. 30 verbatim prompts. |
| Seedance 2.0 Complete Breakdown (`PsQovs2FwqQ`) | 11 min | The 5 viral formats (transformations, orbs, POVs, fights, animation). 10 verbatim prompts. |

Method: 36-agent workflow. 3 resource harvesters + 29 chapter-aligned window analysts (each read its transcript slice + extracted overview frames at 512px, then re-grabbed at 1024px to transcribe on-screen prompts/settings verbatim) + 3 per-video synthesizers + 1 master synthesizer.

## The deliverables (read these)

- `research/HIGGSFIELD-MASTERCLASS.md` — the unified masterclass: all formats, the ad workflow, the film workflow, prompt craft, models/settings matrix, credit economics.
- `research/GAP-ANALYSIS.md` — 13 gaps vs our skill + 2 behavior bugs + the file-by-file upgrade plan.
- `research/analysis/<id>-REPORT.md` — the definitive per-video report (workflow, every setting, full prompt library, replication notes).
- `research/analysis/harvest-<id>.md` — the resources grabbed from each description (prompt libraries + skill files).
- `research/analysis/windows/<id>__wNN.md` — the 29 raw window analyses.
- `research/transcripts/<id>-full.txt` — cleaned timestamped transcripts.
- `research/IMPLEMENTATION-VERIFICATION.md` — PASS/FAIL of the upgrade build.

## Higgsfield's own skills (harvested, verbatim source)

- `research/resources/Seedance-2-Skill.md` — their `seedance-director` skill (plain English → bilingual EN+ZH Seedance prompts).
- `research/resources/shotlist-builder-unzipped/shotlist-builder/` — their `shotlist-builder` skill: SKILL.md + 7 reference docs (CAMERA_EMOTION, MICRO_BEATS, PROMPT_DENSITY, PROMPT_PATTERNS, SPATIAL_BLOCKING, STYLE_BLOCK, PLAN_TYPES) + HTML_TEMPLATE.

## What we shipped into the skill (2026-06-23)

New orchestrator skills (the headline gap, now closed):
- `skills/seedance-director-shotlist/` — script + locked assets → ONE connected SHOTLIST.html (Global Style Prefix + named/numbered cut-broken prompts, addressable IDs). EN 16:9/24fps ad variant + ZH 21:9 film variant. MCP-wired, auto-chained on Opus 4.8 (no human paste).
- `skills/seedance-director/` — plain English → bilingual structured Seedance prompts, auto-chained to `generate_video`.

New library + playbooks:
- `examples/prompts/seedance-2.0-viral-library/` — 10 verbatim prompts + SKELETONS.md (5 format skeletons).
- `playbook/ASSET-CONSISTENCY.md` — face-erase-to-one-face, dry/wet reference sheets, the layout-map schematic trick (a 7-credit map steers a 540-credit batch), quality-recovery compositing.
- `playbook/STYLE-PREFIX.md` (EN) + `playbook/seedance-style-block.zh.md` (ZH).

Upgraded:
- `CLAUDE.md` — BUG FIX (motion beats are now shot-dependent: per-second beats only for intentional multi-shot; a continuous one-er gets "one continuous motion" and NO beats, because beats force Seedance to cut), NSFW-sanitizer + age-blind IP rules, Element-naming / references.json convention, two new production loops (ultra-realistic ad, AI film).
- `playbook/PROMPTING-PLAYBOOK.md` — camera-as-emotional-double map, emotion-as-physics micro-beat catalog, credit-economics table.
- `playbook/PRODUCTION-CHECKLIST.md` — pre-render aspect/duration/fps gate + reframe step, generate-N-then-harvest doctrine (~1% keep rate, batch ramp, virality_predictor on finalists).

## Key facts to remember

- Both the ad and the film are built on a Claude orchestration skill, not hand-typed prompts. The shotlist is the product.
- Iteration is the deliverable: a ~60s ad ≈ 56 generations / 6,725 credits; the film ≈ 1% keep rate (800 assets → 8 shots). Budget for waste; harvest the keeper seconds.
- Our edges over the source videos: Opus 4.8, no-human-paste auto-chain, Virality Predictor on every clip, headless iterate-cull.

## Open / next

- 39-video 6-month channel sweep (`research/channel-sweep/sweep-candidates.json`) for breadth (new models like Kling 3.0 / Nano Banana Pro, more formats, more downloadable skills).
- Wire this into the Agentic Builder as a client content/ad build category (factory stays client-agnostic).
- Push decision: this repo is public and Higgsfield is a partner. Local only until the operator approves a push.
