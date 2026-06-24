# 3rDs6FhFoUQ__w05 - Scene 1 Kitchen (generate + iterate) (15:08-20:54)

This window demonstrates the full generate-and-iterate loop for "Scene 1" of a headphones commercial ("HEADPHONES AD" project). The creator pastes shot-list prompts from Claude into Higgsfield, runs them in **Seedance 2.0** (video) and **GPT Image 2** (prop stills), diagnoses what looks wrong, sends surgical edit instructions back to Claude, re-renders, and harvests "keeper phases" from multiple takes to assemble one scene. The orchestration brain is Claude (Opus 4.8); the render engine is Higgsfield.

## What happens (chronological, timestamped)

- **[15:09-15:17]** Creator grabs "the first prompt" from the Claude shot list. Before generating, he sets up his Higgsfield **project**: he saves all the locked assets (characters, locations, props) as **Elements**, naming each one the same way he did in Claude (so names line up between the two tools). [15:15-15:19]
- **[15:21-15:31]** He pastes the first prompt the shot list gave him; because the element names match, "all the required images get attached automatically" - no separate manual attach step. [15:25-15:31]
- **[15:32-15:36]** Runs it in **Seedance** ("C dance") to see what comes back.
- **[15:36-15:57]** Diagnoses three problems with the first take: (1) **light** - the commercial needs bright, clean morning energy; (2) **camera** - it's static, he wants it moving from frame one; (3) the **coffee** is crammed into the end of the same shot, "doing too much" - he wants to tease coffee here and give it its own prompt later.
- **[15:59-16:22]** Goes to Claude and issues a global fix: change the **style prefix** for the whole shot list, kill the contre-jour and shadow-side framing, go soft even daylight from the camera side, bright and clean, and "apply to every prompt." This fixes lighting across all scenes at once. [ON-SCREEN prompt visible 16:02-16:06]
- **[16:22-16:46]** Then a shot-specific edit: "Edit prompt 1A" - open behind him and ease around to profile as he walks to the stove, no static wide, cut the coffee down to a quick three-stage jump-cut tease, set the mocha (it gurgles, he pours and sips). [ON-SCREEN 16:32-16:46]
- **[16:46-16:56]** Claude returns the updated shot list; lighting is fixed in every scene and 1A is rewritten. He copies the new 1A and pastes it into Seedance.
- **[16:56-17:07]** Re-render review: "Better." Camera is moving now, the bright clean light is the morning feel he wanted. He grabs slices that work across all the 1A runs - the walk-in from one take, the headphones-on beat from another. [Frame 17:00 shows the hero + 4 take thumbnails]
- **[17:11-17:18]** But the coffee-making still looks bad: rushed, flat, no weight. He decides to pull that moment out into its own shot/prompt, **1B**, built from scratch.
- **[17:27-17:49]** First, prop consistency: the mocha (moka pot) and mug came out different in every take, "drifting cut to cut," and in a tight close-up that's the first thing the eye sees. He locks them with one clean reference each. In Claude he asks: "create the prompts for a mocha pod and a mug that match the kitchen."
- **[17:49-17:54]** Claude returns two prompts (the mug + the moka pot).
- **[17:54-18:02]** He pastes those into **GPT Image 2**, rolls a bunch of options, and grabs the cream-colored ones that match the product. [ON-SCREEN generation grid 17:55-18:02: 4 mug variants generating + a row of finished mug options]
- **[18:02-18:14]** Adds the two stills to his **Elements** via the **New Element** dialog, naming them **mocha cream** (`@moka_cream`) and **mug cream** (`@mug_cream`) so they auto-attach like everything else.
- **[18:17-18:31]** Back to Claude: "add an intermediate prompt 1B" - turn the coffee into a fast-cut montage, high-angle close-up straight down on the moka, a worm's-eye from burner level looking up as the flame catches, tight on the pour and the sip, cut fast, make him feel the music. [ON-SCREEN 18:18-18:31]
- **[18:40-18:49]** He attaches his elements and tells Claude to **lock mocha cream and mug cream as exact references**.
- **[18:49-18:58]** Result: "now that's a commercial coffee shot like a car ad." He rolls it a bunch and pulls keeper phases from **four different videos**: the spoon from one, the flank (flame) from another, the pour from a third, the sip from a fourth. [Frame 18:53 shows the moka montage takes]
- **[18:58-19:12]** Moves to the last beat, the exit. This is the old 1B from the original shot list, now renumbered to slide down to "one scene" (1C). He runs the original prompt first.
- **[19:12-19:25]** Doesn't like the motion - "him just walking out like that, too boring." He wants the hero "enjoying the music," that leaving-the-house-still-dancing feel.
- **[19:25-19:41]** **PRO TIP** delivered: you don't just write "he dances" or a generic motion description - "that means nothing to Seedance." You spell it out move by move. He asks Claude to add detailed choreography without changing the story.
- **[19:43-20:07]** The 1C rewrite (the exit): he packs the sneakers into the back, zips it, then dances to the door - add dance moves: two head nods, shoulders rolling one at a time, a knee dip, a finger snap, a quarter-spin at the door; keep it loose, keep it fun, end on a tap of the ear cup. [ON-SCREEN 19:45-20:07]
- **[20:11-20:23]** Runs it, then does the edit: pulling phases from three different takes - the zip from one, the dance from another, the tap from a third, "and that tap at the end." He uses the same motion, basically **cutting on action** most of the time.
- **[20:27-20:38]** Shows the assembled Scene 1 in the editing timeline (three color-coded clip blocks: Scene 1a / 1b / 1c, each with an audio waveform). [Frame 20:28 shows the timeline]
- **[20:47-20:54]** Scene-1 tally on screen: **"three prompts, nine generations, keeper phases of nine different 15-second clips. That's scene one."**

