# Seedance 2.0 + Higgsfield: Master Prompting Playbook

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
- Typical: 1–4 images per prompt. The film workflow uses up to 5 references per shot (character, location two-view, prop, photo wall, hero prop).
- Reference order = description order. The first entity you describe binds to `@image1`. If you add or remove a reference after pasting, re-paste the prompt to re-bind the handles.
- Upload references SEPARATELY, never as one montage. The model holds each element's identity better under heavy zoom when each is its own attachment.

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
| Comedy feels forced | Add: `add a visual gag in the background` (Seedance improvises one) |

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

Reconciled against the three Higgsfield production teardowns (the ad, the film, the viral-format breakdown). The earlier 720p / 12-asset notes were stale; the real numbers are below.

- Output duration: **4–15 seconds per generation**, 15s is the hard cap (the `seedance-director` skill defaults to 10s). Longer Reels and ads are cut from multiple 15s gens. Generate long (15s), trim short (the usable take is often only 4–5s).
- Resolution: **1080p** with native sound. The ad rendered Seedance at 1080p; the film rendered 21:9 at 2016×864. You can exceed this in post with `upscale_video` to 2K/4K. The "8K IMAX" string in the style block is a look directive, not the render resolution.
- Prompt length cap: **~3,000 characters** per Seedance prompt (verify the current cap before relying on it). Chinese fits far more shot detail under the cap because it is 1–2 characters per concept versus 5–10 in English. The `seedance-director` skill keeps its Chinese output under ~1,800 chars.
- Failed and restricted (NSFW / IP) generations are **FREE, credits are refunded**. Re-fire without cost anxiety, but run `generate list` first so a flaky "Cannot reach" error does not double-spend on a job that actually submitted.

## Quick checklist before every render

- [ ] Shot count / duration / aspect ratio at top
- [ ] Camera vocabulary specific (no "nice camera move", name the move)
- [ ] Action numbered or timestamped
- [ ] VFX in `[brackets]` inline
- [ ] Realism enforcer if you keep getting CGI plastic
- [ ] Audio explicit (silence or SFX list)
- [ ] For POV/continuous: what camera is NOT doing
- [ ] Duration + aspect ratio at end

## Camera as the emotional double

