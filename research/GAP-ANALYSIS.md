# Gap Analysis — Our Pipeline vs Higgsfield's Methods

A file-by-file diff of OUR current skill baseline against the three tutorials + Higgsfield's two shipped Claude skills (`seedance-director`, `shotlist-builder`). Sections: what we already cover, what is missing/weaker, and a prioritized, file-specific upgrade list an operator can implement directly.

**Our current surface (audited):**
- `CLAUDE.md` — operating manual: setup checks, personal-brand reel loop, e-commerce loop, 7-part still framework, timestamped micro-beats, IP filter, Soul training, known issues.
- `playbook/PROMPTING-PLAYBOOK.md` — Seedance prompting reference (formats table, camera/lighting vocab, timeline prompting, failure table).
- `playbook/PHOTO-REFERENCE-GUIDE.md`, `playbook/PRODUCTION-CHECKLIST.md`.
- `skills/higgsfield-generate/SKILL.md` (+ references), `higgsfield-soul-id`, `higgsfield-product-photoshoot`, `higgsfield-marketplace-cards`.
- `skills/seedance/01..15` — 15 single-prompt format skills.
- `examples/prompts/` — 5 shipped still+motion pairs (9:16, 10s, Soul-based).

---

## 1. WHAT WE ALREADY COVER (parity or near-parity)

