# Seedance 2.0 viral-format skeletons

Five reusable prompt skeletons, one per viral format, reverse-engineered from the 10 verbatim prompts in this directory. Each skeleton is a fill-in-the-blanks template plus the library file that exemplifies it. Clone the skeleton, swap the bracketed fields, keep the structural blocks intact.

The verbatim source prompts (sanitized for blood, franchise, celebrity, and age terms) sit alongside this file as `.txt`. Read the matching exemplar next to the skeleton so you can see the structure filled in by hand.

| Format | Skeleton | Exemplar files | Shot structure |
|---|---|---|---|
| 1 Transformations | 3-act + numbered shots | `burger.txt`, `bus.txt` | 6 shots / 15s |
| 2 Orbs | first-person power, technical camera block | `orb_electro.txt`, `orb_ice.txt` | 1 continuous shot / 15s |
| 3 POVs | locked perspective, negative-camera-lock | `pov_gladiator.txt`, `pov_horses.txt` | 1 continuous shot / 15s |
| 4 Fights | choreography beat-by-beat | `fight_train.txt`, `fight_lollipop.txt` | 1 continuous shot / 15s |
| 5 Animation | timed segments, keyframe style ref | `anim_desert_hero.txt`, `anim_3d_vs_2d.txt` | 1 shot / 15s (or minimalist) |

## The one global rule

State your shot structure at the top of every prompt: the number of shots, the total duration, and the aspect ratio. Everything else follows. Every published Seedance 2.0 example closes with a `Total:` line, e.g. `Total: 15s / 1 shot / 16:9`. The library ships 16:9 throughout. Set 9:16 instead for Reels and TikTok, but decide the platform first and set aspect and duration explicitly (do not inherit a default).

## Two shared snippets (paste into the skeletons below)

### Photoreal grounding header
The technical block that keeps superpowers and creatures from reading as cartoon CGI. This is the verbatim Orb header (it is the densest grounding block in the library). Use the full block for Orbs and POVs; trim to the first line for Transformations where numbered shots already carry the camera direction.

```
Single continuous shot, first-person POV perspective, the camera IS [pronoun] eyes, hyper-chaotic handheld motion, completely unstabilized, violent raw human movement, constant micro-jitters, aggressive head swings, abrupt jerks, frequent over-rotation and harsh correction, moments of near motion blur loss, no smoothness at all, no stabilization, wide-angle lens (strong distortion), subtle chromatic aberration near frame edges, 15 seconds, [pronoun] hands always visible in frame, no music only raw SFX, cinematic lighting, photorealistic, grounded realism, strong 35mm film look, heavy film grain, sharp but imperfect focus, noticeable focus breathing, motion blur on fast actions, halation on highlights, soft highlight rolloff, slightly desaturated tones, ARRI ALEXA aesthetic, practical VFX feel, minimal CGI look, natural imperfections
```

For Transformations, the lighter header from `burger.txt` / `bus.txt` is enough:

```
Montage, multi-shot action Hollywood movie, don't use one camera angle or single cut, cinematic lighting, photorealistic, 35mm film quality, professional color grading, sharp focus, high detail texture, film grain, depth of field mastery, ARRI ALEXA aesthetic
```

### Realism negatives snippet
The realism trick from the guide: for any monster, creature, or superpower shot where the skin or surface looks too smooth or plasticky, append this. It forces Seedance into ultra-realism.

```
no 3D, no cartoon, no VFX
```

(Exception: the Animation format intentionally wants a stylized 3D look, so do NOT add the realism negatives there. The grounding for Animation comes from `photorealistic [environment]` plus `realistic particle physics`, not from forbidding 3D.)

---

## Skeleton 1: Transformations (3-act + numbered shots)

The highest-performing format. The engine is rewatchability: a calm normal world, an escalation into chaos, then a return to the exact calm opening (the unbothered payoff). Number each shot, describe the exact action in each, dictate the camera per shot, and give a clear escalation arc.

Exemplars: `burger.txt`, `bus.txt`

```
Montage, multi-shot action Hollywood movie, don't use one camera angle or single cut, cinematic lighting, photorealistic, 35mm film quality, professional color grading, sharp focus, high detail texture, film grain, depth of field mastery, ARRI ALEXA aesthetic
[SETUP SENTENCE: subject by clothing/role/action in a calm everyday setting], while [THREAT] [appears/approaches]. [Subject] calmly [trigger action], transforms into [TRANSFORMED FORM], [decisive action that ends the threat], then [returns to human and resumes the calm opening behavior]. Handheld shake throughout, [escalation arc from calm to explosive to calm / dark comedy pacing with horror undertones].
Shot 1: [Shot size] of the subject in the calm everyday beat. Camera [calm motion, e.g. sways gently, ambient and calm].
Shot 2: [Shot size] as the threat enters/escalates. Camera [shakes/tracks the approaching threat].
Shot 3: [Close-up] on the subject reacting (micro-expression as physics: chewing slows, eyebrows rise). [Small deliberate action setting up the turn.]
Shot 4: [Shot size] as the transformation happens — describe the physical change beat by beat (spine cracking, plates snapping, energy ribbons spiraling). Camera [jolts/circles with each impact of the change].
Shot 5: [Wide low-angle] as the transformed form executes the decisive action against the threat. Camera [shudders with the impact / recoil].
Shot 6: [Shot size] as the form reverts and the subject resumes the exact calm opening behavior as if nothing happened.
Total: 15s / 6 shots / 16:9
```