The single most-violated rule in AI video: people pick the camera move by what looks "cinematic" instead of by what the focal character is feeling. Correct it explicitly in every prompt. The camera is the focal character's emotional double. Its movement, lens, and shot duration are dictated by that character's state, not by a stock idea of "good camerawork." Anger gets nervous handheld. Calm gets smooth handheld breathing. Shock freezes. (Ported from the `shotlist-builder` skill's `CAMERA_EMOTION.md`, the same file the new `skills/seedance-director-shotlist/` skill carries verbatim, do not re-author the Chinese clauses here, read them there.)

### Movement-to-emotion map

| Focal character emotion | Camera behavior |
|---|---|
| Anger / rage / tension / on edge | Handheld breathing, jittery and unstable. Broken breath rhythm, visible vertical and horizontal twitches. Small amplitude, irregular rhythm. No stabilizer. |
| Calm / control / confidence | Handheld breathing, smooth. Steady breath, regular micro-amplitude only. No stabilizer. |
| Sadness / vulnerability | Handheld, slow and low. Lower breath frequency, slight downward camera drift. |
| Shock / revelation | Static plus a very slow push-in or pull-out. Sharp freeze at the start, then ≤15cm of movement across the whole shot. |
| Action | 60fps motion, 180-degree shutter. Clean motion blur within shutter range only, no smear beyond it. |
| Final beat / verdict | A 0.3 to 0.5 second top-shot freeze, straight from above. All positions frozen, time stops. |

When emotion changes inside one continuous take (rage easing to control), the camera changes synchronously. Write it in phases and tie each camera phase to a numbered acting beat (1, 2, 3...) so the model knows when in the take to transition. The verbatim Chinese phase clauses live in `skills/seedance-director-shotlist/reference/CAMERA_EMOTION.md` section 2.

### Lens by emotion / shot type

| Use | Lens | Aperture |
|---|---|---|
| Extreme tight emotional close-up (forehead to chin fills the frame) | 85mm or 100mm | F1.4 |
| Mid dialogue, two-shot | 50mm | F2.0 to F2.8 |
| Wide / establishing | 35mm | F4 to F5.6 |
| Insert / detail of an object | 50mm or 85mm, focus locked on the object | F1.4 |
| Macro (pores, droplets, fabric) | 45mm macro | F2.8 |

Rules that pair with the lens choice:
- Never write `zoom`. Always specify physical camera movement (dolly, track, crane, push-in, pull-out).
- For a slow insert dolly, give the exact distance and time (for example, ~10 to 15cm of travel across the whole 7 seconds, slow enough to be barely perceptible).
- Forbid optical distortion on any wide or fast lens (no barrel, no pincushion, no fisheye, lines stay straight).
- Lock the focus plane on tight inserts and emotional close-ups (F1.4, no rack focus, no autofocus jumps).
- For handheld, note the no-stabilizer rule AND a bounded "breathing micro-shake" clause so it does not go wild.

### Shot duration by type

| Shot type | Duration |
|---|---|
| Hard-cut intro / flash establishing (split-second wide) | 0.3 to 0.5 sec (a fraction of a second, not a full second) |
| One dialogue line, mid-length | 3 to 7 sec |
| Reaction without words, with an emotional arc | 5 to 10 sec |
| Insert / wide / freeze | 0.3 to 2 sec |
| Emotional close-up with a full 5 to 7 beat arc | 8 to 15 sec |

The full prompt envelope is 15 seconds. Divide it internally using these durations for a multi-shot prompt.

## Emotion as physics (the micro-beat catalog)

Never leave a generic emotion in a prompt. "Looks angry" / "looks sad" / "surprised" produce AI video. Every emotional direction decomposes into specific muscle movements, breath, eyes, and skin. This is the single biggest difference between a prompt that produces a moving portrait and one that produces a performance. (Catalog ported from `MICRO_BEATS.md`, carried verbatim by `skills/seedance-director-shotlist/`; the source file holds the verbatim Chinese tokens.)

When the script says "the character looks [generic emotion]," stop and decompose it. If you cannot decompose it confidently, offer the variants and let the user pick (every general adjective has 3 to 5 distinct physical realizations, see the four surprises below).

### Anger / determination / rage
- Masseter (jaw muscle) pulses visibly through the skin
- Carotid pulse visible at the neck
- Temple vein raised
- Nostrils flare on the stressed words
- Pupils constrict (focus tightening)
- Outer eye corners tighten (genuine intensity, not a cheap squint)
- No blink at the climax moment
- Sweat beads at the brow ridge and nostrils

### Anxiety / nervousness
- One visible throat swallow
- A short shallow inhale before the line
- Tongue wets the dry lower lip
- Lower lip tucks in slightly
- Cheek capillaries flush red
- Pupils dilate on the keyword
- Unless explicitly stated, no crying

### Sadness / vulnerability (without tears)
- Outer eye corners droop
- Eyes wet with catchlight, but they do NOT run, well up, or glisten with tears
- Corrugator muscle (brow center) knits
- Lips tremble slightly
- Head dips slightly

### Control / calm / superiority
- Even, steady breath (in contrast with a tense opponent)
- Relaxed fingers and arms
- Slow, even blink
- Slight chin lift
- A Duchenne smile (crow's-feet at the outer eye) that BUILDS gradually, not starting from a finished state

### Heaviness / weighed-down
- Shoulders sink
- Head dips slightly
- Deep, slow breath
- Voice lower and more muffled than usual
- Head tilts 5 to 15 degrees on the answer

### Shock / freeze
- Body freezes for 0.3 to 0.5 sec at the opening instant, no movement
- Pupils dilate in the frozen instant
- Lips part silently
- A delayed, sharp nasal inhale after the freeze ends
- Eyes lock on the trigger source, no blink, no gaze shift

### Suppressed emotion (the hardest, physical resistance)
- Every facial muscle is fighting the emotion rising up
- Masseter slowly contracts at the cheekbone
- A delayed, forceful throat swallow
- Eyes gradually wet, tears pool and glaze the eyeball, but they do NOT fall
- A slow, deep, controlled inhale with visible chest rise
- The jaw quivers once, instantly tightened back

### The four surprises (always disambiguate which one)
- **Light positive surprise:** eyebrows lift slightly, lips part slightly, pupils dilate ~0.3 sec, one soft inhale through the nose, no extra movement.
- **Shock surprise:** sharp inhale through the mouth, eyes wide and pupils dilated, body freezes in place, one hand involuntarily lifts to the chest, lips part silently.
- **Disbelief surprise:** one slow blink, head tilts slightly, lips press together, only one eyebrow lifts, gaze locked on the trigger.
- **Surprise with joy:** eyes light up (catchlight intensifies), the smile BUILDS gradually rather than appearing complete, shoulders relax and drop, one easy exhale.

### How to use the catalog
- For an emotional arc inside one take, write a numbered beat sequence (1, 2, 3...) with the specific muscle/breath/eye change per beat, and state what must stay visible on the face through the whole arc (eyebrows, jaw, breath, eyes). Tie each numbered beat to the matching camera phase from the section above.
- Every spoken line gets three parts: a pre-line beat (swallow, inhale, lip lick, posture shift), mid-line emphasis cues (which words drive the nostrils, intonation, pupils), and a post-line beat (about 0.5 sec held breath, then release).
- Listeners blurred in bokeh are NOT static. Give their head and gaze direction, micro-movements, and a reaction to key moments, staggered. Three characters never sync perfectly, always offset them by 0.3 to 0.5 sec.

### Forbidden in performance
- "Just stands there talking" (there is always a micro-movement)
- Cartoony grimaces or over-mugging
- "Eyes to the ceiling" for thinking (name a specific gaze direction instead)
- Tears by default (only if the script explicitly calls for them)
- Perfect synchronization across multiple characters (always stagger)
- Generic "looks tense" / "looks happy" (always decompose into muscle, breath, eyes)

### The anti-AI test
Before delivering any prompt, read the performance section and ask:
> Could this come from an AI prompt template? Or does it read like notes from a director who watched the actor rehearse?

If it reads templated, rewrite. The micro-beats should feel like they came from a specific performance, not a checklist.

## Settings and credit economics

Exact values pulled from the three Higgsfield teardowns (the headphones ad, the HELL GRIND film, the five-format breakdown). Use this to budget a batch before firing it, and to pick the cheap iteration surface (stills) over the expensive one (video). The governing law from all three: stills are cheap, clips are not, so establish and lock the look in stills before spending clip credits.

### Per-tool settings and cost

| Tool | Role | Settings | Credit cost |
|---|---|---|---|
| GPT Image 2 | Product sheets, face-erase, outfits, prop sheets, schematics, set edits | Auto / High / 2K; batch 1 or 4 | 1 edit = +7 cr; batch of 4 = +28 cr |
| Soul Cinema | Photoreal hero and character sheets, loose cinematic stills | Gray background; batch wide | 8 images = 1 cr |
| AI Cast | Side-character cast contact sheets (front, back, face per persona) | 2K; batch 10/10 | ~0.125 cr per image (10 = 1.25 cr) |
| Cinematic Locations | All locations, always at a 3/4 angle | 2K; batch ~12 | 1.25 cr per batch |
| Nano Banana Pro | Film environment and prop stills, edits | 4K / 6336×2688 (21:9); batch 4 | ~16 cr per batch |
| Seedance 2.0 | All video (T2V, I2V, start-frame). One generation is a full multi-shot clip. | 1080p; 15s cap (10s default); 16:9, 9:16, or 21:9; batch 4 to 8; audio On; ~3,000-char prompt cap | ~135 to 330 cr per run; a batch of 4 ≈ 540 cr (batch discount 720 → 540 seen) |

Notes that change the math:
- The "8K IMAX" in every style block is a look string, not a render setting. Seedance renders 1080p; upscale in post if you need more.
- Failed and restricted (NSFW / IP) generations are FREE, credits are refunded. Run `generate list` before re-firing a flaky job so you do not double-spend.
- A 7-credit GPT Image 2 schematic steers a 540-credit Seedance batch. Spend the cheap credits to constrain geography before brute-forcing the expensive ones.

### Reference budgets

| Deliverable | Generations | Credits | Keep rate |
|---|---|---|---|
| Finished 5-scene ad (~60s) | 56 | 6,725 | best few seconds harvested per take |
| Single hardest film shot (10s of footage) | 72 | (part of the film total) | ~1 of 64 video gens survives |
| HELL GRIND film, 4 days | 48,336 | 4,441,352 (~$266K) | ~1% (about 800 assets → 8 in the cut) |

The keep-rate truth: budget for roughly 99% waste on a film, and treat the deliverable as the best few seconds out of dozens of takes, cut together. Lock the script before any long-scene generation (a mid-scene script change scrapped ~100,000 credits). Iteration is the skill, not one-shot success.

### Credit discipline (before any batch)
- Check `balance` / `show_plans_and_credits` (or `higgsfield account status`) before a big run. Warn the operator before a planned batch exceeds their balance.
- Approve the still (~15 cr range) before firing the clip (~135 to 330 cr). Never spend clip credits on an unapproved keyframe.
- The named credit-bleed trap: opening Seedance and typing a prompt from scratch leads to overload, then tweaks, then re-runs, and "20 generations later you spend a fortune and your initial idea is a mess." The shotlist and style-block discipline (see `skills/seedance-director-shotlist/`, `skills/seedance-director/`, `playbook/STYLE-PREFIX.md`, `playbook/seedance-style-block.zh.md`, and `playbook/ASSET-CONSISTENCY.md`) exists to prevent exactly this.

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
