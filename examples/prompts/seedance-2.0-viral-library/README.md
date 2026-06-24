# Seedance 2.0 viral-format prompt library

The 10 verbatim prompts behind the five viral Seedance 2.0 formats, plus reusable fill-in-the-blanks skeletons in `SKELETONS.md`. Source: the official "Full Prompts used in this video" share page for the Higgsfield breakdown (research/analysis/harvest-PsQovs2FwqQ.md). Operators clone a `.txt`, adapt the bracketed fields per the matching skeleton, and render.

Every prompt is the model's published wording, with one carve-out: blood clauses and any franchise, celebrity, or age terms were stripped, and subjects relabeled by role/clothing/action (age-blind). Each file's header states whether it was sanitized and exactly what changed.

| File | Format | Inputs | Total settings |
|---|---|---|---|
| `burger.txt` | Transformation | 4 images | 15s / 6 shots / 16:9 |
| `bus.txt` | Transformation | 3 images | 15s / 6 shots / 16:9 |
| `orb_electro.txt` | Orb (first-person power) | 1 image (location) | 15s / 1 shot / 16:9 |
| `orb_ice.txt` | Orb (first-person power) | 1 image (location) | 15s / 1 shot / 16:9 |
| `pov_gladiator.txt` | POV | 1 image (start frame) | 15s / 1 shot / 16:9 |
| `pov_horses.txt` | POV (minimal) | 1 image | none stated |
| `fight_train.txt` | Fight | 2 images | 15s / 1 shot / 16:9 |
| `fight_lollipop.txt` | Fight | 2 images | 15s / 1 shot / 16:9 |
| `anim_desert_hero.txt` | Animation | 1 image (keyframe) | 15s / 1 shot / 16:9 |
| `anim_3d_vs_2d.txt` | Animation (minimal) | 0 (text only) | none stated |

The library ships 16:9 throughout. Set 9:16 for Reels and TikTok, but decide the platform first and set aspect and duration explicitly. Read `SKELETONS.md` for the per-format template, the photoreal grounding header, and the realism-negatives snippet (`no 3D, no cartoon, no VFX`). For the full prompting reference, see `../../../playbook/PROMPTING-PLAYBOOK.md`.