| Higgsfield method | Where we have it | Status |
|---|---|---|
| "Shot count + duration + aspect at top" universal rule | PROMPTING-PLAYBOOK §"one universal rule" | ✅ Parity |
| 5 viral format awareness (transformation/orb/POV/fight/animation) | PROMPTING-PLAYBOOK format-syntax table | 🟡 Named but no verbatim skeletons (see §2) |
| Timeline/timestamp prompting | PROMPTING-PLAYBOOK §"Timeline prompting" | ✅ Parity |
| Inline `[VFX: ...]` brackets | PROMPTING-PLAYBOOK §"VFX inline syntax" | ✅ Parity |
| Realism enforcer `no 3D, no cartoon, no VFX` | PROMPTING-PLAYBOOK + failure table | ✅ Parity |
| POV negative-camera lock | PROMPTING-PLAYBOOK failure table | 🟡 Present as a fix, not a first-class snippet |
| "NO MUSIC / diegetic only" footer | CLAUDE.md motion-prompt section | ✅ Parity (matches the house rule) |
| Stills-cheap-clips-expensive discipline (approve stills first) | CLAUDE.md reel loop step 5, known issues | ✅ Parity |
| IP/franchise/celebrity stripping, `--image` fallback | CLAUDE.md IP filter | ✅ Strong (but missing the NSFW-sanitizer, see §2) |
| Soul-2 identity training | higgsfield-soul-id + Soul training rules | ✅ Parity |
| Multi-shot reads-as-cinema, single-angle = AI | CLAUDE.md micro-beats section | ✅ Parity |
| Concat + re-encode at cut points | CLAUDE.md known issues | ✅ Parity |
| Double-spend guard (`generate list` before re-fire) | CLAUDE.md known issues | ✅ Parity |
| Virality Predictor scoring | higgsfield-generate SKILL.md | ✅ We have it (and it's our edge) |
| Marketing Studio ad workflow | higgsfield-generate SKILL.md | ✅ Parity (but it's the auto-avatar path, not the cinema-ad path) |

**Net:** our single-prompt, single-clip personal-brand pipeline is at parity. The gap is everything ABOVE a single clip: the orchestration layer (shotlist), the asset-consistency discipline, and the multi-scene ad/film workflows.

---

## 2. WHAT IS MISSING OR WEAKER (the real gaps, ranked by leverage)

### GAP 1 (headline) — No `shotlist-builder` / `seedance-director-shotlist` orchestrator skill.
This is the single biggest miss. Both the ad and film workflows are built ENTIRELY on a Claude skill that ingests a script + uploaded assets + @names and emits ONE connected shotlist (Global Style Prefix + named/numbered cut-broken prompts + FAILURE MODES blocks). We have 15 single-prompt skills but **nothing that orchestrates a multi-scene deliverable.** Higgsfield ships this skill free and treats it as the whole game. We have the proven source-of-truth on disk at `research/resources/shotlist-builder-unzipped/` — un-ported.

### GAP 2 — No `seedance-director` plain-English → structured-prompt skill.
The viral-format workflow is IDEA → CLAUDE → HIGGSFIELD, where CLAUDE runs the `seedance-director` skill (parse → inventory → archetype router → engine rules → bilingual JSON). We make the operator hand-assemble from a playbook table. We have the verbatim skill spec in `research/resources/Seedance-2-Skill.md` — un-ported. Our auto-chain rule (no human middleware) means we should run this OURSELVES (Opus) and call `generate_video` directly — a strict edge over the video, but only if the skill exists.

### GAP 3 — No verbatim viral-format prompt skeletons / library.
PROMPTING-PLAYBOOK describes the 5 formats in a table but ships ZERO verbatim skeletons or the 10-prompt library (burger, bus, orb_electro, orb_ice, pov_gladiator, pov_horses, fight_train, fight_lollipop, anim_desert_hero, anim_3d_vs_2d). An operator can't clone-and-adapt what isn't there. The photoreal grounding header and the Orb technical block (the anti-CGI levers) are not captured as reusable snippets.

### GAP 4 — No asset-consistency discipline (the ad/film's core craft).
We have ZERO coverage of: product multi-view sheet, gray-background character sheets, **face-erase to one face** (the single biggest still-to-video fix), 3/4 location angle, two-state reference rule (dry/wet sheets), quality-recovery layer/mask, identity-preservation line atop wardrobe prompts, location bible (multi-angle composite). These are the techniques that make the difference between slop and cinema, and they're absent.

### GAP 5 — No Element-naming / @handle registry convention.
The ad and film both depend on naming Higgsfield Elements identically to Claude's @refs so prompts auto-attach. We have a one-line `SOUL_ID.txt` convention but no per-project `ELEMENTS.md` / `references.json` mapping `@name → media_id`, no "re-paste to re-bind" rule, no "reference order = description order" rule.

### GAP 6 — No layout-map / schematic trick.
The "number-one hack to steal" (a 7-credit top-down GPT Image schematic that locks position + scale to steer 540-credit batches) is entirely missing. SPATIAL_BLOCKING.md on disk specifies the SVG-schema approach; we have nothing.

### GAP 7 — Style-block + bilingual ZH prompting absent.
We have no committed Global Style Prefix preset (8K IMAX / practicals-only / contre-jour / 60:30:10 / 180° shutter / pore-level skin / continuity locks). We do all prompting in English; we never exploit the Chinese-fits-more-under-the-3,000-char-cap lever, and we have no scene-scoped lighting override pattern.

### GAP 8 — Our motion-beat default is WRONG for one-ers.
CLAUDE.md mandates "break every 10s prompt into 4-6 beats." The film proves: **per-second beats FORCE Seedance to insert hard cuts.** For a continuous one-er, you must write "one continuous motion" and OMIT per-second beats. Our rule is correct for intentional multi-shot, wrong for oners. It must become shot-dependent.

### GAP 9 — Defaults mismatch (aspect/duration/fps).
We default 9:16 / 10s; Higgsfield's ad+film are 16:9 (or 21:9) / 15s / 24fps. Our default is fine for Reels but there's no explicit "decide platform FIRST, set aspect+duration every time" guard, and no reframe-to-9:16-from-a-16:9-master step. The skill's 60fps style default must be overridden to 24fps.

### GAP 10 — No camera-emotion / micro-beat-as-physics catalog.
We have "timestamped micro-beats" but not the emotion-decomposition catalog (anger = masseter pulse + carotid pulse + no-blink-at-climax; the 4 kinds of "surprise"), nor the camera-is-the-emotional-double mapping, nor the anti-AI test. This is the core of the film's "doesn't look AI" result.

### GAP 11 — No generate-N-then-harvest / keep-rate budgeting / batch-triage doctrine.
We approve-then-render one clip. The ad/film both budget ~1% keep rate, over-generate ~3x, "skim don't watch," and STOP-when->half-a-batch-shares-a-defect. We have no `keepers/` convention, no batch-size ramp (2→4→8 by confidence), no cut-on-action harvest step.

### GAP 12 — No HTML shotlist artifact / addressable prompt IDs.
The whole iterate-as-an-editor model ("edit prompt 21C") depends on a living, named/numbered prompt database. We track prompts as loose `NN_scene_*.txt` files with no Global Style Prefix linkage and no stable addressable IDs.

### GAP 13 — Agentic Builder not wired for client content/ads.
There is no path from a client engagement to "produce an ultra-realistic ad / brand film." The factory (`~/agentic-templates`) has no content/ad build category, no skill routing to this pipeline, no Element-registry-per-client convention, no credit ceiling tie-in.

---

## 3. PRIORITIZED, FILE-SPECIFIC UPGRADE LIST

### P0 — orchestration + the missing skills (the headline builds)

**P0.1 — Create `skills/seedance-director-shotlist/SKILL.md` (+ `reference/` + `templates/`).**
Port the on-disk `research/resources/shotlist-builder-unzipped/shotlist-builder/` into our repo as a first-class skill. Keep the 4-phase stateful loop (read script → asset manifest + file-naming + STOP → scope + top-down schema → emit shotlist). Copy the 7 reference docs (STYLE_BLOCK, PROMPT_PATTERNS, CAMERA_EMOTION, MICRO_BEATS, SPATIAL_BLOCKING, PROMPT_DENSITY, PLAN_TYPES) and `templates/HTML_TEMPLATE.md` verbatim. Add OUR adaptations: (a) an English/16:9/24fps variant for ad work alongside the Chinese/21:9 film variant; (b) MCP wiring (output a `references.json` handle→media_id map; fire via `generate_video`); (c) auto-chain (we run it on Opus 4.8, no human paste step); (d) a `--scene-override` lighting field. Output to a per-project `SHOTLIST.html` + addressable prompt IDs.

**P0.2 — Create `skills/seedance-director/SKILL.md`.**
Port `research/resources/Seedance-2-Skill.md` verbatim (parse → inventory → archetype router → engine rules → cut rules → bilingual EN+ZH JSON). Add our auto-chain: plain-English intent → this skill → directly call `mcp__claude_ai_Higgsfield__generate_video`. This is the IDEA→CLAUDE→HIGGSFIELD loop done with no human middleware — our explicit edge.

**P0.3 — Create `examples/prompts/seedance-2.0-viral-library/` with the 10 verbatim prompts.**
Save burger, bus, orb_electro, orb_ice, pov_gladiator, pov_horses, fight_train, fight_lollipop, anim_desert_hero, anim_3d_vs_2d as named `.txt` files (blood/franchise terms stripped, age-blind applied). Add a `SKELETONS.md` with the 5 reusable format skeletons + the photoreal grounding header + the Orb technical block + the negative-camera-lock snippet. This is the clone-and-adapt source the executor needs.

### P1 — craft + consistency (what makes it not-slop)

**P1.1 — Rewrite the motion-beat rule in `CLAUDE.md` (GAP 8 — correctness fix).**
Replace "break every 10s prompt into 4-6 beats" with the shot-dependent rule: timestamped `【镜头N】`/`0–3s` beats ONLY for intentional multi-shot clips; for a one-er, write "one continuous motion" and OMIT per-second beats (they force Seedance cuts). This is a behavior bug, not just an addition — bump priority.

**P1.2 — Add an asset-consistency section to `CLAUDE.md` (GAP 4) and a new `playbook/ASSET-CONSISTENCY.md`.**
Cover, with verbatim prompt patterns: product multi-view sheet, gray-background character sheets (batch wide), face-erase-to-one-face, 3/4 location angle, two-state reference rule (dry/wet), quality-recovery layer/mask composite, identity-preservation line atop wardrobe prompts, location bible (multi-angle composite), props-get-stills-only. Wire the MCP recovery composite (`remove_background` + alpha-composite onto the Soul original).

**P1.3 — Add the Global Style Prefix + style block as `playbook/STYLE-PREFIX.md` (EN) and `playbook/seedance-style-block.zh.md` (ZH).**
Ship both verbatim (English ad prefix + canonical Chinese block), the scene-type lighting variants, the standard forbid block, the 60:30:10 mood proportions, and the 24fps override note. Add the scene-scoped lighting-override pattern.

**P1.4 — Add camera-emotion + micro-beats-as-physics to `playbook/PROMPTING-PLAYBOOK.md` (GAP 10).**
Fold in the camera-is-the-emotional-double map, the lens-by-emotion table, the emotion-decomposition catalog (anger/anxiety/sadness/control/heaviness/shock/suppressed + 4 surprises), and the anti-AI test. Cross-reference the new `seedance-director-shotlist` reference docs to avoid duplication.

**P1.5 — Add the layout-map/schematic step (GAP 6) to `playbook/ASSET-CONSISTENCY.md` + the shotlist skill.**
Pattern: for any scene with 2+ characters or a key prop on a surface, first generate a top-down schematic via GPT Image 2 (~7 cr), register as `@<scene>_schematic`, reference in every cut. Include the verbatim "make a schematic - mark [landmark], lock [subject] to its [side], [N]x a person's height, on the same line."

**P1.6 — Add the NSFW-sanitizer + age-blind rule to `CLAUDE.md` IP filter (GAP 7 safety).**
Three transforms: reframe romantic→platonic ("as friends"), "wet/clinging/soaked"→"darkened from rain," never-describe-a-reference-photo's-contents (offload to @imageN). Add the age-blind labeling rule (never boy/girl/child/young/teen; label by role/clothing/action). Note failed gens are credit-free.

**P1.7 — Add Element-naming convention to `CLAUDE.md` (GAP 5).**
Per-project `ELEMENTS.md` / `references.json` mapping `@name → media_id`; "reference order = description order"; "re-paste to re-bind handles after add/remove"; reuse media_ids across consecutive shots; maintain pre/post-event prop variants.

### P2 — workflow doctrine + factory wiring

**P2.1 — Add the ultra-realistic ad loop + AI film loop to `CLAUDE.md`.**
Two new numbered loops (mirroring the existing reel + e-commerce loops): the 3-stage ad workflow (build/lock assets → shotlist skill → generate/diagnose/harvest) and the film 4-phase loop. Each routes to the new P0 skills.

**P2.2 — Add generate-N-then-harvest + keep-rate budgeting to `CLAUDE.md` known-issues + `PRODUCTION-CHECKLIST.md` (GAP 11).**
Doctrine: budget ~1% keep rate, over-generate ~3x, skim-don't-watch (judge composition first), STOP when >half a batch shares a defect, batch-size ramp 2→4→8 by confidence, a `keepers/` subfolder per scene, cut-on-action. Add the credit-bleed-trap warning and the "7-cr map steers 540-cr batch" economics.

**P2.3 — Add the aspect/duration/fps guard to `PRODUCTION-CHECKLIST.md` (GAP 9).**
A hard pre-render gate: "platform decided? aspect + duration + fps set explicitly?" + the reframe-to-9:16-from-16:9-master step (`mcp__claude_ai_Higgsfield__reframe`) so one skeleton ships both a YouTube 16:9 and a Reels 9:16.

**P2.4 — Update `playbook/PROMPTING-PLAYBOOK.md` exact-settings + economics table (GAP, accuracy).**
Correct/extend: per-tool exact settings (GPT Image 2 +7/+28 cr, Soul Cinema 8=1 cr, AI Cast 0.125/img, Cinematic Locations 1.25 cr, Nano Banana Pro 16 cr, Seedance ~135-330 cr / batch-4 540), the ~3,000-char Chinese cap, failed-gens-refunded. Our current playbook says 720p/12-assets — verify against the 1080p/15s/16:9 reality and note the per-deliverable override.

**P2.5 — Wire the Agentic Builder for client content/ads (GAP 13) — edits in `~/agentic-templates`.**
Add a build category "client-content-ad / brand-film" to the classify skill (`agentic-classify`) with this repo's pipeline as the gold-standard REFERENCE-BUILD; add skill routing in the per-client `CLAUDE.md` template to `seedance-director-shotlist` + `seedance-director` + the consistency playbook; add a per-client `ELEMENTS.md` registry convention; tie credit spend to the existing $15K Cost Controller ceiling and Visual Evidence Gate. (Keep the factory client-agnostic — the pipeline is the machine; the client's brand is the stamp.)

**P2.6 — Add the HTML shotlist artifact + addressable IDs convention to `CLAUDE.md` workspace conventions (GAP 12).**
Replace loose-`.txt`-only with: a per-project `SHOTLIST.html` (Global Style Prefix + named/numbered prompts 1A/1B/21C) as the addressable prompt database; iterate by ID ("edit prompt 21C"); keep `.txt` exports for CLI firing.

---

## 4. NEW SKILLS TO CREATE (summary)
1. `skills/seedance-director-shotlist/` — port of `shotlist-builder` (4-phase, EN+ZH variants, MCP-wired, auto-chained). **P0.**
2. `skills/seedance-director/` — port of the `seedance-director` plain-English→bilingual-JSON skill, auto-chained to `generate_video`. **P0.**

## 5. THE TWO BEHAVIOR BUGS TO FIX FIRST (not just additions)
- **Per-second beats on one-ers force cuts** (P1.1) — our current CLAUDE.md rule actively produces the wrong output for continuous shots.
- **60fps style default** — if we port the skill verbatim, override to 24fps (P1.3 / P2.4); the film team explicitly overrode it.