## Tools / models / features used (exact names)

- **Claude (Opus 4.8)** - the orchestration brain. Model selector reads "Opus 4.8" in the composer. Used to author and surgically edit the shot list, generate prop prompts, and add choreography. [ON-SCREEN throughout, model pill at 16:15, 19:14]
- **Higgsfield Elements** - the project asset library. Folders/tabs: Uploads, Elements, Image Generations, Video Generations, Liked. Element categories shown: Location (`@stadium`, `@street`, `@kitchen`), Character (`@hero`), Prop (`@headphones`, later `@moka_cream`, `@mug_cream`). [15:08, 18:08]
- **Seedance 2.0** - the video model (model pill reads "Seedance 2.0" in the generate bar). Mis-transcribed as "C dance" in audio. [bottom bar at 15:08, 18:00]
- **GPT Image 2** - the image model used for the prop stills (mug + moka pot). Model pill reads "GPT Image 2." [17:55-18:08]
- **New Element dialog** - fields: Enter name, Add description, Category (default **Auto**), Upload media (Drag & drop or click to upload), Cancel / Create buttons. [18:02-18:14]
- **Project / folder structure** in Higgsfield: project named "Headphones ..." with folders ASSETS, SCENES, KITCHEN, STADIUM, STREET, OFFICE (color-coded). Element panel has "All Pinned," "Show subfolders elements" toggle, Filter, Search. [15:08, 18:00]
- **Built-in editing timeline / "Project timeline"** - shows clip blocks labeled Scene 1a / Scene 1b / Scene 1c with audio waveforms and transport controls (play/prev/next). [20:28]
- **Higgsfield "Shotlist" artifact** - Claude returns the shot list as a downloadable code/HTML artifact (labeled "Shotlist / Code HTML / Download"). [16:09, 16:24]

## Exact settings & parameters

**Seedance 2.0 video generate bar [15:08, 18:00]:**
- Aspect ratio: **16:9**
- Resolution: **1080p**
- Duration: **15s**
- A "1/4" control (likely number of variations / batch = 4, or quarter setting)
- Quality/motion: **High**
- A toggle: **On** (audio/sound on)
- **GENERATE cost: 135 credits** (the generate button reads "GENERATE 135")

**GPT Image 2 prop-still bar [17:55-18:08]:**
- Aspect ratio: **Auto**
- Quality: **High**
- Resolution: **2K**
- Batch: **4/4** (four variations)
- **GENERATE cost: 28 credits** (button reads "GENERATE 28")

**New Element dialog [18:02-18:14]:**
- Category default: **Auto**

**Note on naming convention:** elements are named to match Claude's references so they auto-attach when the prompt is pasted (e.g. `@moka_cream`, `@mug_cream`, `@hero`, `@kitchen`, `@headphones`, `@stadium`, `@street`).

