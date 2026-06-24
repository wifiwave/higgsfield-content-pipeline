# -scKERL7PK0__w08 - Day 2: Scrapping Scenes & Credit Burn (pt1) (58:01-1:09:10)

Channel/project context (from on-screen YouTube page, frame t=1:02:42): this is the **Higgsfield AI** channel's production diary, video titled **"An 80-Minute AI Film. 14 Days. 10 Million Credits."** described on-screen as *"We're making the first fully AI-generated 80-minute feature film and premiering it at Cannes in less than a month. 10 million credits. 15 people. Zero room to fail. This is Episode 1 of the production diary."* (36K views, 1.1K likes, 358 comments). The film is **HELL GRIND**; this window covers **Scenes 21-23 / prompts 21A and 21B**.

## What happens (chronological, timestamped)

- **[58:03-58:09]** Day-2 update: the creator spent **nearly 100,000 credits on a ~2.5-minute scene** that he *almost* completed, then the team changed the script (a childhood flashback), changing the location and the dialogue.
- **[58:11-58:26]** Because location + dialogue changed, he had to **scrap the entire ~2 minutes of generations.** "That hurt... and it's probably going to happen again. But that's how you get greatness. That's how you get cinema."
- **[58:34-59:00]** He takes the new prompt, moves it so the description is also visible "to double-check." Reads the shot intent aloud: *"Medium to close up on Roa [Roco] at the door and then a super low close-up on his boot stepping in."* Pastes it in to generate.
- **[59:02-59:09]** Videos are ready; reviews them. First note: **"the camera is too far out."** (Higgsfield gallery viewer is open, frame t=58:55/1:01:52.)
- **[59:19-59:40]** Reviews a clip: "this tiny face here is not bad, but it's not worth taking only 2 seconds over this whole video." Diagnoses **too many doors on the sides**, traces it to **the keyframe**, decides to **push the camera further in** to solve it.
- **[59:46-1:00:10]** More rejects: "way too much haze over there"; "this one had potential, but the hallway just looks weird. And the door"; "that doesn't make sense either."
- **[1:00:10-1:00:28]** Names the **two main issues**: (1) the boots stepping forward "doesn't land," needs to be **longer** and he needs to **actually start walking**; (2) in the first phase, **move the camera a little further in.**
- **[1:00:28-1:01:52]** Goes "back in Claude again in prompt 21A" and dictates an edit (see verbatim below). Notes **Claude understands spelling errors but he "got slammed for it in the last video," so he tries to spell correctly.** Copies the regenerated prompt, pastes into Higgsfield, generates.
- **[1:02:03-1:02:21]** Explains the **upload-once / tag-by-sequence** workflow: he uploads characters and locations once; with a shot list they're always tagged in the same sequence (**image 1 = Rocco, image 2 = the location**), so no re-upload/re-tag per shot. (HANDLES panel visible in Claude, frame t=1:01:35: `@image1 -> @roko character sheet`, `@image2 -> @apartment two-view reference`.)
- **[1:02:23-1:02:48]** While renders run, he goes to **YouTube to answer comments on the last episode.** Reads stats aloud: *"only about one of 64 video generations, and only one out of 100 made it in. Sounds about right."* Reads viewer comments (visible on-screen, t=1:02:42).
- **[1:02:49-1:03:17]** Cost talk: a viewer mentions "10 million credits"; he contrasts traditional cost (*"the director of The Mask estimated it to be minimum of 5 million"*) vs. **"for us, it cost 70,000"** — still expensive but far cheaper than traditional filmmaking; "an easier entrance to cinematography."
- **[1:03:24-1:03:50]** Transparency note: in many prior videos "with the magic of editing, I just click generate and... always get great results" — done to keep viewers engaged, but **not always true; you have to iterate, change your prompts, and understand which parts of your prompts to edit.**
- **[1:03:52-1:04:30]** New renders done. Reviews several: "There's something there... I like this already"; reject "broke in the waterways"; "this wall in the background kind of throws me off"; reject "he walked in from the wrong side."
- **[1:04:38-1:04:58]** A clip with a handshake + camera rising while pushing in: "the camera's doing too much... it's an emotional moment, but it can't overload the viewer. So let's just stick to one motion to push in." Decides to **download it and bring it to the timeline right away — "edit as you go."**
- **[1:05:02-1:06:36]** In **DaVinci Resolve Studio 20** (timeline visible, frames t=1:05:23/1:05:36): trims and critiques. "I don't like the music overlap at the beginning"; lets the door open then plays music; "definitely not the closing, so let's cut this here"; bothered by how much he's opening the door and a right-foot step that "doesn't make sense." Cuts at the footstep. "Not quite right... this just doesn't land. Maybe let's try a lower angle."
- **[1:06:40-1:06:57]** Pivots strategy: **"Let's try generating a couple more. Just do a ton of batches."** Reasoning: the look and the motion/action are what he wants, it's "just slightly off," so **doing a couple of batches might solve it.**
- **[1:06:57-1:07:55]** After a couple iterations on the same prompt, he lands on a favorite. Reviews two candidates back-to-back ("Oh, that's nice... I'm feeling it. Can you guys feel it?"), compares the new one vs. the old one, and picks the new one (the old one had a door-close and an "awkward stance at the end").
- **[1:08:01-1:08:32]** Editing craft: he wants an **L-cut** at the door closing — keeps the door-closing **sound** to bleed into the next shot. Explains the L-cut and that he'll cut the video at the door but keep the sound when the next shot is generated.
- **[1:08:34-1:08:44]** **Prompt 21A completed. Moves to prompt 21B** (visible in Claude, frames t=1:08:43-1:08:57): "him turning on the lamp and then pushing on the photo wall."
- **[1:08:47-1:09:08]** Reads 21B intent: "Roco's hand pulls the chain on the side lamp." Checks the script ("Oh yeah, he turns on an old lamp"), likes the **cold atmosphere vibe**, but decides **he does NOT want the light turning on — going "a little off script."** Acknowledges he "might have to answer for that later in front of the directors."

