# Higgsfield Masterclass — The Unified Operator Playbook

The complete, organized synthesis of Higgsfield's three flagship tutorials plus their two shipped Claude skills (`seedance-director`, `shotlist-builder`). This is the execute-on-demand reference: every verbatim prompt template, every exact setting, every consistency trick, organized so an operator can run ANY of the five viral formats, the 3-step ad workflow, or the full AI-film pipeline without leaving this file.

**Sources synthesized**
- `PsQovs2FwqQ` — "Seedance 2.0 Complete Breakdown: Every Format Going Viral" (the 5 viral formats + `seedance-director` skill)
- `3rDs6FhFoUQ` — "3-Step Workflow To Make Ultra-Realistic AI Ads" (the headphones commercial, 56 gens / 6,725 credits)
- `-scKERL7PK0` — "How to Make AI Films That Don't Look AI" (HELL GRIND, Day 4, ~$266K / 48,336 gens)
- `Seedance-2-Skill.md` — Higgsfield's shipped `seedance-director` Claude skill (plain English → bilingual JSON)
- `shotlist-builder.skill` — Higgsfield's shipped `shotlist-builder` Claude skill (script → connected HTML shotlist; SKILL.md + 7 reference docs + HTML template)

---

## PART 0 — THE THREE WORKFLOWS AT A GLANCE

| Workflow | Use when | Input mode | Engine chain | Output | Cost class |
|---|---|---|---|---|---|
| **A. Viral short formats** | One rewatchable scroll-stopper (transformation / orb / POV / fight / animation) | T2V, or 1-4 image refs | Idea → Claude (`seedance-director`) → Seedance 2.0 (one generation) | 15s single clip | ~150-330 cr/clip |
| **B. Ultra-realistic ad** | A 30-60s branded commercial (product, hero, locations) | Locked Elements + script + @names | Stills (GPT Image 2 / Soul Cinema / AI Cast / Cinematic Locations) → Claude (`shotlist-builder`) → Seedance 2.0 I2V → harvest | 5-scene cut | ~6,700 cr / finished ad |
| **C. AI film** | Narrative scenes / a feature | Locked character + location bibles + script PDF | Stills (Nano Banana Pro) → Claude (`shotlist-builder`, 4-phase) → Seedance 2.0 I2V → DaVinci | 80-min film, scene by scene | ~$266K / 4 days, ~1% keep rate |

**The single law all three share:** never hand-write Seedance prompts. Claude is the cinematographer; Higgsfield is the camera. The human dictates intent in plain English; Claude emits the dense, structured, render-ready prompt; the operator batches, critiques, and harvests. **Iteration is the skill** — the deliverable is the best few seconds out of dozens of takes, cut together.

---

## PART 1 — THE 5 VIRAL SEEDANCE 2.0 FORMATS

All five win for the same reason: short + rewatchable + one generation. The promoted loop is **IDEA → CLAUDE → HIGGSFIELD**. Every published prompt closes with `Total: 15s / N shots / 16:9`.

### THE GLOBAL RULE (verbatim)
> "Always specify your shot structure upfront. State the number of shots, the total duration, and the aspect ratio at the top of the prompt. Everything else follows from there."

### 1.1 The photoreal grounding header (reused across formats)
The opening technical block that keeps superpowers from reading as cartoon CGI:
```
Montage, multi-shot action Hollywood movie, don't use one camera angle or single cut, cinematic lighting, photorealistic, 35mm film quality, professional color grading, sharp focus, high detail texture, film grain, depth of field mastery, ARRI ALEXA aesthetic
```
For first-person/realism-critical shots, the heavier Orb header:
```
...strong 35mm film look, heavy film grain, sharp but imperfect focus, noticeable focus breathing, motion blur on fast actions, halation on highlights, soft highlight rolloff, slightly desaturated tones, ARRI ALEXA aesthetic, practical VFX feel, minimal CGI look, natural imperfections
```

### FORMAT 1 — TRANSFORMATIONS
**Engine = rewatchability via a 3-act arc:** Normal → Chaos → Back to normal (the "unbothered" payoff). 6 shots, numbered, each dictating its own camera motion.

**Prompt skeleton:**
```
[photoreal grounding header]
[One-paragraph scene summary: subject in a calm setting, threat appears, subject ERUPTS into the transformed form, neutralizes threat, SHRINKS back, resumes mundane action. Handheld shake throughout, dark comedy pacing.]
Shot 1: [Medium] subject in mundane calm action. Camera sways gently, ambient.
Shot 2: [Wide] threat bursts in. Camera shakes tracking the threat.
Shot 3: [Close-up] subject notices, mild annoyance not fear, sets down the object.
Shot 4: [Medium] body violently expands/twists into the transformed form, spine cracking, limbs stretching. Camera jolts with each bone-snap.
Shot 5: [Wide low-angle] transformed form neutralizes the threat in one grotesque beat. Camera shudders with impact.
Shot 6: [Medium] rapidly shrinks back to normal, resumes the mundane action as if nothing happened.
Total: 15s / 6 shots / 16:9
```
- Input mode: 3-4 image refs (subject, vehicle/location, secondary character/monster), generated in Soul Cinema.
- **Pro tip (verbatim):** "For monsters and anything that's supposed to feel real — if the skin looks too smooth or plasticky — add 'no 3D, no cartoon, no VFX' to the prompt. This forces Seedance into ultra-realism."
- **Pro tip (verbatim):** "For comedy scenes — write 'add a visual gag in the background' and Seedance will invent one without you describing it."

### FORMAT 2 — ORBS (first-person power)
**Page note (verbatim):** "Orbs are single continuous POV shots — the camera is the character's eyes. The formula is always the same: one shot, first-person perspective, hyper-chaotic handheld motion, 15 seconds. What changes is the power, the environment, and the enemy."