## Verbatim prompts / on-screen text

**[SPOKEN, 15:36-15:57] the three-problem diagnosis:**
"First the light. This commercial needs bright clean morning energy. Second the camera. It's just sitting there static. I want it moving from frame one. And three, the coffee is crammed into the end of the same shot. It's just doing too much. I want to tease the coffee here and give it its own prompt after."

**[ON-SCREEN, Claude composer, 16:02-16:06] global style-prefix fix:**
> "change the style prefix for the whole shotlist - kill the contre-jour and shadow-side framing, go soft even daylight lit from the camera side, bright and clean. apply to every prompt."

**[ON-SCREEN, Claude composer, 16:32-16:46] edit prompt 1a:**
> "edit prompt 1a - open behind him and ease around to profile as he walks to the stove, no static wide. and cut the coffee down to a quick 3-stage jump-cut tease - set the moka, it gurgles, he pours and sips."

**[ON-SCREEN, Claude response, 16:24] global fix confirmation (partial):**
> "Done. Updated the global style prefix across all prompts - removed the contre-jour and shadow-side framing, swapped in soft even daylight lit from the camera side, bright and clean. Every shot now carries the same front-lit look, so lighting reads consistent end to end with no backlit silhouettes or dark-side blocking left anywhere in the sequence."

**[ON-SCREEN, Claude response, 16:39] edited 1a confirmation (partial):**
> "Edited Prompt 1a. CUT 1 now opens behind him and eases around into profile as he walks to the stove - static wide gone. CUT 3 is trimmed down to a quick 3-stage jump-cut tease: sets the moka, it gurgles, he pours and sips - the extra flame and finger-drumming detail cut out to keep it fast."

**[ON-SCREEN, Claude composer, 17:42] prop prompt request:**
> "create the prompts for a moka pot and a mug that match the kitchen."

**[ON-SCREEN, Claude response, 18:00] the two prop prompts (verbatim):**
> "Here are two prompts to match the kitchen:
> The mug - ceramic, with a reddish-orange pinstripe around the rim. Clean studio light, neutral background, centered, product photography.
> The moka pot - eight-sided, high-gloss black base, matte cream top chamber, black handle and knob, brass safety valve on the lower half. Studio product shot, soft directional light, neutral background, sharp focus.
> Want me to add any specific details - like a coordinating color, a particular surface they're sitting on, or a brand/style reference - so they tie in more tightly with the rest of the kitchen?"

**[ON-SCREEN, GPT Image 2 prompt box, 17:55] moka pot prompt being generated:**
> "The moka pot - eight-sided, high-gloss black base, matte cream top chamber, black handle and knob, brass safety valve on the lower half. Studio product shot, soft directional light, neutral background, sharp focus."

**[ON-SCREEN, Claude composer, 18:18-18:31] add intermediate prompt 1b:**
> "add intermediate prompt 1b - turn the coffee into a fast-cut montage. high angle close-up straight down on the moka. worm's-eye from burner level looking up as the flame catches. tight on the pour. the sip. cut fast, make him feel the music. lock @moka_cream and @mug_cream as exact references."

**[ON-SCREEN, Claude response, 18:44] 1b confirmation (partial):**
> "Added an intermediate Prompt 1b and pulled the coffee out of 1a so it now lives in its own beat. Scene 1 runs 1a > 1b > 1c under the single checkbox.
> Shots run high-angle close-up straight down on the moka, worm's-eye from burner level looking up as the flame catches, tight on the pour, the sip, cut fast and on the beat so he feels the music. Locked @moka_cream and @mug_cream as exact references and added them to the asset list. The existing exit beat shifted down to 1c."

**[ON-SCREEN, Claude composer, 19:45-20:07] rewrite prompt 1c (the exit):**
> "rewrite prompt 1c - the exit. he packs the sneakers into the bag, zips it, then dances to the door. add dance moves: two head nods, shoulders rolling one at a time, a knee-dip, a finger-snap, a quarter-spin at the door. keep it loose, keep it fun. end on a tap of the ear cup."

