# -scKERL7PK0__w14 - Editing Hacks: Frame-by-Frame Continuity Fix (pt1) (2:05:32-2:18:40)

Creator: "Adil" / handle **adilinthewild** (shown as Higgsfield generation author and in the shotlist header "Prepared for Adil"). Film project = **HELL GRIND** (a narrative short). Scene under construction = **Scene 21 - INT. OLD APARTMENT - NIGHT** ("Roko returns home alone"), bookending Scene 22/23 flashback. This window is two interleaved workflows: (1) a DaVinci Resolve frame-by-frame FPS-repair hack, and (2) an iterative Seedance 2.0 batch loop trying to make the character grab the correct Polaroid off a fridge, ending in a GPT Image 2 / Nano Banana Pro fridge-edit detour.

## What happens (chronological, timestamped)

- [2:05:33] "Waiting for Claude" (a Seedance batch prompt is generating in the Claude IDE on the right). Adil pivots to show "a little hack we discovered recently." [SPOKEN]
- [2:05:35-2:05:42] Downloads a failed Seedance video from Higgsfield, names the file "failed", drags it onto the **DaVinci Resolve** timeline (Video 1 / Audio 1), moves it out. [SPOKEN + ON-SCREEN: DaVinci Resolve Studio 20]
- [2:05:50-2:05:55] Diagnoses the problem: "the FPS aren't exactly 24. So we're going to go through it frame by frame." [SPOKEN]
- [2:05:59-2:06:13] The continuity hack: step the playhead frame by frame; when two adjacent frames are **identical (a doubled frame)**, cut at that point and **delete the duplicate frame**. Repeat down the whole clip. [SPOKEN + ON-SCREEN timecode 00:06:00:01 -> ...:09:05 -> ...:09:17 -> ...:09:19 -> ...:09:22]
- [2:06:18-2:06:25] "We keep doing that until we find frames that are doubled... make a cut, get rid of that." [SPOKEN]
- [2:06:37-2:06:47] Caveat: "I know this might look like a lot of effort and sometimes it is. So only do this if one of the generations was great and the only issue is the FPS. In our case it's not - the video itself isn't fantastic, the image morphs." [SPOKEN]
- [2:07:10-2:07:23] Hard limitation called out: cutting frames **also cuts the audio track**, so "you are going to have to lose the entire track. You could use this as B-roll." [SPOKEN]
- [2:07:42-2:08:22] Plays the final de-duplicated edit. Honest result: "we're losing a couple frames every couple seconds... it's giving that random jolt between frames, very unpleasant to look at. You'll be losing some seconds in your generation - here we're losing about 4 seconds from the final footage." Verdict: acceptable only for B-roll. [SPOKEN]
- [2:08:25-2:08:40] Back to generation: "our new prompt is also ready, let's batch it. That was prompt 21D." Copies the prompt over from Claude into Higgsfield; "both batches are ready." [SPOKEN + ON-SCREEN: Seedance batch cells "Processing / Cancel"]
- [2:08:43-2:09:44] Reviews Seedance results of the fridge/Polaroid wall shot. Recurring failures: a Polaroid visibly drifts/moves, the character reaches for the WRONG Polaroid, "random pupil," faces break, wrong Polaroid grabbed. "So we do need the photo wall." [SPOKEN + ON-SCREEN: Higgsfield player, Seedance 2 / 1080p / 2016x864]
- [2:09:58-2:10:51] Settles on take 28 ("he reaches for the Polaroid 28"). Plan: re-batch with a slight tweak so he uses his RIGHT hand and reaches "as soon as the camera reaches that Polaroid." Root-causes the wrong-Polaroid problem: the prompt described four people in the Polaroid; the model grabs whichever Polaroid has four people. Decides to add the reference image and say "this is the Polaroid you should be grabbing. It's referenced as image 4." [SPOKEN]
- [2:11:07-2:11:22] New prompt (21D) ready in Claude; copies it over; "this prompt is getting longer and longer." Fires "a couple batches, so maybe two." [SPOKEN]
- [2:11:31-2:13:35] Reviews the new batch. Still failing: wrong picture repeatedly, FPS loss returns, faces break, one result "broke completely," "didn't quite work." [SPOKEN]
- [2:13:39-2:14:01] New root-cause hypothesis: it's a **keyframe (start-image) problem** - the anniversary "NOV 14" Polaroid **isn't actually on the fridge in the start image**, so Seedance can't place where to grab it. "Maybe we need to explicitly tell it to add the Polaroid here somewhere, and then the hand reaches and grabs it." [SPOKEN]
- [2:14:09-2:14:55] Edits the Claude prompt: "the Polaroid in image four doesn't appear on the wall in image five, so [Seedance] has to add itself and then Roko picks it up." Also notes the character "is wearing black clothes like in the character sheet." [SPOKEN + ON-SCREEN prompt text]
- [2:14:59-2:15:27] Continuity reasoning [SPOKEN]: chooses NOT to make a new fridge still with the Polaroid pre-placed, because the same fridge is reused in later shots where the Polaroid must NOT yet be present ("for continuity sake, I'm just going to have [Seedance] add it on its own"). Grabs the new prompt, runs "a couple more batches."
- [2:15:42-2:16:14] New batch still fails: "the note is broken a little bit and the wrong picture again," "wrong picture, wrong picture," "so close but not quite it." [SPOKEN]
- [2:16:24-2:16:37] Gives up on letting Seedance place it: "Sance is having a hard time understanding where this Polaroid should be on the fridge, so I'm going to add it on here myself and then try again." Switches to Claude to author an **image-edit** prompt. [SPOKEN]
- [2:16:37-2:17:04] Dictates the fridge-edit prompt into Claude: "I want to make an edit to the fridge... add the Polaroid on the left hand side while keeping the rest the same." Uploads two pictures (fridge + Polaroid). [SPOKEN + ON-SCREEN]
- [2:17:18-2:17:35] "That is one long prompt. Let's give that a go." Runs it in Higgsfield using **GPT Image 2** (Quality High, 2688x1152). Result note: "we need these two [images] to add a single new Polaroid." [SPOKEN + ON-SCREEN]
- [2:17:48-2:18:01] GPT Image 2 result fails: "I think this one. No, it doesn't work. It broke all the faces, dude. Oh no. That's terrible." [SPOKEN]
- [2:18:09-2:18:35] Simplifies the prompt: "add the Polaroid from image one to the fridge image two, keep everything else the exact same." Switches model to **Nano Banana Pro** (16:9, 4K, batch 4/4, GENERATE = 16 credits). "I think we're getting somewhere." [SPOKEN + ON-SCREEN prompt + model selector]
- [2:18:39] Cliffhanger into pt2: "It broke the faces again." [SPOKEN]

