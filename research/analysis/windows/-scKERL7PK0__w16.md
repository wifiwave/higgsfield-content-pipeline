# -scKERL7PK0__w16 - Editing Hacks: Frame-by-Frame Continuity Fix (pt3) (2:31:50-2:45:00)

> Window content note: the window title says "Editing Hacks: Frame-by-Frame Continuity Fix (pt3)," but what is actually shown is the **shot-generation + selection loop** for two consecutive shots (21D, 21E) of a narrative AI short film called **"HELL GRIND."** The craft on display is: using **Claude (labeled Opus 4.7) as a shot-list/prompt author** that emits structured + bilingual (English shot-list left, Chinese render-prompt right) Seedance prompts, locking continuity via a **named reference-element handle system** (@image1-@image5), running **batches in Higgsfield Seedance 2.0**, culling failures, and assembling picks in **DaVinci Resolve Studio 20**. Continuity is enforced by re-using the SAME reference images across consecutive shots.

## What happens (chronological, timestamped)

- **[2:31:51-2:32:11]** Reviewing two video options for a shot. Creator critiques one ("it's a little weird where he touches it first. But overall, this isn't bad either"). Decision: "I'm going to save both options and then send them both to our lead editor and he can make a decision... which one makes it. I think this one is the winner, though." (Workflow has a separate lead editor making final cut decisions.)
- **[2:32:12-2:32:55]** Plays the assembled sequence in the timeline ("let's switch the whole thing one more time"). Declares **"shot 21D done. Onto the next one."**
- **[2:32:58-2:33:30]** Starts **shot 21E**. Pulls up the prompt in Claude ("Let's see what this prompt looks like. Paste that in"). Verbally instructs Claude: needs "Roco [Roko] the Polaroid," asks about the location, references "shot 21E," and: **"Keep the reference of the location so that we keep the same style."**
- **[2:33:30-2:33:51]** Realizes a continuity problem: "the fridge is going to be really close in the frame. So I kind of want to upload a reference of it too to keep it consistent... we want to make sure that we're using the fridge **without the Polaroid on it.** So the initial one since he's already grabbed it." Instructs Claude (typed [ON-SCREEN], frame t=2:34:08): **"also add a reference of the fridge."**
- **[2:33:50-2:34:10]** [ON-SCREEN] Claude returns updated shot-list ("HELL GRIND — Shotlist," see verbatim section). Claude confirms it added a 4th reference handle and notes "21E now has 4 reference handles for full environmental continuity." Creator grabs the new prompt for 21E.
- **[2:34:10-2:34:16]** Runs 21E in Higgsfield.
- **[2:34:16-2:34:41]** Reviews result: "I like this angle, but I want him to be doing something... you can't just have this for 15 seconds. Also he's dripping wet." Iterates the direction verbally: "same angle, he's holding it by both hands and then he slides his finger further up. Um and maybe let's do multi-shot. The second shot is a closeup of him."
- **[2:34:41-2:35:46]** [ON-SCREEN, typed into Claude] Dictates the rewrite for 21E as a two-shot structure (full verbatim text captured below). Claude rebuilds 21E as "a two-shot structure: Shot 1 (7s) — Over-the-shoulder, 50mm."
- **[2:35:46-2:36:01]** "Got the new prompt. Let's test it out. So 21E." Pastes and runs it.
- **[2:36:01-2:36:14]** Videos ready, but spots two continuity bugs: "I forgot to get rid of the photo wall. And also the fridge that we're using is the wrong one... the Polaroid is on it. So we're going to have to regenerate with the new assets."
- **[2:36:14-2:36:58]** Reviews the broken takes anyway ("Okay this not bad... As long as we fix the fridge in the background we should be okay"). Decides: "I'm going to get rid of the photo wall just so it doesn't confuse the model further." (Removing a reference image to reduce model confusion.)
- **[2:37:04-2:37:25]** [ON-SCREEN, Higgsfield] Re-sets up the generation: "minus the photo wall," uploads the correct fridge reference ("Is it this one? Yeah. So this fridge and the prompt again"), and: **"I'm going to do like three batches at once."** Runs it.
- **[2:37:35-2:39:58]** Long batch-culling pass. Rejects many takes for specific continuity failures (full list in Pitfalls section): "the B-roll itself broke," "this one's closed," "he's super far from the fridge," "the image doubled," "wrong side," "the picture broke," etc. Notes a camera-direction fix: "the previous one was from the side of the fridge. So I would like to move the camera on the other side."
- **[2:39:53-2:40:13]** Finds the keeper: "Oh, I like this angle a lot better. And he's like right next to the fridge, right where he picked it up. Okay, I think I'm going to go with this one."
- **[2:40:17-2:40:54]** Labels it: "that was 21 D E." Drops it on the timeline to "see it play out."
- **[2:40:54-2:42:22]** Reviews the cut. Likes it but spots a hard cut: "a tiny bit of a rough cut... he's pulling it to the side and then here he's picking it up upwards. So I kind of want to add an **intermediate shot here. Just a couple of seconds.** Uh maybe a wider shot from this angle... of him picking up the Polaroid before we see it up close."
- **[2:42:26-2:43:13]** [ON-SCREEN, typed into Claude] Requests a "second version of 21E" — a medium shot of him picking up the Polaroid and turning to the side, camera to the left of the fridge (full verbatim below).
- **[2:43:19-2:43:40]** Claude returns "21E second version." Copies it over, pastes into Higgsfield, "generate once more. I'll do a couple batches again."
- **[2:43:40-2:44:00]** States the target: "I'm looking for a three shot. In the first one he picks it up from the side... medium shot. The second one is the closeup of the Polaroid. And then the third one is the close-up of him." Adds correction: "I don't like the angle at the beginning. I'd rather have him on the other side. He needs to be further in to the left from the fridge."
- **[2:44:02-2:44:57]** Culls the new batch ("No. Nope. Not quite. No. No. Okay this one's better... the picture broke... this one looks promising"). Picks a winner: "Okay I like that. That's pretty nice actually. Let's take that." Labels it **"21E2."**