Fill-in fields: SETUP SENTENCE, THREAT, trigger action, TRANSFORMED FORM, decisive action, per-shot shot sizes and camera motion.

Levers that make this format land:
- Keep the third act identical to the first (eating the burger again, headphones back on). The deadpan return is the joke and the rewatch trigger.
- For comedy, add `add a visual gag in the background` and Seedance invents one without you describing it.
- Add the realism negatives (`no 3D, no cartoon, no VFX`) if the transformed creature reads plasticky.

## Skeleton 2: Orbs (first-person power, technical camera block)

A single continuous POV shot where the camera is the character's eyes. The formula is fixed: one shot, first-person, hyper-chaotic handheld, 15 seconds. What changes is the power, the environment, and the enemy. This is a one-er, so do NOT break it into per-second beats; describe one unbroken camera move that contains the beats (catch the orb, fight the small enemies, face the colossal enemy, the slow-mo finish).

Exemplars: `orb_electro.txt`, `orb_ice.txt`

```
[PHOTOREAL GROUNDING HEADER — full Orb block, see above]
[Optional: Location: a dense paragraph describing the ENVIRONMENT — terrain, weather, what the lens keeps interacting with.]
[Subject pronoun] [catches/seizes a power source] — [the power activates] [VFX: precise effect on the body, e.g. branching electric circuits pulsing with white-blue current]. The ground responds — [small enemies] emerge, while a [COLOSSAL ENEMY] rises behind them. [Subject] lunges forward — first strike, [grab/overload a small enemy]; second attack, [area attack chaining between multiple enemies]. The [colossal enemy] retaliates — [Subject] [dodges/redirects the attack], sprints straight at it, runs up its body, reaches the core and drives both hands inside — RAMPS TO SLOW MOTION as [the core fractures, energy tearing outward in layered shockwaves] — SNAPS BACK, [Subject] rockets skyward, both [power-glowing] hands at frame edges, looking down as the [colossal enemy] collapses.
SFX: [comma list of every diegetic sound, beat by beat — power activation, enemy sounds, colossal-enemy sounds, slow-motion stretch, impact, collapse, debris].
Total: 15s / 1 shot / 16:9
```

Fill-in fields: power source, VFX bracket, small enemies, COLOSSAL ENEMY, the dodge/redirect, the slow-mo fracture, the full SFX list.

Levers:
- Specify the VFX inline with brackets: `[VFX: ...]`. This tells Seedance exactly what the power looks like on the body without breaking the shot description.
- Feed exactly ONE location image as a reference and let the prompt invent the powers, enemies, and choreography.
- Capitalize the time cue: `RAMPS TO SLOW MOTION ... SNAPS BACK`. The suspended-time beat is the rewatchable money shot.

## Skeleton 3: POVs (locked perspective, negative-camera lock)

Lock the perspective and never break it. The structure is simple. The one instruction most people miss is telling Seedance what the camera is NOT doing. Without it Seedance defaults to cutting between angles and the first-person illusion breaks. This is a one-er; no per-second beats.

Exemplars: `pov_gladiator.txt` (full version), `pov_horses.txt` (minimalist single-frame version)

```
One continuous shot, POV [ROLE] perspective in [LOCATION], no cuts, no zoom, natural head movement, [an enemy/event approaches the camera], as it reaches close the POV character reacts instantly — [decisive first action], [immediate consequence], no pause, immediate chaos erupts all around, [the wider scene: simultaneous fighters/events around the camera], POV character [fights/acts] with raw force — [verbs: blocking, grabbing, throwing], fast reactions, heavy hits, kinetic movement, camera shaking from impacts, breath sounds, [environment atmosphere], cinematic, photorealistic, ultra detailed, motion blur on hits
Total: 15s / 1 shot / 16:9
```

The negative-camera-lock snippet (the single highest-value POV instruction, keep it verbatim near the top of the prompt):

```
no cuts, no zoom, natural head movement
```

Fill-in fields: ROLE, LOCATION, the approaching enemy/event, the decisive first action, the surrounding chaos.

Minimalist variant (see `pov_horses.txt`): a single short sentence, no `Total:` line, handing the model the direction. Sometimes the shortest prompts hit hardest.

Levers:
- Treat the camera as a body that experiences each impact. Prompt what the camera physically feels at each beat.
- Start from a Soul Cinema start frame if you need a consistent first-person world or character.

## Skeleton 4: Fights (choreography beat-by-beat)