## Tools / models / features used (exact names)

- **DaVinci Resolve Studio 20** - the NLE used for the frame-by-frame FPS repair. Edit page. [ON-SCREEN, bottom-left, 2:06:00+]
  - Audio inspector panel visible with: **AI Voice Isolation, AI Dialogue Leveler, AI Music Remixer, Pitch (Semi Tones / Cents), Speed Change, Equalizer** (6-band, B1-B6 at 97 / 117 / 239 / 1.2K / 6.0K / 19.0K Hz).
- **Higgsfield** web app (creation gallery + per-generation detail panel). Author handle **adilinthewild**.
- **Seedance 2 / Seedance 2.0** - primary text/image-to-video engine for the scene. [ON-SCREEN INFORMATION panel: Feature "Seedance 2"]
- **GPT Image 2** - used for the first fridge image-edit attempt. [ON-SCREEN INFORMATION panel: Model "GPT Image 2"]
- **Nano Banana Pro** (shown with a Google "G" glyph in the model selector) - used for the second, simpler fridge image-edit attempt. [ON-SCREEN model selector, 2:18:30]
- **Claude IDE / Claude (Opus 4.7)** - the right-hand pane where all Seedance/image prompts are authored. Model selector reads "Opus 4.7"; footer "Claude is AI and can make mistakes. Please double-check responses." This is a project workspace holding "**HELL GRIND - Shotlist**" with numbered prompts (21A, 21D, 21E...) in English + Chinese. [ON-SCREEN, 2:08-2:18]
- Higgsfield per-image edit toolbar (on the GPT Image 2 result): **Overview, Upscale, Enhancer, Relight, Inpaint, Angles**. Action row: **Animate, Publish, Open in, Reference, Download** (plus Recreate / Video edit on video results). [ON-SCREEN, 2:18:12]