## Tools / models / features used (exact names)

- **Claude (Anthropic), model selector reads "Opus 4.7"** [ON-SCREEN, every Claude frame] — used as the shot-list / prompt author. Interface is the Claude desktop/web app ("Claude is AI and can make mistakes. Please double-check responses." footer). Note: "Opus 4.7" is the on-screen label in the recording; transcribe as shown.
  - Claude wrote an artifact titled **"Shotlist hellgrind s21 23 ..."** with a **"Open in Google Chrome"** button and a **Code · HTML** badge (frames t=2:33:09, 2:33:48) — i.e., the shot-list was authored as a rendered HTML artifact.
  - Claude reports tool use in-line: **"Edited a file, ran a command, read a file"** and **"Ran 2 commands, read a file"** (frames t=2:33:48, 2:35:43) — Claude has file/command tooling (MCP or Code) wired in.
- **Higgsfield** — the generation surface (left rail of model icons; tabs "Image Generations / Video Generations / Elements / Liked"; top-left "Type All" + "Liked" filter; "Upload media" button).
- **Seedance 2.0** (engine) — shown in the bottom generation bar as "Seedance 2.0" and in the asset Info panel as Feature "**Seedance 2**." This is image-reference-driven text-to-video.
- **DaVinci Resolve Studio 20** [ON-SCREEN, bottom-left status bar] — the NLE used for assembly/timeline review. Inspector panel open (Transform / Cropping / Dynamic Zoom / Composite / Speed Change / Stabilization / Lens Correction / Retime and Scaling).
- Higgsfield per-asset action buttons seen: **Animate, Upscale, Enhance, Relight, Outpaint, Angles** (on the image-detail overlay, frame t=2:34:08), and **Recreate, Publish, Video edit, Download** + like/share (on the video-detail overlay). Author handle on assets: **adilinthewild**.
- macOS Finder upload dialog used to pick reference images from local folders (Desktop / Downloads / Documents / YT / Hot Drive / Claude N... / iCloud Drive / Shared / Network / Work; folders include "CHAOS," "negomania," "roko," "enchanata," "Misfits") (frames t=2:33:39, 2:37:00).

