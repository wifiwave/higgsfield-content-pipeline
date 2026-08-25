# Seedance 2.0 + Higgsfield — Master Prompting Playbook

**Source:** Official Higgsfield guide (`higgsfield.ai/blog/seedance-prompting-guide`) plus the 15-skill Seedance pack in `skills/seedance/`.
**Use for:** every Seedance 2.0 prompt you write.

## The one universal rule

Specify shot structure UPFRONT. At the top of every prompt: **shot count, total duration, aspect ratio.**

## Canonical prompt order

1. Shot count + total duration + aspect ratio
2. Camera type (transformation / orb / POV / fight / animation / continuous / cinematic)
3. Location + environment
4. Character description
5. Action sequence (numbered shots OR timeline timestamps like `0–3s`, `3–6s`)
6. VFX inline as `[VFX: description]`
7. Realism enforcement if needed (`no 3D, no cartoon, no VFX`)
8. Audio (`NO MUSIC / NO SFX` OR `SFX: [list]`)
9. What the camera is NOT doing (critical for POV / continuous shots)

## Format syntax

| Style | Shot pattern | Special rules |
|---|---|---|
| Transformation | 6+ shots, 15s, escalation arc (calm → threat → transformation → aftermath) | Number every shot, describe each beat explicitly |
| Orb / first-person | Single continuous shot, hyper-chaotic handheld, wide-angle + chromatic aberration | `[VFX: ...]` inline; lock perspective |
| POV | One continuous shot, "no cuts, no zoom, natural head movement" | Be explicit about what camera is NOT doing |
| Fight | Single continuous shot, beat-by-beat choreography, power-mismatch arc | Use ramp cues: `RAMPS TO SLOW MOTION` / `SNAPS BACK` |
| Animation | 15s broken into timed segments (`0–3s`, `3–6s`, etc.) | Keyframe image as style reference; include particle physics |
| Product / e-commerce | Continuous orbit or rotation, anamorphic 35mm look | Practical lighting, no plastic 3D feel |

## Camera vocabulary

Cinematographic terms register meaningfully. Use them:

`dolly`, `pan`, `tilt`, `tracking shot`, `crash zoom`, `orbit / 360-degree orbit`, `handheld shake`, `over-rotation`, `harsh correction`, `wide low-angle`, `medium`, `close-up`, `rack focus`, `depth of field`, `motivated camera movement`, `drop` (vertical descent), `settling` (stabilizing mid-shot).

## Lighting vocabulary

`golden dusk` / `golden hour` / `dramatic sunlight beams` / `low-key industrial` / `rim light` / `overhead industrial light casting deep shadows` / `practical lighting` / `motivated lighting`.

## Cinematic style language

`35mm film quality` · `ARRI ALEXA aesthetic` · `film grain, depth of field mastery` · `sharp focus, high detail texture` · `professional color grading` · `anamorphic 35mm, shallow depth of field` · `photorealistic, grounded realism`.

**Realism enforcer** (anti-plastic-CGI): `no 3D, no cartoon, no VFX`. Add this when monsters / creatures / objects keep coming out plasticky.

## Duration + aspect ratio syntax (placed at end of prompt)

```
Total: 15s / 6 shots / 16:9
Total: 15s / 1 shot / 9:16, 24fps
2.35:1, 24fps
```

For IG Reels / TikTok / Shorts work the default is `9:16` (vertical) .

## Audio rules

- `NO MUSIC, NO SFX` → silence.
- Or list cues with brackets: `SFX: [electric crackle], [sphere hum surge], [energy burst at 7s]`.
- Native audio sync works in Seedance 2.0, use it.

## Image-to-Video (I2V) discipline

- Reference uploaded images as `@image` (or whatever the platform uses).
- DO NOT redescribe what's already in the image. Assume Seedance sees it.
- Only describe motion, camera movement, lighting shift, mood.
- Typical: 1–4 images per prompt.
- Max 12 assets total per generation (images ≤9 / videos ≤3 / audio ≤3).

## VFX inline syntax

Put VFX in brackets, inline with the action it modifies:

```
He raises his hand [VFX: branching electric circuits pulsing with
white-blue current, sparks jumping between fingers] and the
streetlamp shatters above him.
```

This keeps shot flow readable while specifying exact visual appearance.

## Common failures + their fixes