## Tools / models / features used (exact names)

- **Claude** (model selector reads **"Opus 4.7"** in the composer, frames t=1:01:08, 1:08:35) — used as the **prompt/shot-list engine**. It outputs a structured shot list with HANDLES, per-shot PLAN/SHOTS/LENS/MOVEMENT/DURATION/ACTION blocks, plus a clickable **"Shotlist... Code · HTML — Open in Google Chrome"** artifact.
- **Higgsfield** web app — generation gallery + per-clip detail viewer. Generation model badge in the gallery toolbar reads **"Seedance 2.0"** (frame t=1:01:52); per-clip detail panel "INFORMATION" reads **Feature: Seedance 2** (frames t=58:55, 1:00:28).
- **Seedance 2.0 / "Seedance 2"** — the video generation model (image-to-video). Output **Quality: 1080p**, **Size: 2016x864** (per-clip INFORMATION panel, frames t=58:55, 1:00:01, 1:04:16).
- **DaVinci Resolve Studio 20** — editing/timeline + audio mixing (Resolve "Audio" page: Volume, AI Voice Isolation, AI Dialogue Leveler, AI Music Remixer, Equalizer visible; frames t=1:05:23, 1:05:36).
- **Screenplay tool** showing the script **"HELL GRIND - Scenes 21-23"** (frames t=1:08:50, 1:08:57) — likely a browser-based screenwriting/PDF viewer (page 1/2, zoom 99-138%).
- **Reference handles in Claude/Higgsfield**: `@roko character sheet` and `@apartment two-view reference` mapped to `@image1` / `@image2`.

## Exact settings & parameters

From the Higgsfield gallery generation bar (frame t=1:01:52, 1024px read):
- **Model:** Seedance 2.0
- **Aspect ratio:** **21:9** (anamorphic / cinemascope)
- **Quality:** **1080p**
- **Duration:** **15s**
- **Batch count:** **4/4** (four variations per generation)
- **Audio toggle:** **On**
- (Right-side button: **"GENERATE -> [icon] 540"** — i.e. **540 credits** for the batch.)

From the per-clip INFORMATION panel (frames t=58:55, 1:00:28, 1:04:16):
- **Feature:** Seedance 2
- **Quality:** 1080p
- **Size:** **2016x864** (this is the 21:9 frame at 1080-tier)