## Exact settings & parameters

Higgsfield generation bar (bottom of grid, frame t=2:36:45):
- **Engine: Seedance 2.0**
- **Aspect ratio: 21:9**
- **Quality/resolution: 1080p**
- **Duration: 15s**
- **Batch: 4/4** (4 variations per generation)
- **Audio toggle: On**
- **GENERATE** button shows a credit cost (yellow chip, value partly occluded; reads "~7?0 540"-ish — not cleanly legible, treat as ~540 credits per 4-batch generation, NEEDS RE-GRAB for exact figure).

Per-asset Info panel (frames t=2:35:48, 2:37:30):
- **Feature: Seedance 2**
- **Quality: 1080p**
- **Size: 2016x864** (this is the rendered pixel size of the 21:9 1080p clip)
- Clip length confirmed by player scrubber: **0:00 / 0:15** (15-second clips).
- PROMPT section shows **5 attached reference thumbnails** (Image 1 = Roko character, Image 2 = apartment, Image 3 = photo wall, Image 4 = polaroid, Image 5 = fridge) with per-image labels and a **Copy** button.

Claude shot-list document header [ON-SCREEN, frame t=2:33:54], title **"HELL GRIND — Shotlist"**:
- Subtitle: "Scenes 21 & 23 — Old Apartment, Night (present) — bookending Scene 22 flashback"
- **Format: 21:9 · 24fps · 8K IMAX**
- **Default duration: 15s per prompt**
- **Engine: Seedance 2.0**
- **Prepared for: Adil**

Per-shot prompt block structure (Claude emits these fields, frame t=2:33:54 "PROMPT 21A," t=2:36:21 "PROMPT 21E"):
- **PLAN** (e.g., "MED > CU - LOW CU CU BOOTS"; for 21E: "OTS - CU")
- **SHOTS** (e.g., "21.1 + 21.2"; for 21E: "21.7 + 21.8")
- **LENS** (e.g., "50mm push-in > 35mm"; for 21E: "50mm > 85mm")
- **MOVEMENT** (e.g., "Slow dolly push-in > Static low"; for 21E: "Static > Static")
- **DURATION** (e.g., "15s (6s + 9s)"; for 21E: "15s (7s + 8s)")
- **ACTION** (paragraph of staging/blocking)
- Right column = the same prompt rendered as a **Chinese-language render body** (this is what is actually pasted into Seedance), tagged with the @imageN handles and ending with a fixed technical/style footer.

## Verbatim prompts / on-screen text

**[ON-SCREEN] Claude reference-handle list (frame t=2:33:54, the HANDLES block of PROMPT 21A):**
```
HANDLES
@image1  → @roko character sheet
@image2  → @apartment two-view reference (location/light direction)
@image3  → @photowall (Polaroid identities reference)
@image4  → @polaroid (NOV 14 hero photo)
@image5  → @fridge (the fridge with Polaroids + sticky note)
```

**[ON-SCREEN] Claude shot-list header (frame t=2:33:54):**
```
HELL GRIND — Shotlist
Scenes 21 & 23 — Old Apartment, Night (present) — bookending Scene 22 flashback
Format 21:9   ·   24fps · 8K IMAX
Default duration 15s per prompt   ·   Engine Seedance 2.0   ·   Prepared for Adil

Scene 21 — INT. OLD APARTMENT — NIGHT
ROKO RETURNS HOME ALONE · SILENCE · THE PHOTO WALL · THE POLAROID
```

