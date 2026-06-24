# -scKERL7PK0__w15 - Editing Hacks: Frame-by-Frame Continuity Fix (pt2) (2:18:40-2:31:50)

Window context: this is a long, real-time iteration session for ONE hero shot in a narrative AI film. The shot is an extreme close-up macro that tracks across a refrigerator covered in Polaroid photos and ends with the character "Roko" pulling the "NOV 14" Polaroid off the fridge with his right hand. The creator is fighting Seedance image-to-video to keep continuity (faces on the photos, magnets, hand, fridge geometry) and uses Claude (Opus 4.7) as a prompt engineer to rebuild the failing prompt. Final clips are assembled in DaVinci Resolve Studio 20.

## What happens (chronological, timestamped)

- [2:18:41] The previous edit "broke the faces again." Creator decides to add the photo wall separately so the existing Polaroids stay intact, then says "let me try GPT image here" because GPT Image is "actually pretty good at making edits to an existing image."
- [2:18:53-2:19:11] GPT Image edit runs. Result: "it just didn't add it here," then "the faces broke a little bit." The right-side detail panel confirms Model: GPT Image 2, Quality: High, Size: 2688x1152 (an edit/image render, NOT a video).
- [2:19:14-2:19:24] Creator pivots: "Seedance might be able to handle this if we add the Polaroid as well." Re-runs an earlier video prompt but now adds the new fridge image as a reference: "Except now we add the new fridge."
- [2:19:40-2:19:54] First Seedance batch comes back; he calls the openers "promising." Problems immediately: "No morphing" (he WANTS none), "That fridge is very long" (geometry distortion / fridge stretched).
- [2:20:01-2:20:06] "the magnet is coming off too. So we'll fix that in the prompt." (Continuity bug: the magnet holding the target Polaroid detaches.)
- [2:20:56-2:21:01] "I want him to use his right hand. So we're going to fix that in the prompt." (Roko grabs with the wrong hand.)
- [2:21:10-2:21:18] "we're losing some frames again" - intermittent frame drops / stutter in generated clips. "What is that?"
- [2:22:03] "Who grabs a photo like that?" - unnatural grab motion. [2:22:35] "their faces broke a little bit here" again.
- [2:23:01-2:23:18] Creator diagnoses the two persistent bugs: (1) "he has to grab with his right hand," (2) "the magnet needs to stay on the fridge when he pulls it." He concludes the prompt is too long: "I think it's getting really long and it's just overwhelming the model."
- [2:23:21-2:23:26] KEY MOVE: "So scrap prompt 21D. Let's start from scratch." He switches to the Claude (Opus 4.7) chat to rebuild. [ON-SCREEN, frame t=2:23:26] Claude has already produced "Notes on what I locked in" - Position chosen: upper-left of the photo cluster, mirroring the sticky note's position on the right; Tilt direction notes - showing Claude is doing the layout/continuity reasoning.
- [2:23:30-2:24:49] Creator dictates the new prompt to Claude in plain English. [ON-SCREEN] He types the @image reference map (image1=roko character sheet, image2=apartment two-view, image3=photowall, image4=polaroid NOV 14 hero, image5=fridge) then the natural-language shot description (camera moves right to left along the fridge, ends on the @image4 Polaroid, Roko's right hand grabs it, the magnet must stay). He edits live: adds "slowly" then "let's get rid of the slowly."
- [2:24:51-2:24:59] Claude returns the rebuilt "PROMPT 21D": a structured shot card (PLAN: XCU MACRO TRACKING; SHOTS: 21.6 single continuous; LENS: 100mm macro; MOVEMENT: slow lateral macro tracking + static; DURATION: 15s) + full ACTION prose + a parallel Chinese-language Seedance prompt column. Creator: "Okay, it is still very very long... I'm going to give that a go. I'm praying to the prompt gods at this point."
- [2:25:18-2:25:47] New batch fails differently: "There's too many pictures here. Got two notes." (duplicated sticky notes), "why is it thumb tags and no magnets?" (thumbtacks instead of magnets), "The fridge doubled" (the fridge duplicated in frame).
- [2:26:37-2:26:44] "We're losing some frames again. Like around 18 fps maybe." (Estimates the stutter as an effective ~18 fps.) "Wrong image, buddy" - it grabs the wrong Polaroid.
- [2:26:54-2:27:19] Strategy shift to brute force: "I kind of want to just batch a ton... I feel like we're going to get there." "maybe I'm just going to batch a 10 and hopefully we'll get something." Settles on "I'm going to do four badges [batches]."
- [2:27:34-2:29:37] Reviews the batch results, mostly failures: "Who are those people?" (wrong faces on photos), "I'm losing some frames here," "The morphed," "Wrong picture," "we lost the magnet." Then [2:29:37] "Wait, this one's close."
- [2:29:40-2:29:57] The winner: "we got some morphing at the beginning, but I think we can cut it here. Yeah, we can start here... Okay, I think that will do. Let's take this one. 21D."
- [2:29:59-2:30:33] "Let's just wash [watch] the other two as well." Notes the imperfection honestly: "that was a little weird how he touched it first and then pulled it, but overall it's not bad." Decides: "I'm going to download both and then see how they play out on the timeline."
- [2:30:44-2:31:33] Downloads winners (labeled 21D, 21D-2), takes two videos into DaVinci Resolve Studio 20. [ON-SCREEN frames t=2:30:51 / t=2:31:40] DaVinci Resolve timeline visible: bin clips named "21D-1", "21D-2", multiple video + audio tracks, playhead at ~00:00:27:21. "So here we can cut it... Honestly, that's not bad. Okay, let's check out the second one."

## Tools / models / features used (exact names)

- **GPT Image 2** (Higgsfield image model) - used as an editor on an existing still ("good at making edits to an existing image"). Panel: Model = GPT Image 2, Quality = High, Size = 2688x1152. [t=2:18:50]
- **Seedance 2.0** (Higgsfield image-to-video model) - the primary video generator for the shot. Generation bar: "Seedance 2.0 | 21:9 | 1080p | 15s" with an Image / Video toggle. Detail panel: Feature = Seedance 2, Quality = 1080p, Size = 2016x864. [t=2:19:49, t=2:24:39]
- **Claude (Opus 4.7)** in the Claude.ai chat app - used as the prompt-engineering brain. It maps @image references, reasons about continuity/layout ("Notes on what I locked in"), and emits a structured bilingual (English + Chinese) Seedance shot prompt. Model selector reads "Opus 4.7." [t=2:23:26-2:25:01]
- **DaVinci Resolve Studio 20** - the NLE where the approved clips are assembled (Edit page, multi-track timeline, Inspector panel with Transform/Cropping/Dynamic Zoom/Stabilization). [t=2:30:51, t=2:31:40]
- Higgsfield workspace UI features visible: a grid/Overview gallery of generations, per-asset detail panel with action buttons **Overview, Upscale, Enhance, Relight, Inpaint, Reframe**, and **Animate / Publish / Open in / Reference / Download** plus **Recreate** and **Video edit** buttons. [t=2:18:50, t=2:19:49]

## Exact settings & parameters

- GPT Image 2 edit: Quality **High**, Size **2688x1152** (~21:9 image). [ON-SCREEN t=2:18:50]
- Seedance 2.0 video generation: Aspect ratio **21:9** (cinematic ultra-wide), Resolution **1080p**, Duration **15s**, output Size **2016x864**. Mode toggle showed **Image / Video** (video selected). [ON-SCREEN t=2:24:39, t=2:19:49]
- Claude model: **Opus 4.7**. [ON-SCREEN t=2:23:26 onward]
- Seedance prompt header (Chinese column) read: **"165 - 21:9 - SEEDANCE 2.0"** (the 165 is the credit/cost figure for that generation; see Numbers). [ON-SCREEN t=2:25:01]
- The structured shot card values (PROMPT 21D): PLAN **XCU MACRO TRACKING**; SHOTS **21.6 (single continuous)**; LENS **100mm macro**; MOVEMENT **Slow lateral macro tracking + static**; DURATION **15s**. [ON-SCREEN t=2:25:01]
- Reference images used per generation: **5** (@image1 through @image5). [ON-SCREEN t=2:24:09]
- DaVinci Resolve timeline: playhead ~**00:00:27:21**, multiple Video (Video 1/2) + Audio (Audio 1/2) tracks. [ON-SCREEN t=2:31:40]

## Verbatim prompts / on-screen text

**[ON-SCREEN, Claude chat input, t=2:24:09 - the reference map + spoken-dictated shot] (FULL):**
> So scrap prompt 21D, and start from scratch. @image1 -> @roko character sheet
> @image2 -> @apartment two-view reference
> @image3 -> @photowall (Polaroid identities reference)
> @image4 -> @polaroid (NOV 14 hero photo)
> @image5 -> @fridge (the fridge with Polaroids + sticky note)
>
> The camera moves right to left along the fridge, focusing on the polaroids along the way. It ends on the polaroid from @image4. As soon as we reach it, Roko's right hand grabs it. The magnet holding that polaroid has to stay on the fridge (Roko pulls the polaroid

**[ON-SCREEN, Claude's rebuilt structured output "PROMPT 21D", t=2:25:01]:**
> PROMPT 21D
> Extreme close-up macro reveal across the fridge -> Roko pulls the NOV 14 Polaroid
> PLAN: XCU MACRO TRACKING
> SHOTS: 21.6 (single continuous)
> LENS: 100mm macro
> MOVEMENT: Slow lateral macro tracking + static
> DURATION: 15s
>
> ACTION
> Single continuous take. Extreme close-up macro on the surface of the pale-yellow fridge door. Camera moves slowly from right to left along the fridge surface, pausing briefly on each Polaroid to let it come into critical focus before drifting on - like an eye reading the photo wall. Faces of the four crew pass in and out of focus, the Misfits sticker, magnets, the blue "Food in the fridge <3" sticky note. The camera arrives at the NOV 14 Polaroid (@image4) at the leftmost position of the fridge. The moment it lands, Roko's right hand (in black tactical gloves per character sheet) immediately enters from frame left. Fingers tremble slightly. He pinches the bottom edge and pulls the Polaroid DOWNWARD out from under its two top magnets. The magnets stay stuck to the fridge in place - only the Polaroid releases. The photo bends and exits frame down-left in his hand. Camera holds. The two magnets remain alone on the empty pale-yellow surface where the photo used to be.
> [caption] He finds a note on the fridge that Lulu once wrote: "Food in the fridge <3". A photo of the two of them hangs there too. He takes it.

**[ON-SCREEN, "The shot" plain-English summary Claude also produced, t=2:25:01]:**
> The shot:
> 15-second single continuous macro take, 100mm, camera glued to the fridge surface (~15-20cm), 24fps, contre-jour cool moonlight only.
> The camera moves right-to-left along the fridge with a "decelerate-emphasize-continue" rhythm - pausing 0.5-0.8s on each Polaroid as it comes into critical focus, then drifting onward. Element order from right to left: colored magnet -> Jax with yellow bandana -> group photo with party hats -> Misfits sticker -> another magnet -> Lulu/Rein in kitchen -> Lulu blowing candles -> blue sticky note (longer 1s pause) -> finally lands on the NOV 14 Polaroid (@image4) at the leftmost position.
> The moment the camera lands on the Polaroid, Roko's right [hand...]

**[ON-SCREEN, Claude's continuity notes, t=2:23:26]:**
> Notes on what I locked in:
> - Position chosen: upper-left of the photo cluster, mirroring the sticky note's position on the right - gives the cluster visual balance and makes it look intentionally placed rather than randomly added
> - Tilt direction [...]
> ...everything except the new Polaroid stays untouched

**[ON-SCREEN, Chinese Seedance prompt column "PRMPT 21D", t=2:25:01]** - the same shot translated to Chinese for Seedance, header "165 - 21:9 - SEEDANCE 2.0". Key translated constraints legible: "@image1 是 Roko..."; "**Roko 的手必须从画面左侧进入**(不是右侧、不是从下方...)" = "Roko's hand MUST enter from the left side of the frame (not the right, not from below...) - if the hand enters from the right or any other direction, regenerate immediately"; "**Roko 的双手必须戴黑色战术手套**" = "Roko's both hands MUST wear black tactical gloves"; instructions that the camera move must be "滑动 / continuous slide" with a "decelerate-emphasize-continue" rhythm, that the magnets must stay (磁铁...必须...留在冰箱上), and that there must be NO desk-lamp / practical warm light (没有暖光). [ON-SCREEN, partially translated from frame t=2:24:39 / t=2:25:01]

**[SPOKEN, key lines]:**
- [2:18:53] "let me try GPT image here. It's actually pretty good at making edits to an existing image."
- [2:23:14] "maybe let's scrap the whole prompt and start over cuz I think it's getting really long and it's just overwhelming the model."
- [2:26:57] "I kind of want to just batch a ton and I feel like we're going to get there."
- [2:30:28] "I'm going to download both and then see how they play out on the timeline."

## Techniques & pro tips (the replicable craft)

1. **Use Claude as a dedicated prompt engineer, not just an idea bot.** The creator dictates the shot in plain English with an explicit @image reference map, and Claude returns a fully structured shot card (PLAN/SHOTS/LENS/MOVEMENT/DURATION + ACTION prose) AND a translated Chinese version optimized for Seedance, plus a separate "Notes on what I locked in" continuity rationale. This is the core hack of the whole window. [2:23:21-2:25:01]
2. **Number/version your prompts (21D).** Treating each prompt as a named, versioned artifact ("scrap prompt 21D, rebuild 21D") makes iteration trackable and lets him reference exact attempts. [2:23:21, 2:24:51]
3. **When a prompt fails, suspect length before content.** His diagnosis: a too-long prompt "overwhelms the model" and causes it to drop constraints. The fix is to scrap and rebuild leaner, not to keep bolting on more instructions. [2:23:14-2:23:18]
4. **Encode every continuity rule as a hard, directional constraint with a regenerate trigger.** The rebuilt prompt specifies hand = RIGHT hand, entry = from frame LEFT, gloves = black tactical, magnets STAY, pull DOWNWARD - and the Chinese version literally says "if the hand enters from any other direction, regenerate immediately." Spell out the failure and forbid it. [2:25:01]
5. **Choreograph a single continuous macro move with a named rhythm.** "Decelerate-emphasize-continue" - pause 0.5-0.8s on each element in critical focus, then drift. He even pre-orders the elements right-to-left so the camera path is deterministic. This is how you make an AI clip read as an intentional cinematographer's move, not a random drift. [2:25:01]
6. **Match the GENERATION aspect ratio to the cinematic target up front (21:9).** He generates ultra-wide 21:9 / 1080p so the macro reveal already looks filmic; no reframe needed in post. [2:24:39]
7. **Right-tool-per-edit:** GPT Image 2 for surgical edits to an existing still (add an object), Seedance 2.0 for the motion. He explicitly chose GPT Image because it edits existing images well. [2:18:53]
8. **Brute-force batching is a legitimate strategy once the prompt is "close."** When the prompt gets the layout right but the grab moment is hit-or-miss, batch 4-10 generations and cherry-pick the one good take rather than chasing a perfect single render. [2:26:57-2:27:19]
9. **Cut around the flaw instead of regenerating.** The winner had morphing at the start; he keeps it and trims the in-point ("we can start here"), salvaging an otherwise-failed clip. [2:29:40-2:29:43]
10. **Honest acceptance bar.** He flags the imperfect "touched it first then pulled it" beat out loud but accepts it because "overall it's not bad" - judging the clip in the context of the cut, not in isolation. [2:30:10-2:30:15]
11. **Assemble in a real NLE (DaVinci Resolve Studio 20), judge clips on the timeline.** He downloads the two best takes and watches them in sequence before committing. [2:30:28-2:31:33]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Faces breaking** on the Polaroid photos / crew - recurring across GPT Image edits AND Seedance video. [2:18:41, 2:19:12, 2:22:35, 2:28:55-equivalent "Who are those people?" 2:27:39]
- **Geometry distortion**: "That fridge is very long" and later "The fridge doubled" - the fridge stretched or duplicated in frame. [2:19:54, 2:25:47]
- **Prop continuity loss**: the magnet detaches when the Polaroid is pulled ("the magnet is coming off"), and later magnets become thumbtacks ("why is it thumb tags and no magnets"). [2:20:03, 2:25:34, 2:28:55 "we lost the magnet"]
- **Wrong hand / unnatural grab**: grabs with the wrong hand, "Who grabs a photo like that?" [2:20:56, 2:22:03]
- **Frame drops / stutter**: "we're losing some frames again. Like around 18 fps maybe" - the generated clip plays back judder-y, an effective sub-24fps feel. [2:21:10, 2:26:37, 2:28:02]
- **Wrong target**: it lands on / grabs the wrong Polaroid ("Wrong image, buddy", "Wrong picture"). [2:26:44, 2:28:36]
- **Duplicated elements**: "There's too many pictures here. Got two notes." (the sticky note duplicated). [2:25:18-2:25:21]
- **Morphing** (he wants none): "No morphing," "The morphed," morphing at clip start. [2:19:52, 2:28:26, 2:29:40]
- **Root-cause lesson stated on camera**: an overlong prompt "overwhelms the model" - more instructions made continuity WORSE, not better. Rebuild lean. [2:23:14-2:23:18]
- **GPT Image edit can silently no-op**: "It just didn't add it here." Verify the edit actually landed. [2:19:04]

## Numbers

- Seedance 2.0 generation: **15s** duration, **21:9**, **1080p**, output **2016x864**. [2:24:39]
- Seedance per-generation cost figure on the prompt header: **165** (credits, shown as "165 - 21:9 - SEEDANCE 2.0"). [2:25:01]
- GPT Image 2 edit: Quality High, **2688x1152**. [2:18:50]
- Reference images per generation: **5**. [2:24:09]
- Lens spec in prompt: **100mm macro**, camera ~**15-20cm** from fridge, **24fps**. [2:25:01]
- Pause-per-element micro-beat: **0.5-0.8s** (sticky note **~1s**). [2:25:01]
- Batch size to brute-force the grab: he proposes 10, settles on **4 batches**. [2:27:19]
- Approx generations reviewed in this window: ~15-20 individual clips across several batches (estimate from the gallery grid; not an exact on-screen count).
- DaVinci timeline playhead: **00:00:27:21**. [2:31:40]

## Replication notes (Higgsfield MCP / CLI at equal-or-higher level)

- **Two-model split per shot:** for an edit-an-existing-still task, prefer `generate_image` with **GPT Image 2** (it edits existing images well and was used here for "add the photo wall"). For the motion, use `generate_video` with **Seedance 2.0**. The CLAUDE.md default (GPT Image 2 for images, Seedance 2.0 for video) matches what the pro does here.
- **CLI for the video step** mirroring the on-screen settings:
  `higgsfield generate create seedance_2_0 --prompt "$(cat 21d_video.txt)" --aspect_ratio 21:9 --duration 15 --image fridge.png --image polaroid.png --wait`
  (the window used 21:9 / 1080p / 15s with 5 reference images; pass the hero Polaroid and fridge as references). Note CLAUDE.md's default reel ratio is 9:16 - this narrative film overrides to **21:9 cinematic ultra-wide**.
- **Prompt construction = the real lever.** Reproduce the structured shot card: PLAN (XCU MACRO TRACKING), LENS (100mm macro), MOVEMENT (slow lateral macro tracking + static), DURATION (15s), then ACTION prose, then a hard-constraints block. Have the orchestrating Claude both author it and emit a Seedance-optimized translated version, exactly as Opus 4.7 did here.
- **Bake continuity rules as directional commands with regenerate triggers:** hand = right, enters from frame-left, black tactical gloves, magnets STAY, pull DOWNWARD, NO morphing. State each failure mode and forbid it explicitly.
- **Keep prompts lean.** When continuity degrades, suspect prompt length first; scrap and rebuild a shorter version rather than appending fixes (the on-camera root cause).
- **Batch-and-cherry-pick when "close":** fire 4-10 `generate_video` jobs on the same prompt (use `--wait` off + `job_status` polling / `show_generations`), then select the best take. Budget ~165 credits per 15s 21:9 1080p Seedance generation, so a 4-batch run ~= 660 credits; a 10-batch ~= 1650 credits.
- **Salvage flawed takes by trimming the in-point** rather than regenerating (morphing-at-start is cuttable). Assemble and judge on a real timeline (DaVinci Resolve Studio 20 here); per our pipeline, `ffmpeg concat` is the lightweight equivalent for final stitch.
- **Optional polish tools** visible in the asset panel that we can map to MCP: Upscale (`upscale_video` to 2K/4K), Enhance, Relight, Inpaint, Reframe (`reframe`), Animate. Use `upscale_video` on the chosen 1080p take before final delivery.