**The technical header (verbatim, drop in unchanged):**
```
Single continuous shot, first-person POV perspective, the camera IS her eyes, hyper-chaotic handheld motion, completely unstabilized, violent raw human movement, constant micro-jitters, aggressive head swings, abrupt jerks, frequent over-rotation and harsh correction, moments of near motion blur loss, no smoothness at all, no stabilization, wide-angle lens (strong distortion), subtle chromatic aberration near frame edges, 15 seconds, her hands always visible in frame, no music only raw SFX, cinematic lighting, photorealistic, grounded realism, strong 35mm film look, heavy film grain, sharp but imperfect focus, noticeable focus breathing, motion blur on fast actions, halation on highlights, soft highlight rolloff, slightly desaturated tones, ARRI ALEXA aesthetic, practical VFX feel, minimal CGI look, natural imperfections
```
**Action skeleton:** hand catches/crushes the power orb → power surges with `[VFX: ...]` → enemies emerge → first strike → second attack → titan/boss retaliates → dodge violently → run up the boss → drive hands into the core → `RAMPS TO SLOW MOTION` as it fractures → `SNAPS BACK` → rocket skyward, hands at frame edges, looking down as it collapses.
- Input mode: **1 image ref (location only)** — let the prompt invent power/enemies/choreography.
- **Pro tip (verbatim):** "Specify the VFX inline inside the action description using brackets — `[VFX: branching electric circuits pulsing with white-blue current]`. This tells Seedance exactly what the power looks like on the character's body without breaking the shot description."
- Always close with a dedicated `SFX:` block (comma list of every diegetic sound) then `Total: 15s / 1 shot / 16:9`.

### FORMAT 3 — POVs
**Page note (verbatim):** "POV is all about locking the perspective and never breaking it... tell Seedance what the camera is NOT doing."

**Prompt skeleton (verbatim pattern from the gladiator):**
```
One continuous shot, POV [role] perspective in [location], no cuts, no zoom, natural head movement, [enemy] sprints straight toward the camera..., as he reaches close the POV character reacts instantly — grabs him mid-charge and slams him..., no pause, immediate chaos erupts all around, [environment combat detail], POV character fights barehanded with raw force..., camera shaking from impacts, breath sounds, dust in the air, [lighting], epic scale, high intensity, cinematic, photorealistic, ultra detailed, motion blur on hits
Total: 15s / 1 shot / 16:9
```
- **THE highest-value POV tip (verbatim):** "Be explicit about what the camera is NOT doing. 'No cuts, no zoom, natural head movement' — that instruction alone is what keeps the perspective locked. Without it Seedance will default to cutting between angles and the whole illusion breaks."
- Per-beat camera-feel method (verbatim, gladiator): "I described the scene and asked it to give me what the camera physically feels like at each beat."
- Minimalist variant works too (the medieval knight): a single short paragraph, `single frame POV`, no `Total:` line. "Sometimes the shortest prompts hit hardest." **SAFETY:** the knight's "realistic with blood" violates our NO-blood footer — strip it.

### FORMAT 4 — FIGHTS
**Page note (verbatim):** "Fight scenes need three things: a clear location, a clear power mismatch, and a defined escalation arc. The best fight prompts describe the exact choreography beat by beat — Seedance executes what you write."

**Prompt skeleton:**
```
Single continuous shot 15s: [Open on a non-face environment beat — cables, sparks, sky.] [Fighters enter from opposite ends.] [Camera sweeps into a full 360-degree orbit around both as they clash.] [The orbit completes, camera settles tight as one draws back for a strike — the motion RAMPING into deep slow motion, every detail suspended (the suspended-time money shot: frozen spark, a single severed lock of hair).] [SNAPS BACK to full speed.] [Camera pulls back wide as both drive each other over an edge / through a wall, the camera descending with them, the fight continuing in a new medium (underwater, rubble).]
NO MUSIC / NO SFX
Total: 15s / 1 shot / 16:9
```
- Input mode: **2 image refs** (the two fighters).
- Comedy fight = size mismatch is the whole joke ("petite woman vs giant bald man"). Spoken minimal version that worked: "no location, just actors. I want her to kick his ass."
- Style closers that land: `anamorphic 35mm, shallow depth of field, Guy Ritchie speed-ramping with Snyder impact slow-motion`.

### FORMAT 5 — ANIMATION
**Page note (verbatim):** "Animation prompts work best when you break the 15 seconds into timed segments and describe each one explicitly. Use a keyframe image as the style reference, specify the animation aesthetic in the opening line, and describe the physics — particle simulation, dust, energy VFX — as precisely as you describe the character actions."

**Prompt skeleton (timed segments, NOT numbered shots):**
```
@image is the first keyframe and style reference. Cinematic stylized 3D animation — [environment look], stylized characters. Hero: [description]. Monster: [description]. Setting: [description]. High FPS, realistic particle physics.
0–3s: [WIDE SHOT from @image. Action beat 1, ends on a realization.]
3–6s: [Escalation. Half-second slo-mo at the apex, then SMASH full speed.]
6–9s: [Peak — the discharge / the hit.]
9–12s: [The turn — shockwave, hero takes cover, silence.]
12–15s: [Resolution beat. Wind / quiet final image.]
[Closing style restatement matching @image, particle simulation, energy VFX. 2.35:1, 24fps.]
Total: 15s / 1 shot / 16:9
```
- The extreme-minimalist experiment that went viral: the entire prompt was **`Fight of a 3D person with 2D`** (no image, no `Total:` line). "Sometimes the shortest prompt is the best experiment."

### 1.6 Format input-mode matrix
| Format | Input mode | # Refs | Generate stills in |
|---|---|---|---|
| Transformations | I2V multi-asset | 3-4 (subject, vehicle, monster) | Soul Cinema |
| Orbs | I2V location-only | 1 (environment) | Soul Cinema |
| POVs | Start-frame-to-video | 1 (start frame) | Soul Cinema |
| Fights | I2V two-actor | 2 (the fighters) | Soul Cinema |
| Animation #1 | Start-frame + style | 1 (`@image` keyframe) | Soul Cinema |
| Animation #2 | T2V | 0 | — |

### 1.7 Two opposite strategies (both ship)
- **Maximalist** — dense beat-by-beat paragraph, hard control. Use when the look is non-negotiable.
- **Minimalist** — ~6 words, harvest the model's own direction. Use to discover what the model invents. Trade-off: you hand direction to the model and it may set a scene you didn't want.

---

## PART 2 — THE 3-STEP ULTRA-REALISTIC AD WORKFLOW

The thesis (verbatim): **"the finished ad is just the best few seconds out of 100 tries cut together. That's the whole game. Iteration is the skill."** A ~60s commercial = **56 generations, 6,725 credits.** Per-scene example (Scene 1): 3 prompts → 9 generations → keeper phases pulled from 9 different clips.