From Claude's structured shot-list blocks (frames t=1:01:30, 1:08:44):
- **PROMPT 21B "Lamp on + push-in on the photo wall":** PLAN = **MED → INSERT**; SHOTS = **21.3 + 21.4**; LENS = **50mm → 85mm**; MOVEMENT = **Static → Slow push-in 5cm**; DURATION = **15s (7s + 8s)**.
- Right-side rendered (Chinese) prompt for 21B exposes craft specs: **50mm**, **85mm**, color temp **2700K**, **8K IMAX**, cinematographer style refs **"Emmanuel Lubezki × Roger Deakins,"** frame rate **24fps**, aspect **21:9** (frame t=1:08:37).
- Composer model: **Opus 4.7**.

## Verbatim prompts / on-screen text

**[ON-SCREEN, Claude composer, user-typed, t=1:01:30]** (the prompt-21A edit request):
> "Prompt 21a, in the first shot, the camera should start from closer to the door, and he doesnt step in yet, he just looks in mysteriously, and make the second shot slightly longer, and that's when he steps [into the room]"

**[SPOKEN dictation of the same edit, t=1:00:34-1:01:36]:**
> "...in prompt 21A. Um, the first shot... in the first shot, uh, the camera should start from closer to the door, if that makes sense. Um, and he doesn't step in yet. He just looks in mysteriously... Um, and make the second shot slightly longer. Um, and that's when he steps into the room."

**[ON-SCREEN, Claude HANDLES block, t=1:01:35]:**
> HANDLES
> @image1 → @roko character sheet
> @image2 → @apartment two-view reference

**[ON-SCREEN, Claude PROMPT 21B block, t=1:08:35-1:08:44]:**
> PROMPT 21B
> Lamp on + push-in on the photo wall
> PLAN: MED → INSERT
> SHOTS: 21.3 + 21.4
> LENS: 50mm → 85mm
> MOVEMENT: Static → Slow push-in 5cm
> DURATION: 15s (7s + 8s)
> ACTION: Roko's hand pulls the chain on a side-table lamp. A warm cone of light blooms on his face — exhausted, eyes red. He stares forward at something off-frame. Eyeline match to the photo wall — dozens of overlapping Polaroids of the four crew, lamp light raking across them. Camera slowly pushes in.
> _He turns on a lamp. Photos of the four of them hang on the wall._

**[ON-SCREEN, Claude failure-mode block for 21A, t=1:08:35]:**
> 7-9s: right boot lifts, crosses, heel-strikes the apartment hardwood — first floorboard creak
> 9-10s: left boot follows, second strike, second creak (the two impacts are deliberately spaced ~1s apart)
> 10-11s: door eases shut behind him offscreen, cold haze cuts off, room collapses back to cold blue moonlight
> 12-15s: long static hold on his boots planted on the wood, his shadow stretching deep into the apartment
> "The failure-mode block now explicitly bans any threshold-crossing in shot 1, and locks the heel-first / two-spaced impacts as required physics in shot 2. The 'he doesn't step in yet, just looks mysteriously' beat is the heart of the entry — the audience reads dread before he commits to the room. Then shot 2 makes the boots themselves carry the weight of crossing back into a place that used to be home."

**[ON-SCREEN, prior 21A title bar (right panel), t=1:06:43]:**
> "Push-in MED +CU on Roko at the door + super low CU on his boots stepping in" — PLAN: 21.1 → 21.2; DURATION: ~10s (4s + 6s).

**[ON-SCREEN, HELL GRIND screenplay, Scenes 21-23, t=1:08:50/1:08:57] (verbatim):**
> HELL GRIND — Scenes 21-23
> 21. INT. OLD APARTMENT - NIGHT
> Roko UNLOCKS the door. ENTERS. Stands by the door, looking around their apartment. Total silence and emptiness.
> He turns on a lamp. Photos of the four of them hang on the wall. He finds a note on the fridge that Lulu once wrote: "Food in the fridge <3". A photo of the two of them hangs there too. He takes it. Looks at it.
> DISSOLVE TO:
> 22. INT. OLD APARTMENT - DAY - FLASHBACK
> Same apartment, but sunnier and full of life. Lulu, in Roko's stretched-out T-shirt, barefoot, smears peanut butter on Rein's bedroom doorknob and shuts the door. Roko rigs a bucket of water above Jax's door.
> LULU: She's up! Hurry, hurry!
> Cheerful music drifts out of Jax's room. Their prank set, they dive behind the couch and wait, giggling and glancing at each other.
> Lulu opens her door — her hand hits the peanut butter. SCREAMS.
> Jax opens his door and the bucket of water dumps on him. The joint in his mouth goes out.