| Symptom | Fix |
|---|---|
| Cuts when you wanted continuous | Add: `no cuts, no zoom, single continuous shot` |
| Smooth camera when you wanted chaos | Add: `hyper-chaotic handheld motion, constant micro-jitters, aggressive head swings, completely unstabilized` |
| Plastic / CGI creature | Add: `no 3D, no cartoon, no VFX` |
| Vague escalation | Number shots, write beat-by-beat actions, explicit progression |
| POV breaks (suddenly third-person) | Add: `first-person POV throughout, lock perspective, do not cut to external angle` |
| Comedy feels forced | Add: `add a visual gag in the background` — Seedance improvises one |

## Timeline prompting (the cinematic mode)

The advanced pattern. Instead of numbered shots, use timestamps + camera direction:

```
0:00–0:03  Wide low-angle dolly-in on the lone figure standing in fog.
0:03–0:06  Tracking shot 90° around her, golden rim light kicks in.
0:06–0:10  Crash-zoom to close-up on her eyes opening.
0:10–0:15  Pull back to extreme wide as the storm clears.
```

This separates "scattered clips" from "actual video sequences." Use this for anything that needs to feel directed.

## The 15 skill packs (when to pick which)

Local at `skills/seedance/`. Pick based on the deliverable type:

| Skill | When to invoke |
|---|---|
| `01-cinematic` | Film-grade trailers, narrative shots, anything mood-driven |
| `02-3d-cgi` | Stylized CGI, abstract product moments |
| `03-cartoon` | Anime / cartoon-aesthetic content |
| `04-comic-to-video` | Bringing a still comic panel to life |
| `05-fight-scenes` | Action choreography, single-take fights |
| `06-motion-design-ad` | Kinetic typography, motion-graphics ads |
| `07-ecommerce-ad` | Product demos, e-com hero videos |
| `08-anime-action` | Anime-style action sequences |
| `09-product-360` | 360° product rotation, hero shots |
| `10-music-video` | Beat-synced music video work |
| `11-social-hook` | Short 3–7s scroll-stoppers for IG/TikTok hooks |
| `12-brand-story` | 30–60s brand narrative |
| `13-fashion-lookbook` | Fashion campaigns, model walks |
| `14-food-beverage` | Food/drink hero footage, pour shots |
| `15-real-estate` | Property walkthroughs, exterior reveals |

To invoke: open the matching `SKILL.md` and follow its template. The skill outputs a Seedance-ready prompt; we then paste into Higgsfield.

## Output constraints (hard limits)

- Output duration: **4–15 seconds per generation**. Longer Reels are edited from multiple gens.
- Resolution: **720p** with native sound.
- Max assets per gen: **12 total** (≤9 images < 30 MB each / ≤3 videos < 50 MB each / ≤3 audio < 15 MB each, all clips 2–15s).

## Quick checklist before every render

- [ ] Shot count / duration / aspect ratio at top
- [ ] Camera vocabulary specific (no "nice camera move" — name the move)
- [ ] Action numbered or timestamped
- [ ] VFX in `[brackets]` inline
- [ ] Realism enforcer if you keep getting CGI plastic
- [ ] Audio explicit (silence or SFX list)
- [ ] For POV/continuous: what camera is NOT doing
- [ ] Duration + aspect ratio at end

## Sources

- [Seedance 2.0 Prompting Guide (Higgsfield official)](https://higgsfield.ai/blog/seedance-prompting-guide?fpr=christian83)
- [Seedance 2.0 product page](https://higgsfield.ai/seedance/2.0?fpr=christian83)
- [Seedance 2.0 Prompt Library](https://www.seedance2prompt.com/)
- [Seedance 2.0 Prompt Guide 2026 — 30+ Prompts](https://www.seedance.tv/blog/seedance-2-0-prompt-guide)
- [awesome-seedance-2-prompts (2000+ curated)](https://github.com/YouMind-OpenLab/awesome-seedance-2-prompts)
- [Tutorial — Seedance 2.0 with Claude + Higgsfield (YouTube)](https://www.youtube.com/watch?v=tYJQusOS2jI)
- [Timeline Prompting with Seedance 2.0 — MindStudio](https://www.mindstudio.ai/blog/timeline-prompting-seedance-2-cinematic-ai-video)
- [ByteDance Dreamina Seedance 2.0 docs](https://docs.byteplus.com/en/docs/ModelArk/2222480)
- [Pollo AI Seedance 2.0 guide](https://pollo.ai/hub/seedance-2-0-prompt-guide)
- [Morphic — Seedance step-by-step](https://morphic.com/resources/how-to/seedance-guide)