### STAGE 0 — Setup
1. Create a Higgsfield project. Build folder structure FIRST (ASSETS + one folder per scene + a SCENES board). "If they're scattered you'll waste half your day digging."
2. Write the full ad as a one-page script PDF. Header: `~60 sec . 16:9 . diegetic sound, no music`. One emotional beat per scene.

### STAGE 1 — Build, motion-test, and LOCK every asset
The expensive surface is video; stills are cheap. Establish every look as a still, motion-test it, then lock it as a named Element.

**3. Product sheet (anti-hallucination).** One product photo is not enough — "the model needs to see them from every angle or it'll hallucinate halfway through a scene." Generate a multi-view sheet.
> `Make a product sheet with front and 3/4 perspective views of the headphones from @Image 1.`
> GPT Image 2 / Auto / High / 2K / batch 4 (= +28 cr).

**4. Hero character sheet (identity lock).** Soul Cinema, gray background (empirically higher win rate — "zero clutter"), batch wide (8 images = 1 credit), "scroll until the face stops me."
> Claude request: `create a prompt for a character sheet of a young man with an expressive face — two panels, close-up and full body - front and back, on a grey background.`
> The returned sheet prompt (verbatim, the structure to clone): split-frame layout, Left panel facial close-up on 85mm, Right panel full-body front + back on 35mm, footer "clean studio character sheet, plain solid grey background, consistent character across all views."

**5. Keep 2+ finalist faces; motion-test before locking.** "A face that looks great as a still might fall apart the moment it moves." Lay candidates side by side on Canvas, decide "with actual footage."

**6. Side characters cheap (triage by narrative weight).** The boss is a side character → AI Cast (one prompt → many styled persona contact sheets). Cast for the emotional read.
> `An office boss in his 50s with a pot belly, wearing a suit.`
> AI Cast, batch 10/10 = 1.25 cr (~0.125 cr/image).

**7. Locations (make-or-break realism).** Cinematic Locations, **ALWAYS at a 3/4 angle, never flat head-on** — the angle gives depth/parallax that Seedance can hold onto when the camera moves = much higher I2V win rate. Lock one look phrase across every location: `bright, clean, high budget commercial vibe`.
> Kitchen: `Modern apartment kitchen, 3/4 angle, bright clean daylight, high-end commercial look.`
> Office: `Warm color palette office, 3/4 view`
> Street: `Pedestrian street, 3/4 view`
> Complex location: give Claude a 3-word brief (`Running track, 3/4 view, sunny day`) and let it expand into a sectioned prompt (FOREGROUND/ROOF, TRACK, FIELD, BACKDROP, LIGHT & SKY, COLOR GRADE, CAMERA & LENS + a hard footer). Keep ≥2 winners per location.

**8. First A/B test (controlled).** Run a fixed I2V test ("hero walks in, headphones on, dances a little") and swap exactly ONE variable (hero OR location) between renders. **Judge on the MOVING clip, not the still** (face visibility + brightness in motion). Dark locations whose "faces just vanish" lose even if the still looked fine.

**9. Edit the set to fit the planned action.** With GPT Image 2 inpainting, mold the location to the blocking BEFORE final animation (~7 cr/edit):
> `Clear everything off the kitchen island so the top is empty. On the left counter add a gas stove. On the right wall remove the TV and put a door there instead. Keep everything else the same.`

**10. Erase duplicate faces (THE biggest consistency fix).** A multi-face sheet renders fine as a still but the video model "doesn't know which face to grab, so it drifts." Leave exactly ONE face. Run per character (hero AND boss):
> `Erase the face from the full-body shot on the right panel.`

**11. Wardrobe via Claude combinatorics.** Ask Claude for "10 casual outfit ideas, each as a prompt" — **every prompt MUST lead with an identity-preservation line**:
> `Image 1: reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s. Look: [outfit]. No visible brand logos anywhere. Lighting: soft diffused studio light from above-right, subtle shadow on the ground.`
> Then mix-and-match: `Take the shirt from the second look, make it pink, and keep the jeans from the first. Combine them into one prompt.`

**12. Quality-recovery layer trick (the "credit lifesaver").** Every GPT Image edit softens detail = "flat plastic AI slop." Recovery: open the crisp Soul Cinema original AND the GPT-edited version in a photo editor; Soul on TOP, edit UNDERNEATH; mask out only the old outfit so the new one shows through. Face/skin/background come from the crisp Soul layer; only the outfit comes from the edit.

**13. Props get still reference sheets only — no motion.** "They're objects. They don't perform. The prop sheet's enough."
> Moka pot: `The moka pot - eight-sided, high-gloss black base, matte cream top chamber, black handle and knob, brass safety valve on the lower half. Studio product shot, soft directional light, neutral background, sharp focus.`

### STAGE 2 — Script → connected shotlist (the Claude skill)
**14. Never hand-write Seedance prompts.** Open a fresh Claude chat (Opus, effort High), invoke `/seedance-director-shotlist`, give it exactly THREE inputs:
   - (a) the script PDF
   - (b) every locked asset image, uploaded directly from the canvas (NOT described in words — "the more you can actually see, the better it writes")
   - (c) a name for each asset

**15. The skill emits ONE connected shotlist** (a downloadable HTML artifact), connected two ways:
   - **(i) a Global Style Prefix** glued to the top of every prompt (change once → changes everywhere)
   - **(ii) named, numbered prompts (1A, 1B, 2A...)** so you address Claude "like an editor": "edit prompt 1a, do this" changes only that shot.
   Each prompt is a 15s shot broken into explicit CUT 1/2/3 beats with lens choices. **SFX notes sit UNDER each prompt as a sound-design reference, deliberately excluded from the copied prompt.**

#### THE GLOBAL STYLE PREFIX (verbatim — glued to every ad prompt)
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

#### Element-naming config (Claude @names MUST equal Higgsfield Element names)
> `@hero @boss @headphones @sneakers @bag @skydancer @kitchen @stadium @street @office`

### STAGE 3 — Generate, diagnose, fix, harvest
**16. Save assets as Higgsfield Elements with @names matching the Claude references** so a pasted prompt auto-attaches all required images (one paste, not ten clicks).