## Exact settings & parameters

- **DaVinci Resolve timeline / sequence:** target frame rate **24 fps**; the failed clip's actual FPS is "not exactly 24" (the defect being fixed). Timeline named "Seedance 2.0". Bin clips: `failed.mp4`, `21C_1.mp4`, `21B_1.mp4`, `21A_1.mp4`, `sad_music...`, `Scene 21&23`. Video 1 track holds 5-6 clips; matched Audio 1 clips. Timecodes seen: 00:06:00:01, 00:06:08:16, 00:06:09:05, 00:06:09:17. [2:06:00-2:06:32]
- **Seedance 2 video generation (the scene):** Feature **Seedance 2**, Quality **1080p**, Size **2016x864** (~21:9 letterbox). Clip duration shown in player ~0:15 (e.g. 0:01/0:15, 0:05/0:15, 0:11/0:15). [ON-SCREEN INFORMATION panel, multiple, 2:09-2:16]
- **Shotlist project header (HELL GRIND):** Format **21:9** | **24fps** | **8K MAX** ; Default duration **15s per prompt** ; Engine **Seedance 2.0** ; Prepared for **Adil**. [ON-SCREEN, 2:15:53]
- **Prompt 21A metadata block (Claude shotlist):** PLAN "MED + CU - LOW CU BOOTS"; SHOTS "21.1 + 21.2"; LENS "50mm push-in -> 35mm"; MOVEMENT "Slow dolly push-in + Static low"; DURATION "15s (6 + 9s)". TBS heading "21:9 . SEEDANCE 2.0". [ON-SCREEN, 2:15:53]
- **GPT Image 2 fridge edit:** Model **GPT Image 2**, Quality **High**, Size **2688x1152**. [ON-SCREEN INFORMATION panel, 2:18:12]
- **Nano Banana Pro fridge edit:** model **Nano Banana Pro**, aspect **16:9**, quality **4K**, batch count **4/4**, generate cost **16 credits** ("GENERATE +16"). Two reference images attached (a NOV-14 Polaroid thumbnail + the fridge image). [ON-SCREEN, 2:18:20-2:18:38]
- **Claude model:** Opus 4.7. [ON-SCREEN, 2:09-2:18]
- Reference-image addressing convention in the prompts: images are addressed as `@image1` ... `@image5` (and spoken as "image 4", "image 5"). [ON-SCREEN red tokens @image3 @image4 @image5; SPOKEN]

## Verbatim prompts / on-screen text

[ON-SCREEN] Shotlist header: "HELL GRIND - Shotlist / Scenes 21 & 23 - Old Apartment, Night (present) - bookending Scene 22 flashback / Format 21:9 . 24fps . 8K MAX  Default duration 15s per prompt  Engine Seedance 2.0  Prepared for Adil"

[ON-SCREEN] Scene header: "Scene 21 - INT. OLD APARTMENT - NIGHT / ROKO RETURNS HOME ALONE . SILENCE . THE PHOTO WALL . THE POLAROID"

[ON-SCREEN] PROMPT 21A title: "Push-in MED->CU on Roko at the door + super low CU on his boots stepping in"

