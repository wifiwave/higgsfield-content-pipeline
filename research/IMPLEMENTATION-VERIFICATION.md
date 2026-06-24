# Higgsfield Skill Upgrade: Implementation Verification

Verified on 2026-06-23. Each item was confirmed to exist on disk and to be non-trivial (real content, not a stub). YAML frontmatter was validated with a strict PyYAML loader. Em-dash scan run across every authored doc, with ported source files, verbatim prompts, and ported Chinese excluded per scope.

## PASS / FAIL table

| # | Upgrade item | Status | Evidence |
|---|---|---|---|
| 1 | `skills/seedance-director-shotlist/SKILL.md` (valid frontmatter) | PASS | 214 lines. Frontmatter parses clean under PyYAML: keys `name`, `description`. `name: seedance-director-shotlist`. Description double-quoted (the colon-in-description YAML break Agent A reported is fixed). Skill loads (appears in the live skill registry). |
| 2 | shotlist `reference/` (7 docs copied) | PASS | All 7 present: CAMERA_EMOTION, MICRO_BEATS, PLAN_TYPES, PROMPT_DENSITY, PROMPT_PATTERNS, SPATIAL_BLOCKING, STYLE_BLOCK. `diff` against `research/resources/shotlist-builder-unzipped/.../reference/` confirms all 7 are verbatim ports (identical). |
| 3 | shotlist `templates/` | PASS | `templates/HTML_TEMPLATE.md`, 140 lines, 93 lines contain HTML tags (real self-contained scaffold with placeholders, not a stub). |
| 4 | shotlist `reference/AUTO_CHAIN_MCP.md` | PASS | 132 lines. OUR addition: documents the `references.json` handle-registry schema and the Higgsfield MCP wiring (`generate_image` / `generate_video`, no paste step). |
| 5 | `skills/seedance-director/SKILL.md` (valid frontmatter, engine rules preserved, auto-chain added) | PASS | 249 lines. Frontmatter parses clean: `name: seedance-director`, description double-quoted. ENGINE RULES section present (line 93, `## SEEDANCE 2.0 — ENGINE RULES`, verbatim ported engine). Auto-chain section present (line 231, `## Integration: auto-chain on Opus 4.8`) wiring `mcp__claude_ai_Higgsfield__generate_video`. Skill loads in registry. |
| 6 | `examples/prompts/seedance-2.0-viral-library/` (10 .txt + SKELETONS.md) | PASS | Exactly 10 `.txt` files (burger, bus, orb_electro, orb_ice, pov_gladiator, pov_horses, fight_train, fight_lollipop, anim_desert_hero, anim_3d_vs_2d) + SKELETONS.md (168 lines) + README.md. |
| 7 | `playbook/ASSET-CONSISTENCY.md` | PASS | 15.9 KB. Frontmatter + the cinema-vs-slop craft (face-erase, two-state references, schematic trick, quality-recovery composite). |
| 8 | `playbook/STYLE-PREFIX.md` | PASS | 6.2 KB. Committed English Global Style Prefix preset + scene-scoped lighting override + 60:30:10 + forbid block. |
| 9 | `playbook/seedance-style-block.zh.md` | PASS | 9.9 KB. Canonical Chinese style block + 5 scene-type lighting variants, ported verbatim from on-disk STYLE_BLOCK.md with English glosses. |
| 10 | CLAUDE.md: motion-beats bug fixed (no longer mandates 4-6 beats unconditionally) | PASS | Section retitled "Motion prompts: shot-dependent beats (NOT every clip gets beats)" (line 81). Explicitly states per-second beats are NOT universal; multi-shot is "the only case where beats belong"; continuous one-er must OMIT per-second beats. README "Hard-won lessons" line aligned to the same doctrine. |
| 11 | CLAUDE.md: IP-filter NSFW + age-blind present | PASS | NSFW-sanitizer with three transforms (line 125). Age-blind labeling mandatory, EN + ZH trigger words (line 130). |
| 12 | CLAUDE.md: Element-naming present | PASS | `### Element-naming convention` (line 158): `@refs` to `media_id`, reference-order rule, re-paste-to-rebind, per-project `ELEMENTS.md` / `references.json`. |
| 13 | CLAUDE.md: 2 new loops present | PASS | "The ultra-realistic ad loop (3 stages)" (line 54) and "The AI film loop (4 phases)" (line 62). |
| 14 | PROMPTING-PLAYBOOK.md: camera-emotion + micro-beat catalog + credit-economics table | PASS | "Emotion as physics (the micro-beat catalog)" (line 200); camera-emotion sync covered; "Settings and credit economics" (line 286) with a real per-tool credit table (GPT Image 2, Soul Cinema, AI Cast, Locations, Nano Banana Pro, Seedance) plus a deliverable-cost table. |
| 15 | PRODUCTION-CHECKLIST.md: pre-render gate + generate-N-harvest | PASS | "Pre-render gate (hard stop before any clip-level spend)" (line 39) and "Generate-N-then-harvest (the iterate-cull doctrine)" (line 50). |
| 16 | README.md updated | PASS | What's-inside table lists both new skills, the viral library, and the new playbook docs; new "For multi-scene ads and films" section; skill count 19 to 21; credits/licenses honestly attribute the shotlist port. |
| 17 | install.sh updated | PASS | The existing dynamic `find skills -name SKILL.md` loop auto-discovers both new skills (verified: installer links `seedance-director-shotlist` and `seedance-director`, reports "21 skills linked"). Comment updated to name the new count and skills. zh-CN subfolders correctly skipped. |