**17. Paste each named prompt into Seedance 2.0 and render.** 16:9 / 1080p / 15s / batch 4 / High / audio On = ~135-330 cr/run (batch discount seen 720→540).

**18. Diagnose in three explicit axes — light, camera, content — before re-rolling.** Fix globally where possible (rewrite the style prefix once for all scenes), surgically where needed (edit one named prompt).
> Global lighting fix (verbatim): `change the style prefix for the whole shotlist - kill the contre-jour and shadow-side framing, go soft even daylight lit from the camera side, bright and clean. apply to every prompt.`

**19. Scene-scoped lighting override** (global prefix + per-scene override):
> `for scene 2 only - override the prefix lighting. bright genuinely sunny midday, strong direct sun high and frontal behind the camera, deep blue sky, crisp hard-edged shadows on the track, saturated color.`

**20. Lock drifting props/wardrobe mid-build.** Generate a clean still per drift, save as an Element, tell Claude to "lock @moka_cream and @mug_cream as exact references." For state changes (dry → sweat-soaked), build a **SECOND sheet** (`@s_hero_wet`) — never "sweat him up" with words (it makes "the face drip off of him"). "Images are cheap, videos aren't."

**21. Choreograph every move by name.** "He dances" means nothing to Seedance:
> `two head nods, shoulders rolling one at a time, a knee-dip, a finger-snap, a quarter-spin at the door, end on a tap of the ear cup.`

**22. The layout-map / schematic trick (THE number-one hack to steal).** When text can't pin geography, generate a top-down SCHEMATIC in GPT Image 2, tag it, and have Claude rewrite the scene around it. Converts a stochastic lottery into a deterministic constraint:
> `make a schematic - mark the fire hydrant, and lock the skydancer to its right, it should be two times a person's height, located on the same line.`
> Then: `rewrite the street prompt on this schematic. lighting is bright midday... hero moves left to right, dancing, road on his left and the brick building on his right, camera following, pedestrians and traffic throughout.`
> A 7-credit map steers 540-credit batches = cost-optimal.

**23. Anchor the subject to a fixed landmark** ("under the tree on the left") + absolute per-cut continuity locks ("lock the backpack on both shoulders in EVERY single cut").

**24. Drop the real music track in as an input** and instruct "dance in time with its beat" (tag `@audio_1`, audio On) so moves land on the beat. (The deliberate exception to "no music.")

**25. Engineer match-cuts across scene boundaries** — open each scene's first cut on the exact pose the previous scene's last cut ended on:
> `match the closing tap of 1C exactly: same hand, same motion.`

**26. Generate coverage, harvest keeper phases, cut on action.** Roll each prompt several times; pull the single best sub-clip from each take (spoon from one, flame from another, pour from a third) and join by matching motion across the cut.

**27. Assemble on the Project timeline**, then lay ONE unified music bed over the full cut in post (the footer forbids per-clip music).

### 2.1 The consistency tricks, condensed
| Trick | Why |
|---|---|
| Product sheet (front + 3/4) | Prevents mid-scene product hallucination |
| Gray background for character sheets | Higher usable win rate |
| Batch wide (8 = 1 cr in Soul Cinema) | Volume then curate, cheap |
| Motion-test 2+ finalists | A still that moves can fall apart |
| 3/4 location angle, never flat | Depth/parallax = higher camera-move win rate |
| One look phrase across all locations | Visual continuity |
| A/B one variable at a time, judge moving | Attribution |
| Face-erase to ONE face | The single biggest still-to-video fix |
| Identity-preservation line atop wardrobe prompts | Same person across N outfits |
| Quality-recovery layer/mask | Defeats GPT-edit "flat plastic" softening |
| Two-state reference rule (dry/wet sheets) | Never transform state with words |
| @-handle + identically-named Elements | Auto-attach refs on paste |
| Cut-broken 15s prompts (CUT 1 28mm → 2 50mm → 3 85mm) | Reads as cinema, not a moving portrait |
| SFX under the prompt, not inside it | Sound-design map without polluting the render |
| Schematic / layout map | Locks position + scale take after take |
| Choreograph move-by-move | Generic "dance" = mushy flailing |
| Match-cut across scene boundaries | Invisible scene joins |
| Generate-N-then-harvest, cut on action | The deliverable is curated best-seconds |

---

## PART 3 — THE AI FILM WORKFLOW (the `shotlist-builder` 4-phase loop)

The most honest demonstration in the catalog: HELL GRIND, an 80-minute fully-AI feature for Cannes. **Claude = cinematographer (Opus), Higgsfield = camera (Nano Banana Pro stills, Seedance 2.0 video).** The human never hand-writes a prompt; he dictates, batches, critiques, harvests. Final video prompts are written in **Chinese** (1-2 chars per concept vs 5-10 in English fits far more detail under the ~3,000-char Seedance cap).

### The brutal honesty (the persuasion + the warning)
- 4 days: **4,441,352 credits (~$266K), 48,336 gens.**
- Shooting window: **~800 assets → 8 made the cut (~1% keep rate).** Video yield ~1 of 64, images ~1 of 100.
- One 10-second shot (21C) cost **72 generations.**
- ~100,000 credits scrapped when the script changed mid-scene → **lock script before long-scene generation.**
- VFX artist Patrick Kalyn (Avatar/Dune): traditional equivalent = **$15-20M.** He "completely forgot I was watching something generated with AI."

### 3.1 The 4-phase stateful loop (DO NOT collapse phases)
**SETUP** — Install the skill (Claude → Customize → Create new skill → Upload .zip; trigger "Slash command + auto"). Open a new chat, invoke ONCE: `/shotlist-builder I want a shotlist for scenes 21 and 23 (skip 22).` + upload the script PDF. After the first invoke, just talk plainly — it keeps full-thread context. **Do NOT re-invoke.**

**PHASE 1 — Read the script.** Claude identifies scene numbers, INT/EXT headers, characters + first appearances, locations, significant props, dialogue/action beats, per-scene mood. A second uploaded file that looks like a style reference is treated as a **style override.** Paste the team STYLE PREFIX so it's translated verbatim into the Chinese style block applied to every prompt.

**PHASE 2 — Asset request (the skill STOPS and waits).** Emits a scannable manifest (Characters / Locations / Props) each with a one-line description and an explicit file-naming convention (`roko_present.png`, `apartment_night.png`, `polaroid_rokolulu.png`). Generate each in Nano Banana / Soul, then STOP.

