---
name: style-prefix
description: The committed Global Style Prefix (EN) glued to every Seedance prompt so one edit re-grades a whole film, plus the scene-scoped lighting-override pattern, the 60:30:10 mood proportions, and the standard forbid block.
---

# Global Style Prefix (EN)

This is the committed style preset for English / 16:9 / 24fps cinematic output. Glue it to the top of every prompt in a shotlist. Because it is one block applied everywhere, changing it once re-grades the entire film. The named, numbered prompts (1A, 1B, 2A...) inherit it; you edit the prefix once instead of editing every shot.

Source of truth: the verbatim Global Style Prefix harvested off the Higgsfield official ad tutorial (`3rDs6FhFoUQ`), where it was glued to every ad prompt. The render stack was GPT Image 2 + Soul Cinema + AI Cast + Cinematic Locations for assets, Seedance 2.0 for video, orchestrated by Claude Opus 4.8.

## The verbatim Global Style Prefix (glue to every prompt)

```
Style: 8K IMAX commercial, 16:9 widescreen. Photorealistic — no 3D render, no game engine.
Lighting: Natural light only — contre-jour backlight, camera on shadow side, atmospheric haze throughout. Key light from sky and windows only. No artificial lightning.
Color: 60:30:10 — dominant / secondary / accent.
Camera: Physical cine lens. 180° shutter motion blur.
Skin: Pore-level realism — vellus hair, asymmetric moles, capillary flush, pore-shadow matching on-set light.
Acting: Hollywood — micro-pauses before reactions, precise eye-line, living eyes with catch-lights, chest rise from breathing. Characters never standing, always reacting.
Physics: Gravity and inertia respected — mass has real weight, correct contact shadows. No floating props.
Composition: Rule of thirds + golden ratio. Every person moving from frame one.
Continuity: Characters, props, environment identical across every cut. No identity drift.
Technical: 24fps smooth motion. 8K detail. No jitter.
Audio: Diegetic dialogue and environmental SFX only. No music. No subtitles.
```

Note on the dashes inside the block: those are em-dashes from the source ad and are preserved verbatim. They live inside the quoted prompt, not in this file's own prose, so they stay exactly as the tutorial wrote them. Copy the block as is.

## CORRECTION: 24fps, not 60fps (override the source skill default)

The source `shotlist-builder` skill on disk defaults to 60fps in its canonical block. That is wrong for cinematic output and the film team explicitly overrode it. Force 24fps everywhere.

- The Global Style Prefix above already reads `Technical: 24fps smooth motion.` Keep it that way.
- 24fps with a 180-degree shutter equals a 1/50s exposure. That pairing is what gives the motion blur its film cadence. A 60fps clip reads as video, not cinema.
- If you ever paste a block that says 60fps, change it to 24fps before you render. This is a deliberate correction, not an oversight.
- 24fps also governs assembly: cut on a 24fps timeline, and repair any non-24fps clip rather than mixing frame rates.

## Scene-scoped lighting override

Keep the global prefix for continuity across the whole film, then override the lighting for ONE scene when that location demands it. Every other scene inherits the default unchanged. This is how you serve both an interior calm scene and a harsh midday exterior from a single shotlist.

Pattern: address the override to one scene only, restate the lighting you want, leave everything else inheriting.

Verbatim example from the tutorial (scene 2 only):

```
for scene 2 only - override the prefix lighting. bright genuinely sunny midday, strong direct sun high and frontal behind the camera, deep blue sky, crisp hard-edged shadows on the track, saturated color.
```

Global lighting fix (when the whole film needs the change, not one scene), verbatim:

```
change the style prefix for the whole shotlist - kill the contre-jour and shadow-side framing, go soft even daylight lit from the camera side, bright and clean. apply to every prompt.
```

Rule of thumb: if the look is wrong everywhere, rewrite the prefix once. If it is wrong in one location, scope the override to that scene.

## 60:30:10 mood proportions

The prefix declares `Color: 60:30:10 — dominant / secondary / accent.` Pick the actual proportions to match the scene's mood, then state them explicitly in the prompt so the model is not guessing.

| Mood | Proportion (dominant / secondary / accent) |
|---|---|
| Cold conflict / tension | 60% cool blue / 30% concrete grey / 10% red accent |
| Warmth / intimacy | 60% warm tungsten / 30% deep brown / 10% amber |
| Danger / panic | 60% deep red / 30% black / 10% sodium orange |
| Sci-fi / tech | 60% black / 30% cool grey / 10% accent (purple / cyan) |

State the chosen ratio inline, for example: `Color: 60:30:10 — cool blue / concrete grey / red accent.`

## Standard forbid block

Append the forbid block so the render stays photoreal and does not drift into a game-engine or oversaturated look:

```
No 3D render, no game engine, no game-CG cutscene look, no neon, no oversaturated color, no HDR feel.
```

For wide shots and any lens 35mm or wider, also forbid optical distortion so architectural lines stay straight:

```
No optical distortion: no barrel distortion, no pincushion distortion, no fisheye, no wide-angle warp. Lines stay straight, composition stays flat.
```

## How this connects to the rest of the pipeline

- One Global Style Prefix plus named/numbered prompts is the whole point: change the look once, propagate everywhere; edit one named shot surgically.
- Aspect ratio is explicit per deliverable. This preset is 16:9 (the ad workflow). The workspace reel default is 9:16. Swap the aspect ratio when the deliverable changes; never assume it.
- The Chinese render-prompt equivalent of this block (with practicals-only lighting and the five scene-type lighting variants) lives in `playbook/seedance-style-block.zh.md`. Use the EN preset for the English / 16:9 ad workflow and the ZH block for the Chinese / 21:9 film workflow.
- `No music. No subtitles.` in the prefix matches the workspace rule that every clip renders with diegetic sound only; one unified music bed gets laid in post.