Fight scenes need three things: a clear location, a clear power mismatch, and a defined escalation arc. Describe the exact choreography beat by beat; Seedance executes what you write. This is a one continuous shot, so chain the beats inside one camera move (crest, orbit, slow-mo dodge, wide pull-back, fall, continuation) rather than cutting.

Exemplars: `fight_train.txt` (cinematic camera-led), `fight_lollipop.txt` (size-mismatch comedy)

```
Single continuous shot 15s: [OPENING CAMERA MOVE — start on a non-face environment beat (cables, sparks, sky, the warehouse), then crest/reveal the FIGHTERS by role/wardrobe/action as they enter from opposite ends]. The camera [sweeps into a 360-degree orbit / settles] around both fighters as they clash, [environment reacting].
[The choreography, beat by beat: fighter A strikes (named technique), fighter B counters (named technique). Alternate dominance — no fighter dominates more than one consecutive beat]. The motion ramps into deep slow motion for [ONE hero beat — the suspended-time money shot, e.g. a near-miss dodge], then SNAPS BACK to full speed.
[The escalation resolves: both fighters pivot/lock/drive each other into the FINISH — over an edge, through a wall — the camera following them into a CONTINUATION (the fall, underwater, the next room)].
[Lighting and grade: harsh single-source light, warm-on-skin cool-on-environment, anamorphic 35mm, shallow depth of field, fast speed-ramping with hard impact slow-motion]
NO MUSIC / NO SFX     (or a dedicated SFX block — see below)
Total: 15s / 1 shot / 16:9
```

Fill-in fields: opening camera move, the two fighters (role/wardrobe/action, never age), the beat-by-beat choreography, the one slow-mo hero beat, the finish and continuation, the grade.

Levers:
- Comedy fights run on size mismatch: a small fighter dropping a giant is the whole joke. Make the mismatch obvious in the opening squared-off shot.
- Choreography is intent + named technique, not biomechanics: write "rapid three-punch combo to the gut", not muscle-by-muscle motion.
- Bake in exactly one slow-mo hero beat. Two competes for attention; one is the rewatch.

## Skeleton 5: Animation (timed segments, keyframe style ref)

Animation works best when you break the 15 seconds into timed segments and describe each one explicitly. Use a keyframe image as the style reference (referenced inline as `@image`), state the animation aesthetic in the opening line, and describe the physics (particle simulation, dust, energy VFX) as precisely as the character actions. Do NOT add the realism negatives here; this format wants a deliberate stylized 3D look.

Exemplars: `anim_desert_hero.txt` (full timed-segment version), `anim_3d_vs_2d.txt` (minimalist concept)

```
@image is the first keyframe and style reference. Cinematic stylized 3D animation — [photorealistic ENVIRONMENT, stylized characters]. Hero: [appearance/role/action, never age], [ability]. Monster: [colossal entity description, the VFX it radiates]. Setting: [environment, sky, weather]. High FPS, realistic particle physics.
0–3s: WIDE SHOT from @image. [Confrontation: hero engages, gets repelled, discovers something].
3–6s: [Discovery applied: hero uses the new tactic, gains the upper hand, runs at the face — half-second slo-mo — SMASH full speed].
6–9s: [Climax: the decisive strike, massive energy discharge, the monster convulses].
9–12s: [Reversal/danger: the monster destabilizes, releases an omnidirectional shockwave, hero takes cover. Silence.].
12–15s: [Resolution: hero emerges, a quiet beat between hero and monster, the monster departs. A final image — wind catches the hero's hair].
Cinematic stylized 3D animation matching @image, photorealistic [environment] particle simulation, volumetric [dust/effect], [energy] VFX, realistic [sand/material] physics, fast dynamic cuts. 2.35:1, 24fps.
Total: 15s / 1 shot / 16:9
```

Fill-in fields: ENVIRONMENT, the hero, the monster and its VFX, the four-act timed arc (confrontation, discovery, climax, resolution), the closing physics line.

Minimalist variant (see `anim_3d_vs_2d.txt`): a one-line concept with no image and no setup (`Fight of a 3D person with 2D`). You hand all direction to the model; it may invent a setting you did not want, so use this only when surprise is welcome.

---

## Safety rules baked into every skeleton

These apply across all five formats. The library files in this directory were already sanitized against them; keep them when you adapt.

- NO blood, NO visible wounds. Show combat through impact, force, and motion, not bleeding.
- NO franchise names, character names, league or brand names, and NO real celebrity or director names. Describe the archetype or the generic technique instead.
- Age-blind labeling: never use age markers (boy, girl, child, kid, young, teen and the like). Label every subject by role, clothing, and action. Pronouns are fine; age words are not.
- End the prompt with the no-music footer (`no music only raw SFX`, `NO MUSIC / NO SFX`, or the house footer `NO MUSIC. NO BACKGROUND SCORE. Native diegetic sound only.`) unless you are intentionally supplying one track of your own.