**PHASE 3 — Scope + spatial blocking.** Upload finished assets. Confirm scope, map filenames to assets (never auto-assign an ambiguous filename — ask), confirm the style override. For any scene with 2+ characters OR a key prop on a surface → produce a top-down SVG schema, show it, ask "Positions correct? Edits?" and iterate until approved. Don't write prompts until scope AND blocking are locked.

**PHASE 4 — Generate the HTML shotlist.** A single self-contained HTML artifact: a header (Format 21:9 / 24fps / 8K IMAX / 15s default / Engine Seedance 2.0), a scene table (`# | PLAN | LENS | CAMERA | ACTION | SCRIPT BEAT`), and per-prompt cards with `HANDLES`, `PLAN/SHOTS/LENS/MOVEMENT/DURATION/ACTION`, a `FAILURE MODES` block, and the actual Chinese Seedance prompt. **English = director's spec on the left, Chinese = render prompt on the right.**

### 3.2 The build-the-assets sequence (stills first — the cheap iteration surface)
- **Location plate first** — the most important still; later video shots inherit its lighting and style. Two routes:
  - **Locked look:** drop the city reference plate into Claude (the TEXT model), NOT the image generator (Nano Pro has weak spatial awareness and composites a location literally → "a room outdoors"). Have Claude *read* the plate and *describe the city in words*, then author a long sectioned still prompt (CAMERA / LAYOUT / LIGHTING / CITY OUT THE WINDOWS / STYLE). Request a **single view**, not the default 4-view sheet.
  - **Unlocked look:** Soul Cinema, loose prompt, batch many, pick favorites.
- Paste into Nano Banana Pro, 4K, 21:9, batch 4. Critique → fix in Claude → re-paste. (~44 iterations to lock the apartment.) Fight the plastic Nano texture with material/lighting keywords (dust, scuffs, fingerprints, faded edges, pore-level realism, single motivated light, film grain).
- **Build a location bible (multi-angle):** generate a second camera angle of the set, combine both views into ONE composite plate so every downstream generation gets both views in one attachment.
- **Props/lore:** generate each Polaroid individually and composite the photo wall in Photoshop — a single all-in-one 12-Polaroid prompt destroys face consistency. Keep `<character>_<age>.png` variants for nostalgia shots.

### 3.3 Set dressing & narrative props
Lived-in dressing IS the "lore": scuffs, dust, fingerprints, revealed ceiling pipes, a skateboard "because they're skaters." Per-object color when a plate reads boring (red wall + blue couch) then a global temperature grade. **Kodak 5219/500T film grain pushed one stop (NOT digital noise)**, crushed blacks, bounded haze ("thin air-quality haze, no god rays, no visible beams, no fog density").

### 3.4 Generating with Seedance (the video loop, per shot)
1. **Upload references first, then paste the prompt** so `@image` handles auto-bind. Reference order = description order (Roko described first → `@image1`). Add/remove a reference → **re-paste** to re-bind.
2. Render at 21:9 / 1080p (2016×864) / 15s / batch 4-8, audio On. ~135-165 cr/clip; ~540 cr/4-batch.
3. **Skim, don't watch.** Judge a batch by composition first; only watch the whole clip if composition is right.
4. **If >half a batch shares one defect, STOP** — the prompt is wrong; fix it in Claude, don't keep batching.
5. **Address shots by stable ID** ("for prompt 21C, ..."). Claude edits in place. When a prompt gets long and self-contradictory, **scrap and rebuild from scratch** rather than patching.

### 3.5 Slop-vs-cinema judgment (what makes AI footage pass as film)
1. **Motivated practical-only lighting + camera on the shadow side + contre-jour backlight + atmospheric haze.** "Natural light only, key from sky and windows only" is the host's definition of cinema vs slop.
2. **Pore-level realism + Hollywood micro-acting tokens** (vellus hair, asymmetric moles, capillary flush; micro-pauses, wet living eyes with catch-lights, visible breath/chest rise).
3. **Name real DPs** (Lubezki × Deakins, +Fincher for color) instead of "cinematic."
4. **Lock motion params:** 24fps + 180° shutter (NOT 60fps), physical cine lens, no fisheye/barrel distortion, straight architectural lines.
5. **Direct EMOTION, not actions.** Blunt label ("Roko is very upset") + involuntary micro-beats ("lower lip trembles," "first sob at second 11"). Emotion changes pacing AND performance, not just look.

### 3.6 Keyframe > prompt
"Seedance grabs an image's imperfections and amplifies them in the video." Perfect the still before spending video credits. **Fix the start image, not the video** — if an object must be grabbed/used, ensure it exists in the keyframe (image-edit pass to add it). Minimal edit prompts beat verbose ones (long edit prompts broke every face). Branch off the last-good render; regenerate-from-scratch for big layout changes (image-conditioned edits cling to old composition).

### 3.7 Frame-by-frame continuity editing & post (DaVinci Resolve Studio 20)
- 24fps timeline. Drop promising clips on immediately; cut on motion (head drop, camera move) to hide AI artifacts. **L-cut** to carry diegetic sound across a cut. Build with **gap placeholders** for unmade scenes (assemble out of order).
- **Generate long (15s), trim short (4-5s usable)** — the cut point is a cheaper edit decision than another batch.
- Frame-by-frame doubled-frame removal repairs non-24fps clips (salvage hack; loses audio + ~4s, B-roll only). CLI equivalent: `ffmpeg -i in.mp4 -vf "mpdecimate,fps=24" -c:v libx264 -crf 18 out.mp4`.
- **Keep source voices; mute Seedance's self-generated music; lay ONE unified bed in post.** Resolve AI tools (Voice Isolation, Dialogue Leveler, Music Editor) clean the mix.

### 3.8 The 15-person collaboration model
Higgsfield Collab is a 15-person multiplayer workspace, one project per scene group. Share the project/folder, NOT individual files — it preserves **assets + inputs + prompts + which tool made each image** (provenance). Granular roles (Viewer / Collaborator, Approval-required vs Anyone-can-join). In-app comments, chat, video call. The locked STYLE PREFIX + CHARACTER PREFIX is what lets any of 15 people produce consistent output.