**[SPOKEN, t=1:01:42]:** "Claude actually understands when you make some spelling errors, but I did get slammed for it in the last video, so I'm going to try and spell correctly."

## Techniques & pro tips (the replicable craft)

- **Claude as a structured shot-list compiler, not a chat toy.** The prompt lives as a structured block per shot — PLAN (shot-type transition), SHOTS (numbered), LENS (start→end focal length), MOVEMENT (start→end camera move with explicit distance e.g. "Slow push-in 5cm"), DURATION (total split into per-shot beats e.g. "15s (7s + 8s)"), and a prose ACTION block. He edits *the shot list*, then copies it to Higgsfield. (t=1:08:35)
- **Upload characters + locations once, tag by fixed sequence.** image 1 is always the character (Rocco), image 2 is always the location. The shot list references `@image1`/`@image2`, so you never re-upload or re-tag per shot. This is the consistency backbone. (t=1:02:03)
- **A "failure-mode block" baked into the prompt.** Claude is told to *explicitly ban* the things that broke prior takes (e.g., "ban any threshold-crossing in shot 1," "lock heel-first / two-spaced impacts as required physics in shot 2"). Failures become hard constraints, not vibes. (t=1:08:35)
- **Diagnose the root layer, not the symptom.** When a clip had "too many doors on the sides," he traced it to **the keyframe**, then fixed it by changing camera placement (push further in) rather than re-rolling blindly. (t=59:29-59:38)
- **One motion per shot.** "The camera's doing too much... it's an emotional moment, but it can't overload the viewer. Stick to one motion to push in." Combining handshake + rise + push-in overloads. (t=1:04:41)
- **Edit as you go / cut into the timeline immediately.** Download a promising clip and drop it on the Resolve timeline right away to feel the real cut and pacing rather than judging clips in isolation. (t=1:04:54)
- **Batch when the look is right but the motion is "slightly off."** Instead of re-prompting, fire "a ton of batches" (the 4/4 batch setting) on the *same* prompt to roll for the take that lands. (t=1:06:40)
- **L-cut to carry diegetic sound across a cut.** Keep the door-closing audio to bleed into the next shot for continuity. (t=1:08:06)
- **Spell correctly even though Claude tolerates typos** — he was "slammed for it" by viewers last video. (t=1:01:42)
- **Per-shot beat timing in seconds with deliberate spacing** — e.g., the two boot impacts "deliberately spaced ~1s apart"; failure-mode beats written at 7-9s / 9-10s / 10-11s / 12-15s granularity. (t=1:08:35)
- **Cinematographer style anchoring.** The rendered prompt names **"Emmanuel Lubezki × Roger Deakins,"** **8K IMAX**, **24fps**, **2700K** warm lamp light for the look. (t=1:08:37)
- **Be willing to go off-script for taste** — he kills the scripted light-turning-on because he prefers the cold atmosphere, accepting he may answer to directors. Taste > literal script. (t=1:09:01)

## Pitfalls / failure modes / what NOT to do (shown)