## YAML frontmatter validation

All 21 non-zh-CN SKILL.md files were loaded with PyYAML.

- The 2 NEW skills (`seedance-director-shotlist`, `seedance-director`): PASS. Both parse to a mapping with non-empty `name` and `description`. Descriptions are double-quoted, so the colons inside them parse correctly.
- The 15 PRE-EXISTING vendored `skills/seedance/*` skills: their unquoted descriptions contain `Triggers on:` and trip a strict YAML loader ("mapping values are not allowed here"). This is a PRE-EXISTING condition, untouched by this upgrade (`git status` shows zero changes under `skills/seedance/`), and out of scope. Claude Code's own lenient frontmatter parser reads them fine in practice. Logged as a gap below for awareness, not introduced by this work.

## Em-dash scan (OUR prose only)

Scope: report em-dashes (U+2014) in our authored prose; ignore verbatim quoted prompts, ported Chinese, and source files.

Fixed in this pass (were in our authored prose):
- `skills/seedance-director-shotlist/SKILL.md`: phase headers (Phase 1-4) and the File-map cross-reference list converted from em-dash to colon / parentheses.
- `skills/seedance-director-shotlist/reference/AUTO_CHAIN_MCP.md`: Cross-references list converted to colons (also stripped internal "(Agent D/E)" build artifacts).
- `playbook/PROMPTING-PLAYBOOK.md`: title and two table/checklist cells.

Remaining em-dashes, all in excluded categories (left intentionally):
- `skills/seedance-director-shotlist/SKILL.md` line 34: `24fps——必须...` is ported verbatim Chinese render-override text.
- `skills/seedance-director/SKILL.md`: ported source skill (section headers, verbatim EN+ZH JSON example prompts, ported engine-rule prose).
- `skills/seedance-director-shotlist/reference/*.md` (7 docs): verbatim ports, byte-identical to the on-disk source.
- `playbook/seedance-style-block.zh.md`: ported Chinese style block.
- `playbook/STYLE-PREFIX.md`: the em-dashes sit inside the literal Global Style Prefix preset block and inline preset examples (prompt content glued to renders, not prose).
- `playbook/ASSET-CONSISTENCY.md` line 48: inside a verbatim example prompt blockquote.
- `playbook/PROMPTING-PLAYBOOK.md` lines 326-332: external article link titles (verbatim source titles, must not be altered).
- `examples/prompts/seedance-2.0-viral-library/*.txt` and `SKELETONS.md`: verbatim viral prompts and bracketed prompt skeletons (prompt content).

No em-dash violations remain in our explanatory prose.

## Gaps

1. The 15 pre-existing vendored `skills/seedance/*` SKILL.md files have unquoted descriptions containing colons, which fail strict YAML parsing. Not introduced by this upgrade and not in scope. If a strict-YAML consumer is ever added, double-quote those 15 descriptions (the same one-line fix Agent A applied to the new skills). Claude Code's current loader tolerates them, so the skills work today.

No other gaps. All 17 upgrade items present and non-trivial; README and install.sh updated; both new skills load and link.