[ON-SCREEN] PROMPT 21A ACTION (English half): "Camera planted close to the front door inside the apartment, framed medium on the door from a short throw. Slow push-in begins. Key turns, door swings inward - cold hazy backlight from the public corridor outside silhouettes Roko in the doorway. He doesn't step in yet - he stops at the threshold and looks into the dark apartment, mysterious, weighing it. Push continues into a close-up on his face. Cut to a super low angle close-up on his boots - this is where he finally steps in. Heel touches hardwood, the board takes his weight, the door eases shut behind him. / Roko UNLOCKS the door. ENTERS."

[ON-SCREEN] Failure-mode / continuity note paragraph (Claude doc body): "The failure-mode block bans uniform tracking and bans skipping any Polaroid without the emphasis pause - every photo must have a clear 'being seen' moment."

[ON-SCREEN] "NOV 14 Polaroid is now the leftmost photo on the fridge / Locked as the visual destination of the right-to-left motion. The Chinese says the NOV 14 [photo] is positioned [in Chinese: at the leftmost position on the fridge door] -"

[ON-SCREEN] "Black tactical gloves (per character sheet) / Corrected throughout - Roko's character description in the handles section now reads 'both hands wearing black tactical gloves (matching character sheet @image1 exactly).' The hand entry paragraph now specifies [Chinese] / 'wearing black tactical gloves matching @image1 exactly - NOT red gloves, black gloves.' The color-palette note removed red-from-hand and now sources red accent only from the fridge magnets and sticky note details. Failure mode locks: if the gloves render red, any other color, or bare hands, regenerate."

[ON-SCREEN] "Materials specified as leather or woven texture with faint wet sheen from the rain. Wrist tattoo (left forearm) still briefly visible at the cuff when the hand is fully in."

[ON-SCREEN] Placement instruction list: "...it must be added to the fridge door as the final key element of the shot." / "Instruction to place it at the leftmost position of the fridge (the natural endpoint of the right-to-left camera move): [Chinese] Add @image4 as an additional Polaroid at the leftmost position of @image5's fridge door." / "Reminder that all other elements in @image5 stay where they are... only this @image4 Polaroid is newly added at the leftmost position." / "Failure mode lock: if @image4 doesn't appear on the fridge in the result, regenerate. If it appears in the middle or on the right, regenerate."

[SPOKEN, dictated then typed into Claude, 2:10:51] "We're going to drop in the Polaroid and say this is the Polaroid you should be grabbing. It's referenced as image 4."

[ON-SCREEN Claude chat input, 2:14:09] "He reaches for the polaroid with his right hand, he does it as soon as the camera..."

[ON-SCREEN Claude chat input, 2:16:25] "The polaroid in image 4 doesn't appear on the wall in image 5. So seedance has to add it itself, and then Roko pick[s it up]..."

[ON-SCREEN Claude chat input, 2:16:56-2:17:04] "I wanna make an edit to the fridge, add the polaroid on the left hand side, while keeping the rest the same" (uploads two images: fridge + Polaroid). [SPOKEN: "fridge... port..."]

[ON-SCREEN Higgsfield prompt, GPT Image 2 attempt, 2:18:12] "Add the polaroid from [Image 1] to the fridge in [Image 2]. Keep everything else the exact same"

[ON-SCREEN Higgsfield prompt, Nano Banana Pro final attempt, 2:18:20] "Add the polaroid from [Image 1] to the fridge in [Image 2]. Keep everything else [the exact same]" (model: Nano Banana Pro, 16:9, 4K, 4/4, GENERATE +16)

[ON-SCREEN sticky note in the fridge scene, recurring]: "food in the fridge <3" ; Polaroid label "Nov 14" / "NOV 14" ; other Polaroid labels in gallery: "Jax", "Rein"/"Rein", "Jax 14", "Reunion Bridget"; a "MISFITS" band poster on the fridge.