### 3.9 Credit economics (the budget reality)
| Metric | Value |
|---|---|
| Total project budget | 10,000,000 credits (≈ $600K) — host worries it "might not be enough" |
| 4-day spend | 4,441,352 credits (~$266K) |
| Keep rate | ~1% (800 → 8) |
| Hardest shot | 72 gens for 10s (21C) |
| Per-batch / per-clip | 540 cr / batch of 4 (≈135/clip); one header showed 165 |
| Failed/restricted gens | **FREE — credits refunded** |
| Cadence | Week 1 generate all 80 min; Week 2 refine |

---

## PART 4 — PROMPT CRAFT (the `shotlist-builder` reference principles)

These seven principles are the encoded craft from the skill's reference docs. They are higher-fidelity than generic Seedance prompting.

### 4.1 Prompt density — grouping shot rows into 15s prompts
**There is no fixed ratio** (Scene 21 = 7 rows/5 prompts; Scene 23 = 3 rows/1 prompt; Scene 28 = 42 rows/9 prompts). Group rows into ONE prompt when ALL true: same character set, same location subset, continuous emotional/temporal unit, ≤15s screen time, ≤~2,500 Chinese chars. Split when ANY fire: hard cut between locations, major entrance/exit changes the handle list, aspect/lens change needing its own setup, a performance arc that needs its own 15s envelope, an insert/cutaway. **"Don't fragment grief"** (collapse a continuous emotional moment) but **"five distinct camera setups earn five prompts."** When in doubt: more prompts, shorter envelopes.

### 4.2 Micro-beats — emotion as physics, never a label
Never leave a generic emotion in a prompt. Every direction decomposes into muscle/breath/eyes/skin. "Surprised" has 4+ realizations (light positive / shock / disbelief / surprise-with-joy) — each completely different. Catalog (verbatim tokens):
- **Anger/rage:** masseter pulses visibly through skin · carotid pulse visible · temple vein raised · nostrils flare on stressed words · pupils constrict · NO blink at the climax · sweat beads at brow/nostrils.
- **Anxiety:** one visible throat swallow · short shallow inhale before the line · tongue wets dry lower lip · lower lip tucks slightly · cheek capillary flush · pupil dilation on keywords · *unless stated, no crying.*
- **Sadness (no tears):** outer eye corners droop · eyes wet WITH catchlight but NOT running/welling/glistening · corrugator (brow center) knits · lips tremble slightly · head dips.
- **Control/calm:** even steady breath · relaxed fingers · slow even blink · chin lift · Duchenne smile BUILDS gradually (not from a finished state).
- **Heaviness:** shoulders sink · head dips · deep slow breath · lower/muffled voice · head tilts 5-15° on the answer.
- **Shock/freeze:** body freezes 0.3-0.5s · pupils dilate · lips part silently · delayed sharp nasal inhale after the freeze · eyes lock on the trigger, no blink.
- **Suppressed (hardest):** every facial muscle resists the rising emotion · masseter slowly contracts · delayed forceful swallow · tears pool and glaze but DON'T fall · slow deep controlled inhale (chest rises) · jaw quivers once, instantly tightened.
- **The anti-AI test:** "Could this come from an AI template? Or does it read like notes from a director who watched the actor rehearse?" If templated, rewrite.
- **Forbidden:** "just stands there talking" (always a micro-movement), cartoony mugging, tears-by-default, perfect synchronization across characters (always stagger 0.3-0.5s).
- **Dialogue:** every line gets a pre-line beat (swallow/inhale/lip-lick), mid-line emphasis cues, a post-line ~0.5s held breath.
- **Listeners in bokeh are NOT static** — give head/gaze direction, micro-movements, staggered reaction timing.

### 4.3 Camera-emotion sync — the camera is the emotional double
Most-violated rule in AI video. Choose camera by the focal character's state, not by what looks "cinematic":
| Emotion | Camera | Chinese |
|---|---|---|
| Anger/tension | Jittery unstable handheld breathing, irregular rhythm | `摄影机不安、紧张——画面有较明显的呼吸式漂移、上下微抖、左右轻摆...禁稳定器。` |
| Calm/control | Smooth handheld breathing, regular micro-amplitude | `摄影机平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动...禁稳定器。` |
| Sadness | Slow low handheld, slight downward drift | `摄影机缓慢、低位手持——呼吸节奏放慢，画面有极轻微的下沉感。` |
| Shock/revelation | Static then very slow push-in/out (≤15cm total) | `镜头开始严格静止——0.5秒后开始极缓慢推进/拉远...移动距离不超过15厘米。` |
| Final beat/verdict | 0.3-0.5s top-shot freeze, time stops | `严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。时间静止。` |

Within one take, emotion can change — tie each camera phase to a numbered acting beat (① ② ③). **Lens map:** ECU emotional = 85/100mm F1.4 · mid dialogue = 50mm F2.0-2.8 · wide/establish = 35mm F4-5.6 · prop insert = 50/85mm focus-locked F1.4 · macro (pores) = 45mm F2.8. Never write `zoom` — always physical movement (dolly/track/crane/push-in). Always `禁稳定器` and forbid optical distortion on any wide/fast lens.

### 4.4 Spatial blocking — top-down schema before any multi-character prompt
AI video hallucinates spatial relationships unless declared in absolute terms. Draw a bird's-eye SVG (room outline, character circles with eyeline arrows, prop icons, distances in meters, surface labels FL/FR/BL/BR, a main axis, camera positions per shot), get approval, then mirror it into a `⚠️空间布局` prompt block with precise distances, cardinal directions, who occludes whom, who faces where, and any heights/eyelines the model will get wrong. Position change → redraw the schema first, never edit the block from memory.