- **Script/location changes nuke prior renders.** ~2 minutes of generations (~100K credits) scrapped because the script changed to a flashback with a new location and dialogue. Lock script before burning credit on long scenes. (t=58:03)
- **Camera too far out** reads weak / face too tiny to be worth screen time. (t=59:09, 59:21)
- **Keyframe artifacts propagate** — "too many doors on the sides" came from the keyframe, not the motion prompt. (t=59:33)
- **Too much haze** ruins a take. (t=59:46)
- **Hallway / background walls / doors looking "weird"** throw the viewer off. (t=59:53, 1:04:18)
- **Wrong-side entrance / wrong-foot step** breaks believability ("him leaning here and stepping with the right foot doesn't make sense"). (t=1:04:28, 1:06:01)
- **Overloaded camera motion** (handshake + rise + push-in) overwhelms an emotional beat. (t=1:04:41)
- **Action that "doesn't land"** — the boot-step needs to be longer and he needs to actually start walking, or the beat fails. (t=1:00:15)
- **Brutal yield rate:** only ~1 of 64 video generations and ~1 of 100 images make the final cut. Expect to throw away ~98-99% and budget credits accordingly. (t=1:02:33)
- **"Magic of editing" creates false expectations** — most tutorials hide the iteration; reality is heavy re-prompting and rerolling. (t=1:03:27)

## Numbers

- **~100,000 credits** spent on a single ~2.5-min scene that was then scrapped. (t=58:03)
- Scrapped **~2 minutes** of generations. (t=58:22)
- **10 million credits** total project budget (referenced via comment + video title). (t=1:02:49)
- This scene **cost ~70,000** (his number) vs. a traditional estimate of **minimum ~5 million** (The Mask director's estimate, cited). (t=1:03:01-1:03:09)
- Yield: **~1 of 64 video generations** make it; **~1 of 100 images** make it. (t=1:02:33)
- Generation batch: **4 variations (4/4)**; **15s** duration; **21:9**; **1080p / 2016x864**; **"GENERATE 540"** = **540 credits** per batch (frame t=1:01:52).
- Per-clip durations referenced: 21A ~10s (4s+6s); 21B 15s (7s+8s).
- Film spec (title/description): **80-minute feature, 14 days, 15 people, Episode 1 of a production diary**; YouTube page **36K views, 1.1K likes, 358 comments**. (t=1:02:42)

## Replication notes (how WE reproduce this at equal or higher level via the Higgsfield MCP / CLI)

- **Shot-list-first authoring.** Have Claude emit the same structured block per shot: HANDLES (image refs), PLAN, SHOTS, LENS (start→end), MOVEMENT (start→end with explicit cm displacement), DURATION (total + per-shot split), ACTION prose, plus an explicit **failure-mode/ban list** of what broke prior takes. Store each as `NN_scene_video.txt` (matches our workspace convention).
- **Fixed reference indexing.** Establish image 1 = character / image 2 = location once, then reference `@image1`/`@image2` in every shot so we never re-upload. With the Higgsfield MCP, this maps to uploading the character sheet + location reference once (`media_upload_widget` / `media_import_url` → reuse the returned media_id across `generate_video` calls).
- **Generation call (Seedance 2.0):** `generate_video` with model Seedance 2.0, **aspect_ratio 21:9**, **1080p**, **duration 15s**, **4 variations**, audio on, image-to-video off the approved keyframe. Equivalent CLI: `higgsfield generate create seedance_2_0 --prompt "$(cat NN_scene_video.txt)" --start-image still.png --duration 15 --aspect_ratio 21:9 --wait`. Budget ~540 credits per 4-up batch at these settings.
- **Keyframe-first debugging.** When a generation has persistent compositional artifacts (extra doors, wrong walls), fix the **keyframe/still** and camera placement before rerolling video — rerolling video alone won't fix a bad keyframe.
- **Batch-to-land.** When the look + motion are right but a clip is "slightly off," fire same-prompt batches (4/4) rather than rewriting. Cheaper signal-to-credit than re-engineering the prompt.
- **Style anchoring in-prompt:** include cinematographer refs (Lubezki/Deakins), color temp (2700K for warm practical), 8K IMAX, 24fps, 21:9 to push the cinematic look. (Our IP rules still apply: keep it to generic style descriptors, no franchise/celebrity names in the Seedance prompt body.)
- **One-motion-per-shot rule** and **edit-as-you-go** (drop clips on the timeline immediately, use L-cuts to carry diegetic sound) are post-side techniques to replicate in DaVinci Resolve; end Seedance prompts with our "native diegetic sound only" footer so the door-close sound is clean for L-cutting.
- **Lock script before long-scene generation** to avoid the 100K-credit scrap; treat any pre-script-lock long-scene render as throwaway.