[ON-SCREEN, frame 1 Save As dialog, 2:05:32]: file name field "f1_20260507_234603_df53800f-4..."; folders Today "21&23", Yesterday "recs / regenerate / temp", "Previous 7 Days locs / orshanaqe"; visible files "21C_1.mp4", "fridge.jpg", "2ad0b6f3-4f27_a4ee10ff.png", "music", "photo_wall.jpg".

## Techniques & pro tips (the replicable craft)

1. **Frame-by-frame doubled-frame removal to fix non-24fps Seedance clips** [2:05:59-2:06:25]: Seedance output sometimes renders at a fractional/uneven FPS. Drop it on a true 24fps timeline, step frame by frame, and wherever two consecutive frames are identical (a duplicated frame padding the rate), make a razor cut and delete the duplicate. Result: the clip plays back at honest 24fps. WHY: removing the padding frames removes the stutter the wrong frame rate introduces.
2. **Only spend the effort when the generation is otherwise great** [2:06:39-2:06:47]: this is a salvage hack, not a default. Apply it only when a clip is excellent and FPS is its *only* flaw. If the content itself morphs/breaks (as here), discard it instead.
3. **Treat frame-trimmed clips as B-roll only** [2:07:14-2:08:22]: deleting frames also deletes the synced audio, and you lose real duration (~4 seconds here), plus you get a faint jolt at every cut. So the repaired clip survives only as silent B-roll under a unified music bed - never as a sync-sound hero shot.
4. **Iterate the prompt against observed failure patterns, in a persistent shotlist doc** [throughout]: each batch's failure (wrong Polaroid, red gloves, broken faces, drifting photo) gets encoded back into the Claude prompt as an explicit instruction + a "failure-mode lock / regenerate if X" clause. The shotlist is bilingual (English + Chinese) to maximize model adherence.
5. **Address reference images by index and pin the visual destination** [2:10:36-2:11:03]: when the model grabs the wrong object, stop describing the object and instead reference the exact image ("the Polaroid referenced as image 4") and lock its on-screen position ("leftmost photo on the fridge, the visual destination of the right-to-left camera move").
6. **Diagnose start-image gaps before blaming the model** [2:13:39-2:14:01]: the real cause of "wrong Polaroid" was that the target Polaroid wasn't in the keyframe/start image at all, so the model had nowhere to anchor the grab. Fix = either tell the model to add it, or pre-edit the start image.
7. **Let the model add the prop itself for continuity** [2:14:59-2:15:14]: rather than baking the Polaroid into the reusable fridge still (which would corrupt later shots where it must be absent), instruct the video model to spawn the prop only in this shot.
8. **When in-video placement fails, drop to a dedicated image-edit pass** [2:16:24-2:18:38]: build a clean start frame with an image-edit model (GPT Image 2, then Nano Banana Pro), instructing "add X from image 1 to image 2, keep everything else the exact same," then animate that corrected still.
9. **Simpler edit prompts beat long ones for image edits** [2:18:09]: the verbose multi-clause edit broke all faces; the stripped 1-sentence "add the polaroid from image one to image two, keep everything else the exact same" was the version that "got somewhere."

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Frame-trim hack kills audio and shortens the clip** - lost ~4s and the whole audio track. Don't use it for sync-sound shots. [2:07:14-2:08:22]
- **Residual jolt** even after de-duplication - "random jolt between frames, very unpleasant." [2:08:04]
- **Seedance grabs the wrong Polaroid** repeatedly because the prompt's "four people" description matched the wrong photo. [2:10:31-2:10:49]
- **Prop drift** - a Polaroid visibly slides down between frames. [2:08:50-2:08:56]
- **"Random pupil," broken faces, complete breakdown** across multiple batches. [2:09:10, 2:12:46, 2:13:13]
- **FPS defect recurs** in new generations ("we're losing the FPS again"). [2:12:43]
- **Missing prop in the start image** makes the model unable to place/grab it - root cause of the whole struggle. [2:13:42-2:13:50]
- **Over-long / over-specified image-edit prompt broke every face** in the GPT Image 2 attempt; the simpler prompt was needed. [2:17:50-2:18:14]
- Even the final Nano Banana Pro pass "broke the faces again" - the fix is still unresolved at window's end (continues in pt2). [2:18:39]