### 4.5 The style-block principles
Every prompt carries a fixed style block (PART 5.2 for the verbatim Chinese). The non-negotiables: **practicals-only lighting** (forbid every film fill source by name), camera on the shadow side, contre-jour, bounded haze (no god rays), **60:30:10 color** (mood-matched proportions), pore-level skin, physical cine lens + 180° shutter, **24fps (override the skill's 60fps default)**, no identity drift, environmental SFX only / no music / no subtitles. A new rule that contradicts an old one is written as an explicit replacement (`⚠️替换规则：原规则X替换为新规则Y`), never silently deleted.

### 4.6 Prompt structural order (every Chinese Seedance prompt)
1. Handle declarations (`@image1` head-to-toe, with state noted: 湿发/溅血/面部薄水雾)
2. Universal warnings (`⚠️空间布局`, `⚠️对白规则`, `⚠️本视频严格只有N个镜头`)
3. Per-shot `【镜头N】` blocks (机位 / 摄影机运动 / 背景 / 动作 / 微表演细节) OR a single one-er block
4. Style block
5. Background activity (forbid empty backgrounds in populated locations; for quiet scenes, call out the *kind of silence*)
6. Closing footer `15秒。21:9。`

### 4.7 Bilingual EN/ZH prompting (from `seedance-director`)
Two prompt families coexist:
- **The hand-authored library** (PsQovs2FwqQ): numbered `Shot N:` or timed `0–3s` segments closing with `Total:`.
- **The `seedance-director` skill output:** a JSON array of exactly TWO objects (`{"lang":"en",...}` then `{"lang":"zh",...}`), no markdown. Sections inline in a continuous string: **Style & Mood · Narrative Summary · Dynamic Description (shot-by-shot, present tense) · Static Description · Audio (dialogue only).** ZH = native rewrite (four-character phrases, film jargon), NOT translation, ≤1,800 chars. Chinese fits far more shot detail under Seedance's ~3,000-char cap (1-2 chars/concept vs 5-10 in English).

#### The `seedance-director` engine rules (steal verbatim)
- **Age-blind labeling (CRITICAL safety):** never use boy/girl/child/young/teen (or ZH 男孩/女孩/孩子/少年/少女/小孩/年轻). Label by role/clothing/action. Reduces policy-block risk.
- **Action beats = intent + named technique, not biomechanics** ("spinning back kick connects" not "left forearm rotates 45°"). Describe force + direction, not the destruction sequence.
- **Spatial continuity breaks on cuts** — re-anchor positions/facing after any cut. **≤3 characters tracked.** **Exit-frame = implicit cut** (never choreograph exit + re-entry in one continuous shot). **Off-screen = nonexistent** (show state changes on camera first).
- **Avoid reflection shots** (blades/puddles/mirrors) — Seedance breaks geography on reflections.
- **Micro-expressions as physics** ("jaw clenches, nostrils flare" not "looks angry").
- **Double-contrast cut rule:** every cut changes BOTH shot size AND camera mode (Handheld | Static | Stabilized tracking | Crane | Aerial — never repeat across a cut).
- **Inserts:** sub-second (0.3-0.5s), beat-free, causally motivated, NAMED subject (whose hand/detail).
- **In medias res by default** — scene already in progress unless "starts with…/ends with…".
- **Antislop banned list** (EN: breathtaking, stunning, mesmerizing, seamlessly, cutting-edge, elevate, unleash, harness, a testament to... | ZH: 令人叹为观止, 视觉盛宴, 光影交响, 完美呈现, 巧妙融合...). Mirrors the no-AI-slop rule.

#### Scene archetype router (decides camera behavior + what changes over time)
- **Action:** Pursuit (distance closing/opening) · Duel (dominance alternates, neither side >1 consecutive beat) · Impact (slow build → fast hit → slow aftermath).
- **General:** Journey (position in space changes) · Atmosphere (nothing changes, mood IS the content) · Reveal (hidden → visible, camera controls when you see it).
- **Dialogue:** Confrontation (dominance trades, camera crosses axis on power shift) · Interrogation (asymmetric, low-angle on questioner, push-in on silence) · Negotiation (balanced, symmetrical framing). ~25-30 spoken words fit 15s; keep the power-shift line + 1 before + 1 after, convert the rest to behavior.

---

## PART 5 — MODELS / TOOLS MATRIX, IP RULES, COST ECONOMICS

### 5.1 Exact-settings matrix
| Tool | Role | Exact settings |
|---|---|---|
| **Seedance 2.0** | All video (T2V, I2V, start-frame). One generation = full multi-shot clip. | Viral: 16:9 / 15s. Ad: 16:9 / 1080p / 15s / batch 4 / audio On. Film: 21:9 / 1080p / 2016×864 / 15s / batch 4-8. Hard cap 15s (skill default 10s). ~3,000-char prompt cap. |
| **GPT Image 2** | Product sheets, face-erase, outfits, prop sheets, schematics, set edits | Auto / High / 2K; 1 edit = +7 cr, batch 4 = +28 cr. "Best for product editing." |
| **Soul Cinema** | Photoreal hero/character sheets, cinematic stills | Gray background; batch wide (8 = 1 cr). "Best for photorealistic looks." |
| **AI Cast** | Side-character cast contact sheets | 2K; batch 10/10 = 1.25 cr (~0.125/image) |
| **Cinematic Locations** | All locations | 2K; batch ~12; 1.25 cr; ALWAYS 3/4 angle |
| **Nano Banana Pro** | Film environment/prop stills, edits | 4K / 6336×2688 (21:9); batch 4 = ~16 cr. Plasticky default — fight with realism keywords |
| **Claude (Opus, High effort)** | Cinematographer / prompt orchestrator. NEVER downgraded. | Runs the `seedance-director` / `shotlist-builder` skill; emits the connected shotlist |
| **Higgsfield Elements** | Named reusable refs | @names must match Claude refs to auto-attach |
| **Higgsfield Collab** | 15-person multiplayer | One project per scene group; provenance preserved |
| **DaVinci Resolve Studio 20** | NLE / assembly / audio | 24fps; AI Voice Isolation / Dialogue Leveler / Music Editor |
| **Virality Predictor (`brain_activity`)** | Score a finished clip (OUR edge — the video never validates virality) | Video-in/text-out: hook, attention, retention, distraction, creative score |

### 5.2 The verbatim Chinese style block (film/ad, drop in unchanged)
```
风格：8K IMAX。超写实——禁3D渲染，禁游戏引擎，禁游戏CG过场质感。摄影：Emmanuel Lubezki × Roger Deakins。灯光：⚠️严格仅使用场景内实际存在的光源（practicals）。禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。摄影机始终在人物的阴影侧（shadow side）拍摄。全程大气薄雾haze——禁止可见光束（god rays）。色彩：60:30:10——主色/辅色/点缀色。镜头：物理电影镜头。180°快门运动模糊。皮肤：毛孔级写实——汗毛、不对称痣、毛细血管潮红、毛孔阴影匹配现场光源。表演：好莱坞级——反应前微停顿、精准视线、湿润活眼带眼神光、可见呼吸和胸腔起伏。物理：重力惯性真实——质量有真实重量、正确接触阴影。禁漂浮道具。构图：三分法+黄金比例。每人从第一帧开始运动。连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。技术：24fps流畅运动。8K细节。禁抖动（除手持呼吸感）。音频：仅环境SFX。禁音乐。禁字幕。
```
(NOTE: the shipped skill block says 60fps — the film team explicitly overrode to **24fps**. Use 24fps. The on-screen Chinese FPS footer: `**24fps**——必须严格 24 帧每秒电影帧率。禁止 30fps，60fps 或任何视频帧率。`)

Standard forbid block:
```
禁3D渲染。禁游戏引擎、禁游戏CG过场质感。禁正面光、禁侧面补光、禁反光板、禁柔光箱。禁LED灯带、禁霓虹。禁屏幕蓝光溢出。禁可见光束（god rays）。禁光学畸变、禁桶形畸变、禁鱼眼。禁漂浮道具。禁身份漂移。禁抖动（除手持呼吸感外）。禁音乐。禁字幕。
```

### 5.3 IP / policy / safety rules
- **Age-blind labeling globally** — never boy/girl/child/young/teen; label by role/clothing/action.
- **Strip blood clauses** (the knight's "realistic with blood") and **franchise/celebrity terms** before any reproduction. Describe the archetype ("red-bearded southpaw," not a name).
- **The NSFW-sanitizer transform** (Claude's verbatim fix, the highest-leverage policy artifact): (1) reframe romantic/intimate → platonic ("as friends" / 作为朋友); (2) "wet/clinging/soaked" → "darkened to show it was caught in the rain"; (3) **never describe a reference photo's contents** — "use @imageN directly as the visual content of the [prop] rather than re-describing what's inside it. The image reference does the work." This dodges the classifier AND improves fidelity.
- **Failed/restricted gens are FREE** — credits refunded. Re-fire without cost anxiety (but `generate list` first to avoid double-spend on flaky "Cannot reach" errors).
- Soul-2 text2image is more permissive than I2V — a still can pass and its I2V fail. Use `--image` reference mode when the still itself fingerprints; never feed real broadcast/celebrity footage as `--video`.

### 5.4 Credit / cost economics (the operator's budgeting truth)
| Item | Cost |
|---|---|
| GPT Image 2 single edit / batch 4 | +7 cr / +28 cr |
| Soul Cinema | 8 images = 1 cr |
| AI Cast | ~0.125 cr/image |
| Cinematic Locations | 1.25 cr/batch |
| Nano Banana Pro still | ~16 cr/batch |
| Seedance 2.0 clip (1080p/15s) | ~135-330 cr; batch 4 ≈ 540 (discount 720→540) |
| Stills vs clips heuristic | stills ~15 cr, clips ~150 cr — **approve stills before spending clip credits** |
| Finished 5-scene ad | ~6,725 cr / 56 gens |
| Keep rate (film) | ~1% — budget for ~99% waste |
- **The named credit-bleed trap:** opening Seedance and typing from scratch → overload → tweak → re-run → "20 generations later you spend a fortune and your initial idea is a mess." The whole shotlist system exists to prevent this. A 7-credit schematic steers a 540-credit batch — maps before brute force.

### 5.5 Failure-mode quick reference (counter-rules)
| Symptom | Counter |
|---|---|
| POV breaks to third-person | `no cuts, no zoom, natural head movement` (the negative-camera lock) |
| Plasticky creature/skin | `no 3D, no cartoon, no VFX` + pore-level realism keywords |
| "Moving portrait" static look | "don't use one camera angle or single cut" + numbered shots |
| Recurring character won't hold | Soul-Cinema turnaround refs (I2V); pure T2V won't carry identity |
| Face drifts in video | Erase duplicate faces → exactly ONE face on the sheet |
| GPT-edit "flat plastic" softening | Quality-recovery layer/mask composite |
| State change makes "face drip off" | Build a second reference sheet (dry/wet), never word-transform |
| Geography wrong / wrong-side entry | Top-down schematic + anchor camera to FIXED architecture (not movable props) |
| Per-second beats force unwanted cuts in a oner | Write "one continuous motion," omit per-second beats |
| Sub-24fps stutter | Restate 24fps explicitly; `ffmpeg mpdecimate,fps=24` to repair |
| Long prompt self-contradicts | Scrap and rebuild from scratch (suspect length before content) |
| Held props / small photos / on-screen text break | Weakest spot — check the hero prop FIRST in every batch |
| Self-generated clashing soundtracks | Hard-code "no music"; lay ONE bed in post |
| Aspect/duration mismatch (credit waste) | Decide platform FIRST; set aspect + duration explicitly every time |
| Double-spend on flaky errors | `generate list` before re-firing |

### 5.6 The OUR-stack execution map (MCP / CLI)
- Stills: `mcp__claude_ai_Higgsfield__generate_image` (GPT Image 2 / Soul Cinema / Nano Banana Pro / AI Cast / Cinematic Locations) → capture each `media_id`.
- Video: `mcp__claude_ai_Higgsfield__generate_video` model `seedance_2_0`, references in description order via `params.medias[]`. CLI: `higgsfield generate create seedance_2_0 --prompt "$(cat shot.txt)" --start-image plate.png --duration 15 --aspect_ratio 21:9 --wait`.
- Refs: `media_upload_widget` (local) / `media_import_url` (web) → keep a `references.json` map of handle→media_id, reuse media_ids across consecutive shots, maintain pre/post-event prop variants.
- Polish without re-gen: `upscale_image` / `upscale_video` (we can exceed 1080p), `outpaint_image`, `reframe` (21:9 ↔ 9:16), `remove_background`, `motion_control`.
- Validate before publish: `virality_predictor` (brain_activity) — score and iterate the hero beat until it peaks (the video never does this; we do).
- Budget gate: `balance` / `show_plans_and_credits` before any big batch; warn before exceeding balance or the $15K build ceiling.
- **Our edge:** Opus 4.8 (a tier above the videos' 4.7) + headless iterate-cull loop; automate away the web-app friction (re-paste to re-bind handles, manual batch counting); lock a seed per plate (the film never did → "lost the hallway" regressions).