**[ON-SCREEN] PROMPT 21A — ACTION paragraph (frame t=2:33:54):**
```
PROMPT 21A
Push-in MED>CU on Roko at the door + super low CU on his boots stepping in
PLAN: MED > CU · LOW CU CU BOOTS
SHOTS: 21.1 + 21.2
LENS: 50mm push-in > 35mm
MOVEMENT: Slow dolly push-in > Static low
DURATION: 15s (6s + 9s)
ACTION
Camera planted close to the front door inside the apartment, framed medium on
the door from a short throw. Slow push-in begins. Key turns, door swings inward
— cold hazy backlight from the public corridor outside silhouettes Roko in the
doorway. He doesn't step in yet — he stops at the threshold and looks into the
dark apartment, mysterious, weighing it. Push continues into a close-up on his
face. Cut to a super low angle close-up on his boots — this is where he finally
steps in. Heel touches hardwood, the board takes his weight, the door eases shut
behind him.
Roko UNLOCKS the door. ENTERS.
```

**[ON-SCREEN] Creator's typed instruction to Claude (frame t=2:34:08), in the message box:**
```
For shot 21 E, The fi...
```
expanding to (frame t=2:33:50, fuller capture):
```
For shot 21 E, the first angle should be an over the shoulder shot of him
holding the picture with both hands, he slides his left thumb over the image.
And the second shot is a close up of him with the polaroid visible in[frame]
```

**[ON-SCREEN] Claude's rebuilt 21E shot-list (frame t=2:35:43, left column):**
```
21E rebuilt as a two-shot structure:
Shot 1 (7s) — Over-the-shoulder, 50mm
• Camera planted just above Roko's right shoulder, tilted ~30° down at his hands
• His right shoulder + black wet hair in foreground right
• Both gloved hands holding the Polaroid at chest height — thumb-and-forefinger
  grip on each side, careful, like he's afraid of damaging it
• Polaroid (@image3) fills the lower half of the frame
• 2s — his left thumb starts sliding across the Polaroid surface — moves from the
  left edge (Lulu's cheek) horizontally across the whole image, tracing her cheek,
  the blue shirt, the gap between them, his red T-shirt, ending at the right edge
• The slide takes ~3-4 seconds, very slow, the Chinese describes it as 虔诚的触摸
  /"an almost reverent touch" — he's not wiping the photo, he's trying to touch
  the moment through the paper
```

**[ON-SCREEN] Claude's 21E PROMPT block (frame t=2:35:53, center column):**
```
PROMPT 21E
OTS on the Polaroid (left thumb slides across) → CU on Roko + dissolve to Scene 22
PLAN: OTS · CU
SHOTS: 21.7 + 21.8
LENS: 50mm > 85mm
MOVEMENT: Static > Static
DURATION: 15s (7s + 8s)
ACTION
Two static shots inside the apartment by the fridge — same cool moonlight as
21B/C/D, no lamps. SHOT 1 (7s): Over-the-shoulder on the Polaroid. Roko holds it
in both gloved hands at chest height. His left thumb slowly slides across the
image surface — tracing Lulu's cheek, the red T-shirt, his face — like he's
trying to feel something through the paper. The Polaroid (@image3) fills frame
center. SHOT 2 (8s): Cut to a close-up on Roko's face from the front, the Polaroid
visible in the lower frame held in both hands. He stares down at it. Slow blink,
unfallen tear on the lash, held breath, the tear finally slides down his right
cheek late. Final second: subtle exposure lift on the Polaroid border to bridge
into Scene 22 flashback (handled inside the shot, not a hard cut).
```

**[ON-SCREEN] Creator's second-version request typed to Claude (frame, ~t=2:42:36-2:43:06, dictated):**
```
Give me a second version of 21E except at the beginning he picks up [it] / we get
[a] medium shot of him picking up the Polaroid and turning to the side. The camera
is to the left from the fridge.
```