## Numbers (credits, generation counts, durations)

- Target/timeline frame rate: **24 fps**. [2:05:52, shotlist 24fps]
- Frames removed cost real time: **~4 seconds lost** from the final footage by de-duplication. [2:08:19]
- Seedance scene output: Quality **1080p**, Size **2016x864**, clip length ~**15s** (default 15s per prompt; PROMPT 21A = "15s (6 + 9s)"). [2:09+, shotlist]
- Multiple batches fired across the window: "both batches are ready" (2x), "a couple batches, so maybe two", "a couple more batches." The gallery shows ~20+ Seedance fridge variations; one processing screen shows **8 cells** ("Processing / Cancel" x8). [2:08:38, 2:11:22, 2:15:27, gallery 2:18:10]
- GPT Image 2 edit: Quality High, **2688x1152**. [2:18:12]
- Nano Banana Pro edit: **16:9, 4K, 4/4 batch, 16 credits** to generate. [2:18:30]
- Claude model: **Opus 4.7**. [throughout]
- Project default per-prompt duration: **15s**; max quality ceiling stated: **8K MAX**. [shotlist 2:15:53]

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

- **Generate the scene** with the same engine: `mcp__claude_ai_Higgsfield__generate_video` model `seedance_2_0` (or CLI `higgsfield generate create seedance_2_0`). Match his settings: aspect ~21:9 (his Size 2016x864 / Format 21:9), 1080p, duration 15s, start-image (keyframe) + indexed references. Our CLAUDE.md already routes Seedance for video.
- **Index your references and pin destinations**: pass references as `@image1..@imageN` in the prompt and explicitly state the target prop, its source image index, and its final on-screen position ("leftmost on the fridge"), plus a "regenerate if it appears center/right" failure-lock - this is the single most replicable trick here.
- **Fix the start image first, not the video**: when an object must be grabbed/used, ensure it exists in the keyframe. Use an image-edit model to add it: `generate_image` with `gpt_image_2` (his GPT Image 2, Quality High) or **Nano Banana Pro** (`nano_banana` family, per our skill defaults: "Nano Banana 2/Pro for character/reference image work"). Use a MINIMAL edit prompt: "Add [prop] from image 1 to image 2. Keep everything else the exact same." Long prompts broke faces; short ones worked.
- **Continuity rule**: do NOT bake a story-significant prop into a reusable establishing still if later shots need it absent; have the model add it only in the shot that needs it (or maintain two versions of the still).
- **FPS-repair fallback in DaVinci Resolve** (or ffmpeg): for a great clip that renders at the wrong FPS, conform to 24fps. The manual doubled-frame deletion is a last-resort salvage; a cleaner CLI equivalent is `ffmpeg -i in.mp4 -vf "fps=24" -c:v libx264 -crf 18 out.mp4` or a `mpdecimate` pass (`-vf "mpdecimate,fps=24"`) to drop duplicate frames automatically. Treat the output as silent B-roll - it loses audio sync and ~seconds of length, exactly as shown.
- **Quality gate before spending video credits**: he salvages stills/clips only when otherwise excellent. Mirrors our discipline (approve the still before the ~150-credit clip). Note image edits here were cheap (16 credits for a 4-up Nano Banana Pro batch) vs the expensive Seedance video batches.
- **Use Higgsfield's per-asset tools** instead of re-generating: the edit panel exposes Upscale / Enhancer / Relight / Inpaint / Angles - our MCP has `upscale_image`, `outpaint_image`, `remove_background`, `motion_control`, etc. For "add a prop to an existing fridge," an inpaint/edit is the right tool, which is what he reaches for.