**[ON-SCREEN, earlier Claude shot-list notes, 15:40] continuity / risk notes (partial, from the full shot list):**
> "Continuity choices you may want to confirm: Hero keeps his pink-shirt/jeans look all day; he only switches to the @sneakers at the stadium (he packs them in 1c)... Scene 5 is boss + skydancer only, per the script (hero isn't mentioned)... The two extreme detail shots (1b moka at 12 deg, 2b headphone-cup CU at 18 deg) are the riskiest for the model - if a generation comes back soft or warped, those are the ones to re-roll first. Want me to add an end-card / logo lockup shot, a vertical 9:16 variant of any scene, or tighten the whole thing toward a hard 60-second cut?"

**[ON-SCREEN, on-screen tally card, 20:47-20:52]:**
> "three prompts, nine generations, keeper phases of nine different 15-second clips. That's scene one."

## Techniques & pro tips (the replicable craft - how AND why)

1. **Name your Higgsfield Elements identically to your Claude prompt references so they auto-attach.** [15:15-15:31] When the creator pastes a prompt that contains `@kitchen`, `@hero`, `@moka_cream`, etc., Higgsfield matches those names to saved Elements and attaches the right reference images automatically. No per-render manual upload. This is the keystone that makes the Claude-to-Higgsfield handoff one paste instead of ten clicks.
2. **Fix lighting globally with a "style prefix" applied to every prompt at once.** [15:59-16:22] Rather than re-prompting each shot, he tells Claude to change the shared style prefix ("kill the contre-jour and shadow-side framing, go soft even daylight from the camera side... apply to every prompt"). One instruction fixes every scene's lighting consistency.
3. **Diagnose in three explicit axes - light, camera, content.** [15:36-15:57] He names exactly what's wrong (static camera, wrong light, overcrowded shot) before issuing a fix. Surgical edits, not full re-rolls.
4. **Split overstuffed shots into their own prompts.** [17:18-17:27] "It's doing too much" - the coffee gets pulled out of 1A into its own dedicated prompt 1B. Each beat gets its own shot so each can be tuned independently.
5. **Lock drifting props with a single clean reference each.** [17:27-17:49] The moka pot and mug "drifted cut to cut." Solution: generate one clean product still per prop in GPT Image 2, save it as an Element, and tell the video model to "lock @moka_cream and @mug_cream as exact references." Prevents continuity errors in tight close-ups where the eye lands on the prop first.
6. **Use GPT Image 2 for product/prop stills, Seedance 2.0 for motion.** [17:54-18:00] Stills are cheap (28 credits, batch of 4) and give clean controllable references; video is the expensive step (135 credits). Establish the look in stills first.
7. **THE BIG PRO TIP - spell out choreography move by move; generic motion verbs are meaningless to Seedance.** [19:25-19:41] "You don't just write 'he dances' or a generic description of motion. That means nothing to Seedance. You have to spell it out move by move." His 1C is "two head nods, shoulders rolling one at a time, a knee dip, a finger snap, a quarter spin at the door... end on a tap of the ear cup." Precise, sequenced physical actions produce believable motion.
8. **Roll many generations, harvest keeper phases, edit by cutting on action.** [18:49-20:27] He rolls each prompt several times and pulls the single best "phase" (sub-clip) from each take - spoon from one, flame from another, pour from a third, sip from a fourth. The final scene is a montage of best moments across takes, joined by **cutting on action** (matching motion across the cut) so the assembly reads seamless.
9. **Reference a familiar commercial register to set the bar.** [18:49] "Now that's a commercial coffee shot like a car ad" - he benchmarks the look against high-end auto advertising to know when a take is good enough.
10. **Let Claude flag the riskiest shots up front.** [15:40] The shot list itself calls out "the two extreme detail shots... are the riskiest for the model - if a generation comes back soft or warped, those are the ones to re-roll first." Planning anticipates failure points.

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Static camera = AI tell.** [15:42-15:47] The first take "just sitting there static" reads bad; he wants the camera moving from frame one.
- **Wrong lighting register.** [15:37-15:42] Contre-jour / shadow-side framing fought the "bright clean morning energy" the commercial needed.
- **Overstuffed single shots.** [15:50-15:54] Cramming the coffee into the end of another shot "is doing too much" - the beat reads rushed and flat ("no weight to it," 17:16).
- **Prop drift across takes.** [17:30-17:37] Moka pot and mug looked different in every take; in tight close-ups this is the first thing the viewer notices. Must lock with a reference.
- **Generic motion descriptions.** [19:30-19:36] Writing "he dances" produces nothing usable in Seedance; the model needs an explicit move-by-move sequence.
- **Boring default motion.** [19:15-19:21] The original exit (just walking out) was "too boring" - default character motion lacks personality unless you choreograph it.
- **Risky extreme-detail shots.** [15:40] Extreme close-ups / odd-angle detail shots (12 deg moka, 18 deg headphone cup) are the ones most likely to come back "soft or warped."