**[ON-SCREEN] Higgsfield Chinese render body (the actual Seedance prompt, frame t=2:36:21, right column — bilingual reference body):**
The right-hand "PROMPT 21A/21E" body is written in Chinese with embedded English @imageN handles and an English technical footer. The footer/style block reads (frame t=2:36:45, bottom of the generation-panel prompt):
```
风格: 8K IMAX, 照片级真实 ... 3D 数字布景, 非自然引擎. 摄影: Emmanuel Lubezki × Roger
Deakins, 仅 contre-jour (逆光/侧光只从光从画面外右侧[backlight])  60:30:10 配色...
物理电影镜头, 180° 快门, 毛孔级皮肤真实. 好莱坞表演. **24fps**——必须严格 24 帧每秒电影
帧率. 禁止 30fps, 60fps 或任何视频帧率. 仅环境音效. 无音乐. 无字幕.
```
Translated sense: "Style: 8K IMAX, photoreal... 3D digital set, non-game-engine. Cinematography: Emmanuel Lubezki × Roger Deakins, contre-jour (backlight only from camera-right outside frame), 60:30:10 color grade... physical film lens, 180° shutter, pore-level skin realism. Hollywood-grade performance. **24fps** — must be strictly 24 frames/sec cinematic frame rate. NO 30fps, NO 60fps or any video frame rate. Ambient SFX only. NO music. NO subtitles."

**[ON-SCREEN] Image-1 prompt label in Higgsfield Info panel (frame t=2:35:48):**
```
Image 1 是 Roko: 混血亚裔白, 黑色中长发 [mixed Asian-white, black medium-long hair]
混血亚裔白, 深色中长发, 鼻梁红... [bloody bridge of nose] 左眉骨..., 黑色 T 恤湿透贴身...
```
(Confirms the @image1 = Roko character reference is the FIRST attached reference, and the bloody-nose detail is locked in the character sheet.)

**[ON-SCREEN] On-set diegetic detail visible in shots:** the hero Polaroid reads **"NOV 14"** in handwriting on its white border (frames t=2:35:37 onward); a yellow sticky note on the fridge reads **"food in the fridge <3"** (frame t=2:37:23).

## Techniques & pro tips (the replicable craft - how AND why)