## Numbers

- **Seedance 2.0 video generation: 135 credits** per generate (15s, 16:9, 1080p, High). [15:08, 18:00]
- **GPT Image 2 prop still: 28 credits** per generate (Auto aspect, High, 2K, batch 4/4). [17:55-18:08]
- **Scene 1 total: 3 prompts, 9 generations, keeper phases pulled from 9 different 15-second clips.** [20:47-20:52]
- The 1B coffee montage alone: keeper phases pulled from **4 different videos** (spoon, flame/flank, pour, sip). [18:56-19:02]
- The 1C exit: keeper phases pulled from **3 different takes** (zip, dance, tap). [20:15-20:21]
- Clip duration unit: **15-second** clips. [20:50]

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

1. **Mirror the element-naming convention in our pipeline.** Save every locked asset (character/Soul ID, location stills, prop stills) as a Higgsfield Element with a stable `@name`, and write our Claude shot list to use those exact `@names`. Via the MCP, use `show_reference_elements` / `media_upload` + element creation, and have the shot-list author embed the same handles so attachment is automatic. Our CLAUDE.md already does this for Soul IDs (SOUL_ID.txt); extend it to a per-project `ELEMENTS.md` mapping `@name -> media_id`.
2. **Two-model split, matching the video.** Use **GPT Image 2** (`generate_image`, model `gpt_image_2`) for prop/product stills at 2K, batch 4, ~28 credits - cheap, controllable references. Then **Seedance 2.0** (`generate_video`, `seedance_2_0`) at 15s / 1080p for motion - ~135 credits each. Establish props as stills, lock them as references, then animate. This matches the skill's "show stills before spending clip credits" discipline.
3. **Global style-prefix pattern.** Keep the shot list as a single Claude artifact with a shared style-prefix block; edit the prefix once to re-skin every scene's lighting/look in one instruction. Store it in the project's `SHOTLIST.md` so re-skins are diffable.
4. **Choreography spec, not verbs.** When writing Seedance motion prompts, enforce the move-by-move rule from our PROMPTING-PLAYBOOK: never "he dances," always a numbered physical sequence (head nods x2, shoulder roll, knee dip, finger snap, quarter-spin, ear-cup tap). Fold this into the timestamped micro-beat framework already in CLAUDE.md.
5. **Generate-N-then-harvest workflow.** Budget for multiple rolls per prompt (the video did ~9 generations for 3 prompts, ~3x over-generation) and select keeper sub-phases, then concat with cut-on-action. Our `clips/` convention + ffmpeg concat (re-encode at cut points) supports this; add a `keepers/` subfolder per scene for the selected phases.
6. **Cost budgeting:** at 135 credits/Seedance clip and ~3x over-generation, one scene ~ 9 x 135 = 1,215 credits + prop stills (~2 props x 28 = 56). Roughly **~1,270 credits per assembled scene** of this complexity. Use `balance` before a batch and warn if a 3-scene reel (~3,800 credits) exceeds balance.
7. **Mark extreme-detail shots as re-roll-first** in our shot list so the agent knows which generations to prioritize re-rolling when they come back soft/warped (extreme CUs, odd angles).

## Notes on legibility / re-grabs

All key on-screen prompts and panels were read at 1024px. Verbatim text confirmed for: the global style-prefix fix, edit 1a, the two prop prompts (mug + moka pot), the 1b montage prompt, the 1c exit prompt, the GPT Image 2 settings bar (Auto / High / 2K / 4/4 / 28 credits), the Seedance bar (16:9 / 1080p / 15s / High / On / 135 credits), and the New Element dialog. The model pill consistently reads "Opus 4.8" in Claude. No illegible critical text remained after the focused passes.