1. **[2:33:54] Use an LLM (Claude) as a structured shot-list compiler, not just a prompt writer.** Claude maintains a persistent "HELL GRIND — Shotlist" document with a fixed schema per shot (PLAN / SHOTS / LENS / MOVEMENT / DURATION / ACTION). This makes every prompt internally consistent and lets the creator iterate by talking in film language ("over-the-shoulder, then a close-up") and having Claude translate it into a render-ready prompt. Why: the model handles the tedious technical/continuity bookkeeping; the human stays at the creative-director altitude.
2. **[2:33:54] Named reference-handle system (@image1-@image5) = the continuity engine.** Each recurring element (character, location, photo wall, hero prop, fridge) gets a stable handle mapped to a specific uploaded reference image. Re-using the same handles across consecutive shots (21A → 21E) is what keeps the apartment, the character's look, and the props consistent. This is the explicit mechanism behind "frame-by-frame continuity."
3. **[2:33:15] "Keep the reference of the location so that we keep the same style."** Carry the SAME location reference image forward to every shot in a scene so lighting direction and set dressing don't drift between shots.
4. **[2:33:33-2:33:51] Anticipate framing-driven continuity needs.** Because the fridge will be "really close in the frame" in 21E, he proactively adds a dedicated fridge reference — a reference that wasn't needed when the fridge was background. Lesson: add a reference image for any element that gets PROMINENT in the new framing.
5. **[2:33:41] Match the reference STATE to the story moment.** He insists on uploading "the fridge **without the Polaroid on it**" because in 21E the character hasn't placed/grabbed the Polaroid yet. The reference must depict the prop in its correct pre/post-event state, or the model will composite the wrong continuity.
6. **[2:36:55] Remove confusing references.** "I'm going to get rid of the photo wall just so it doesn't confuse the model further." Fewer, more-relevant references can beat more references — extra elements pull the model toward the wrong composition.
7. **[2:34:37, 2:35:53] Multi-shot inside a single 15s Seedance generation.** Instead of one continuous moving portrait, he writes 2-shot and 3-shot sequences (OTS → CU; medium → CU-Polaroid → CU-face) inside one prompt with explicit second-budgets (7s + 8s). This is the "reads as cinema, not AI" move from the project playbook, executed at the prompt level.
8. **[2:35:53] Bridge cuts handled INSIDE the shot.** The 21E prompt ends with "subtle exposure lift on the Polaroid border to bridge into Scene 22 flashback (handled inside the shot, not a hard cut)." Designing the transition into the generated clip itself avoids a jarring NLE cut.
9. **[2:37:23] Batch generate (4/4, then "three batches at once") and cull.** Generation is treated as a slot machine: fire many variations, reject fast on specific continuity criteria, keep the one that nails angle + prop + position. He explicitly does multiple 4-batches per shot.
10. **[2:40:17] Disciplined naming convention.** Picks are labeled by shot number (21D, 21E), and an intermediate insert is "21D E," and a re-version is "21E2." This keeps the timeline assembly traceable.
11. **[2:42:06] Add an intermediate insert shot to smooth a rough cut.** When two adjacent picks jump (pulling sideways vs. picking up upward), he generates a short (~2s) wider connecting shot rather than re-doing either neighbor.
12. **[Footer, t=2:36:45] Hard-lock the frame rate and kill auto-audio in the prompt.** The Chinese footer explicitly forbids 30/60fps and demands strict 24fps + 180° shutter for a film (not video) look, and demands "ambient SFX only, NO music, NO subtitles" — matching the project rule to suppress Seedance's self-generated soundtrack.
13. **[Footer] Name real cinematographers as a style anchor.** "Emmanuel Lubezki × Roger Deakins, contre-jour" + a "60:30:10 color grade" gives the model a concrete, reproducible lighting/grade target instead of vague "cinematic."
14. **[2:31:59] Save multiple good options and let a separate lead editor pick the final.** Two-stage decision: generator keeps the top candidates, editor makes the final cut.

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **[2:36:04] Wrong-state prop reference.** Generated with the fridge that already had the Polaroid on it → broke continuity → forced full regeneration with corrected assets.
- **[2:36:04] Forgot to remove a stale reference (the photo wall)** → muddied the composition.
- **[2:37:35] "The B-roll itself broke a little bit. That's not what it's supposed to look like."** — model produced a malformed take.
- **[2:37:45] "This one's closed."** — fridge wrongly rendered closed.
- **[2:37:52] "Now he's super far from the fridge. Can't have that."** — spatial continuity broken (subject too far from the prop he just touched).
- **[2:38:33] "The image doubled. So this is a no."** — duplicated/ghosted subject artifact.
- **[2:38:46] "Wrong side."** / **[2:43:55] "He needs to be further in to the left from the fridge."** — camera placed on the wrong side of the set vs. the previous shot's geography.
- **[2:38:57] "He picked it up over there, but now he's here, which doesn't work for us."** — position discontinuity between where the prop was grabbed and where the subject ends up.
- **[2:39:24] "It would make sense for him to do that to Lulu than himself."** — emotional/action logic mismatch (the gesture should target the photographed person, not the subject).
- **[2:39:33, 2:44:25] "The picture broke."** — the hero Polaroid (the most detail-critical reference) is the most fragile element and frequently renders garbled; check it on every take.
- **[2:34:20] "You can't just have this for 15 seconds."** — a single static action is too thin to fill the clip length; needs multi-shot motion.
- **General:** too many reference images can confuse the model — prune to only what the framing needs.

## Numbers

- **Clip duration: 15 seconds** per Seedance generation (confirmed by player 0:00/0:15 and the shot-list "Default duration 15s per prompt").
- **Batch size: 4** variations per generation ("4/4"); the creator also ran "three batches at once" and "a couple batches" — i.e., 8-12 candidate clips per shot iteration.
- **Resolution: 1080p, rendered size 2016x864 px, aspect 21:9.**
- **Frame rate target: 24fps** (8K IMAX cinematic spec in the doc header; render is 1080p/21:9).
- **Generation credit cost: shown on the GENERATE button (~540 credits per 4-batch generation, NOT cleanly legible — flagged for re-grab).**
- Two shots fully worked in this window (21D finalized, 21E iterated to "21E2"); plus one intermediate insert ("21D E") and multiple re-versions.
- Claude model label on screen: **Opus 4.7** (as shown).

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

1. **Build a shot-list doc as the source of truth.** Mirror the "HELL GRIND — Shotlist" schema: a header (Format / fps / quality / engine / default duration) plus per-shot blocks with PLAN / SHOTS / LENS / MOVEMENT / DURATION / ACTION. We can have Claude author/maintain this as a Markdown or HTML artifact in the workspace (the video literally uses a Claude-authored HTML artifact opened in Chrome). Store as `NN_shot_shotlist.md` per the workspace `.txt`-per-render convention.
2. **Implement the named-reference-handle system with our MCP.** Upload each recurring element once (`media_upload_widget` / `media_import_url` → media_id), keep a `references.json` map of handle → media_id (e.g. `@roko`, `@apartment`, `@photowall`, `@polaroid`, `@fridge`). When firing a shot, pass the relevant subset as `params.medias[]` to `generate_video`. CRITICAL replicable rule: re-use the SAME media_ids across consecutive shots for continuity, and only add a handle when an element becomes prominent in the new framing.
3. **Match reference state to story beat.** Maintain pre/post-event variants of mutable props (fridge-with-Polaroid vs. fridge-without) and select the correct one per shot. This is the single biggest continuity lesson in the window.
4. **Prune references that aren't in-frame.** Don't pass the photo-wall reference to a tight fridge shot. Fewer, on-point references render cleaner.
5. **Settings to match this exact look** via `generate_video` (Seedance 2.0): aspect 21:9, quality 1080p (size ~2016x864), duration 15s, batch 4, audio on. Add the hard footer: strict 24fps / 180° shutter, contre-jour single-source backlight, Lubezki×Deakins style anchor, 60:30:10 grade, "ambient SFX only, NO music, NO subtitles."
6. **Write multi-shot prompts inside one 15s generation** (OTS→CU, or medium→CU-prop→CU-face) with explicit per-shot second budgets (e.g. 7s+8s). Design scene-bridge transitions inside the clip (exposure lift on a prop border) rather than relying on a hard NLE cut.
7. **Batch-and-cull harness.** Fire 2-3 batches of 4, then score takes against a fixed checklist drawn from this window: prop not broken (especially the hero photo), correct camera side, subject at correct distance from the prop, action targets the right subject, no doubled/ghosted figures, fridge in correct open/closed state. Auto-reject and re-fire on failures. Always check the most detail-critical prop (the Polaroid) first — it breaks most often.
8. **Bilingual prompts are optional but used here.** The actual Seedance render body is Chinese with embedded English @imageN handles and an English technical footer. We do NOT need Chinese to get good results, but the structure (narrative body + handle tags + fixed technical/style footer) is the replicable part. If matching Seedance 2.0's training bias toward bilingual prompts, Claude can emit the Chinese body automatically.
9. **Assembly:** drop picks on a DaVinci Resolve (or our ffmpeg concat) timeline with traceable labels (21D, 21E, 21E2, 21D-E intermediate). When a cut reads rough, generate a short (~2s) wider connecting insert rather than re-rolling the neighbors.
10. **Two-stage selection:** keep the top 1-2 candidates per shot ("save both options") and let a final-cut pass (human or a `virality_predictor` / quality-judge agent) pick the winner.
