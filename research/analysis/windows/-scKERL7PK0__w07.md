# -scKERL7PK0__w07 - Generating Video with Seedance 2.0 (45:52-58:01)

Source video: "How to Make AI Films That Don't Look AI (Full Tutorial)". This window covers the full Seedance 2.0 image-to-video generation loop: Claude maps the asset images onto the shot list, builds a two-column HTML shot list, the creator batches Seedance renders in Higgsfield, all 8 fail, and he iterates the prompt back in Claude. The film project shown on-screen is "HELL GRIND" (an 80-minute AI film), and the segment renders Scene 21 ("INT. OLD APARTMENT - NIGHT").

## What happens (chronological, timestamped)

- [45:52-45:58] Creator says he will generate video "with [Seedance] 2.0." In the SAME Claude chat, he uploads the asset images he generated earlier: a photo of Roko (the character), the Polaroid, the old apartment, and the photo wall. (Frame 0001 at 45:52 shows the macOS file-upload dialog with thumbnails: `roco_card.png`, `item_print.png`, `roco_sheet.png`, `roco_message.png`, and more.) [SPOKEN + ON-SCREEN]
- [46:07-46:12] He asks Claude to "now build the shot list." [ON-SCREEN prompt bubble: "now build the shotlist"]
- [46:14-46:19] Pro tip: he did NOT re-invoke the skill because he invoked it at the very beginning of the thread and "Claude can keep context of the entire chat." [SPOKEN]
- [46:22-46:32] Claude returns a "Phase 3 - Scope confirmation" message confirming it completed all three phases: Phase 1 = shot list, Phase 2 = create assets, Phase 3 = mapping prompts onto scenes. It correctly grabbed all assets (old apartment, Roko, Polaroid, photo wall). [ON-SCREEN, fully legible - see focus1]
- [46:45-46:52] He admits he forgot to upload the sticky note, but decides it is a small note so "[Seedance] might be able to render it on its own"; if it struggles he will generate and upload it. [SPOKEN]
- [47:01-47:20] While Claude works, he says he created a new timeline in his editor and downloaded music he named "sad music." PRO TIP: "I recommend editing as you go... that way you know what you're still missing, how your shots work together... it's also helpful to edit with music at the same time." [SPOKEN]
- [47:23-47:29] Claude finishes; he clicks the generated artifact and recommends "opening the HTML file right in [Claude]" then opening it in browser. [SPOKEN]
- [47:34-47:43] Workflow preview: to edit a prompt later, he will say e.g. "prompt 21A" and instruct the change. He decides to run it first. [SPOKEN]
- [47:45-48:12] He reads the Scene 21A description from the shot list: "Roko's hand enters frame. Key in lock. Door swings inwards into the dark apartment beyond. He steps in silhouetted against the hallway light from the corridor behind him. He stops just inside the door, doesn't move further." First scene = Roko unlocks the door, enters, stands by the door looking around. [SPOKEN + ON-SCREEN]
- [48:15-48:23] He switches over to video in Higgsfield ("in [collab]... switch over to video"). Of the characters, he only needs Roko and the apartment; he verifies them and pastes in the prompt. [SPOKEN]
- [48:25-48:33] KEY SETTING: he is doing **21:9 instead of 16:9** "because we're showing this film on the big screens" (cinema). [SPOKEN]
- [48:38-48:55] Reference image ORDER MATTERS. The referenced images must be Roko (the character sheet), then the old apartment. "Roko has to go first because he's described first and then the apartment second." He runs a batch. [SPOKEN + ON-SCREEN: HANDLES block shows `@image1 -> @roko character sheet`, `@image2 -> @apartment two-view reference`]
- [48:56-49:01] PRO TIP on batch size: "I prefer doing batches of eight and then seeing if it's doing what I wanted to do. You'll notice right away if a few of your videos are making the same mistake, that's when you stop them and head over to Claude and fix your prompts." [SPOKEN]
- [49:11-49:35] WHY THE PROMPT IS IN CHINESE: not because he speaks Chinese (he doesn't). "When [Seedance] 2.0 just came out, it worked better with Chinese prompts, but also it had a hard cap of 3,000 characters per prompt." In English a word can cost 5-10 characters; in Chinese it's 1-2 max, so he can cram more information into the 3,000-character budget. [SPOKEN - this is the single most replicable insight]
- [49:35-49:51] While Seedance renders (it takes time), he goes back to Claude to fix the shot-list layout: it was supposed to have prompts on one side and description on the other; it didn't, and he thinks he "might have broken the skill." [SPOKEN]
- [49:52-50:21] He asks Claude (verbatim, typed): "make the shot list two columns... on the left side should be the description of the scene/prompt and on the right the prompt itself." [ON-SCREEN, see focus2]
- [50:25-50:54] He also asks Claude to move the failure-mode warnings INTO the prompts (in Chinese). Example: telling Seedance not to drift the Polaroid even though it's small. "Prompt handles like this tend to do a lot better in the prompt." [SPOKEN + ON-SCREEN]
- [50:59-51:53] His first Seedance generations are ready; he reviews them. First clip: "Nope. Okay. That is totally wrong." He decides he doesn't like the door opening at the beginning and may cut it. PRO TIP: he is NOT watching whole videos when batching - he skims, checks composition. "If the composition looks right, it's worth watching the whole thing." [SPOKEN + ON-SCREEN video review panel]
- [52:11-52:47] More failures: a clip missed the key altogether; Roko enters from outside into the room and Seedance "has a harder time understanding spatial awareness." [SPOKEN]
- [52:47-52:53] "So all eight failed. There's definitely something wrong in the prompt. There's no point in batching further." He goes back to Claude. [SPOKEN]
- [52:56-53:19] Note: Claude is still reformatting the shot list, "taking quite a bit of time and burning quite a few tokens, but it's going to be worth it." Also a "false alarm on the shot list" - it DID work; the screen was just too narrow, and widening it shows both columns. [SPOKEN]
- [53:20-54:06] He starts editing the prompt back in Claude. Workflow: start with "for prompt" + the number (21A). Typed (verbatim, evolving): "For prompt 21A, let's [have] the camera inside the room in the first shot, he opens the door, walks in" - that might be enough for the first shot. [ON-SCREEN, see focus2/focus3]
- [54:06-54:21] Claude updates the prompt right in the shot list. PRO TIP: "This helps a lot when you're generating big projects. You can keep track of all your prompts, and in case you want to tweak any of your videos later, you don't have to go looking for them." [SPOKEN + ON-SCREEN]
- [54:23-54:34] PROJECT PLAN reveal: "according to the plan, the first week we're spending on generating the full 80 minutes, and then second week we're going to refine key moments." [SPOKEN]
- [54:36-54:49] He pastes the updated prompt into Higgsfield and generates a couple more - "let's do just one batch this time." [SPOKEN]
- [54:49-55:28] New batch reviewed: "we have like 15 doors in this room, it's definitely sloppy, so this is a no." He walked in from the wrong side. "Again, a bunch of doors. Sidens [Seedance] is having a hard time understanding that we want the camera placed here facing inwards." [SPOKEN]
- [55:32-55:47] "Okay, this is not bad. But again, we have a lot of doors, and I want the camera a little further in, and the light from outside is a little too bright." [SPOKEN]
- [55:47-57:03] He dictates a detailed new prompt edit for 21A: "let's do a push hand in from a medium angle, go to a closeup at the beginning, the door is closed, Roco opens it, the shot on a closeup on him. For the lighting let's do haze from a cold light outside." [SPOKEN]
- [57:10-57:38] He adds a second-shot instruction: "for the second shot I want a super low angle closeup on his legs and his boots as he steps in, so we get this really dramatic, tense moment." Describes the full sequence: camera pushing in, door opens, walks in and stops, camera stops close to his face, then second shot on his boots. [SPOKEN]
- [57:54-58:01] "Well, I hope you got that and I hope Claude got that. While we wait for the shot list to update, here's a little update for you. On day two, I spent..." (transitions to next window). [SPOKEN]

## Tools / models / features used (exact names)

- **Seedance 2.0** (the I2V/video model in Higgsfield) - transcribed as "Cense 2.0 / Cedence / Cedus 2.0 / Sidens / students" but it is Seedance 2.0. ON-SCREEN confirmation: the Higgsfield generation bar (frame 0008) reads "Seedance 2.0", and the video detail panel reads **Feature: Seedance 2** (frames 0039-0072).
- **Claude (Opus 4.7)** - the chat model orchestrating shot list + prompts. The model selector in every Claude frame reads **"Opus 4.7"** (focus2, focus3 frames). Used to: map assets, build the HTML shot list artifact, and edit individual prompts in place.
- **A custom Claude skill** - invoked once at the start of the thread (a film-pipeline skill that runs Phase 1 shot list, Phase 2 assets, Phase 3 prompt mapping). He references "the skill" and worries he "broke the skill."
- **Higgsfield web app** - the generation gallery (frame 0017) and the video review/detail panel (frames 0039+) with **Recreate**, **Publish**, **Video edit**, **Download** buttons.
- **Claude HTML artifact** ("Shotlist hellgrind s21 23 en", Code/HTML) opened via **"Open in Google Chrome"**.
- **A video editor / NLE** (named "my editor") with a timeline - used to edit as he goes with a "sad music" track.
- Note: Soul / GPT Image / Cinema Studio / Marketing Studio are NOT used in this window. The character/apartment assets were already generated upstream (referenced as `@roko character sheet`, `@apartment two-view reference`).

## Exact settings & parameters

- **Aspect ratio: 21:9** (chosen over 16:9, "because we're showing this film on the big screens"). [48:25-48:30]
- **Batch size: 8** (his preferred default; "batches of eight"). Later he runs "just one batch." [48:56-49:01]
- **Prompt character cap: 3,000 characters** per Seedance prompt (a hard cap when Seedance 2.0 launched). [49:19-49:21]
- **Chinese prompts** to fit more info under the 3,000-char cap (1-2 chars/word vs 5-10 in English). [49:11-49:33]
- **Reference image count / order: 2 references, ordered** - `@image1` = Roko character sheet FIRST, `@image2` = apartment two-view reference SECOND (order matches description order in the prompt). [48:38-48:55, HANDLES block]
- **Higgsfield video detail panel (ON-SCREEN, frames 0039-0072):** Feature: **Seedance 2**; Quality: **1080p**; Size: **2316x864** (the 21:9 cinema dimensions); "Liked by" field present. Player shows clip length **0:15** total (each generated clip ~15s; HTML DURATION field reads "15s (7s + 8s)").
- **Shot list HTML structure (ON-SCREEN, focus4 frame 0002):** a table with columns **# | PLAN | LENS | CAMERA | ACTION | SCRIPT BEAT**. Rows are numbered 21.1, 21.2, 21.3, 21.4, 21.5, 21.6...
  - PLAN values: WIDE, MEDIUM, CLOSE, INSERT (shot scale tags, color-coded).
  - LENS values (verbatim per row): 21.1 = **35mm**, 21.2 = **50mm**, 21.3 = **85mm**, 21.4 = **24mm**, 21.5 = **50mm**, 21.6 = **45mm**.
  - CAMERA values: "Static low-angle hallway", "Slow push-in", "Static, locked off", "Slow dolly forward, over Roko's shoulder", "Static, slight low-angle", "Static".
- **Prompt block metadata (ON-SCREEN, focus5):** header "PROMPT 21A - ENTRY & LAMP", "Shots 21.1 -> 21.4", DURATION "~ 15s". Two reference handles + a **FAILURE MODES** section in the prompt card.

## Verbatim prompts / on-screen text

### [ON-SCREEN] Phase 3 scope confirmation from Claude (46:18, focus1, fully legible)
> Got it. Phase 1 was done way back at the start of the thread. Phase 2 produced an asset list. Now we're in Phase 3 - confirming the mapping and scope before building.
>
> **Phase 3 - Scope confirmation**
> **Scope:** Scenes 21 and 23 (skipping 22), Hell Grind script.
> **Image -> asset mapping from what's now uploaded:**
> - `old_apt.png` -> Old Apartment (night, present) - diptych showing living room interior + entrance hallway view, both panels, locked geography
> - `2edb9c0f-...` (adult Roko) -> @roko character handle for both scenes
> - `polaroid.png` (NOV 14 Polaroid) -> the Polaroid Roko picks up off the fridge in scene 21
> - `photo_wall.jpg` -> the photo wall Roko looks at in scene 21
>
> **Style block:** using the custom one you provided at the top of the thread (8K IMAX / Lubezki x Deakins / contre-jour / 60:30:10 / pore-level / etc.)
>
> **Note on missing assets:** the script also references "a note on the fridge that Lulu once wrote: 'Food in the fridge <3'" - this isn't uploaded. I'll write the prompts assuming it appears as a small handwritten note visible on the fridge as part of the apartment reference. If you want to generate it as a separate hero asset and re-shoot the close-up, we can swap it in later.
>
> Building the HTML now.
>
> _Build the shotlist HTML for scenes 21 and 23 >_

### [ON-SCREEN] User prompt bubble (46:07)
> now build the shotlist

### [ON-SCREEN] Shot list HTML - Scene 21 header & rows (focus4 frame 0002, 48:08)
> **HELL GRIND - Shotlist** | Scene 21 & 23 - INT. Old Apartment, Night (present) - leadership Scene 23 flashback
> **SCENE 21 - INT. OLD APARTMENT - NIGHT**
> Row 21.1: PLAN **WIDE** | LENS 35mm | CAMERA "Static low-angle hallway" | ACTION "Roko's hand enters frame, key in lock. Door swings inward into the dark apartment beyond. He steps in, silhouetted against the hallway light from the corridor behind him. He stops just inside the door, doesn't move further." | SCRIPT BEAT "Roko UNLOCKS the door. ENTERS. Stands by the door, looking around their apartment."
> Row 21.2: **MEDIUM** | 50mm | "Slow push-in" | "Reverse on Roko, framed in the doorway. Cold blue moonlight from the windows beyond just barely catching his face from camera-left. He scans the room slowly, eye-line moving right to left, jaw tight. A single exhale. Chest rise visible." | "Total silence and emptiness."
> Row 21.3: **CLOSE** | 85mm | "Static, locked off" | "Roko's hand reaches toward a side-table lamp. Fingers find the switch. Click. Warm 2700K tungsten blooms onto his face from below, suddenly mapping every line. His eyes adjust - the apartment becomes visible to him." | "He turns on a lamp."
> Row 21.4: **WIDE** | 24mm | "Slow dolly forward, over Roko's shoulder" | "The lit living room revealed in full from his POV-adjacent. Empty couch, abandoned blanket, untouched coffee table, the photo wall on the side wall now glowing in the lamp's warm reach. Roko walks slowly toward the photo wall, his back to camera." | "Looking around their apartment."
> Row 21.5: **MEDIUM** | 50mm | "Static, slight low-angle" | "Roko stops in front of the photo wall. He doesn't touch anything. Just looks. His eyes track from one Polaroid to the next. A muscle in his jaw works. The wall is dense - dozens of overlapping memories of the four of them." | "Photos of the four of them hang on the wall."
> Row 21.6: **INSERT** | 45mm | "Static" | "Tight on the photo wall surface..." | "Photos of the four of them hang..."

### [ON-SCREEN] Style block / project header (focus, frame 0017)
> **HELL GRIND** | STYLE BLOCK: "Apply to EVERY PROMPT" - 8K IMAX / ... / Cinematography: Emmanuel Lubezki x Roger Deakins / Lighting: Natural light only - contre-jour backlight... reverse on shadow, side throwing, low light... [partially legible]

### [ON-SCREEN] User typed prompt to Claude - shot list reformat (focus2, 53:49)
> Make the shotlist 2 columns. on the left side should be the description of the scene/prompt, and on the right the prompt itself. The failu[re...]

### [ON-SCREEN] User typed prompt to Claude - prompt edit (focus3 -> focus2, 53:53-54:06)
> For prompt 21A, let's [the] have the camera inside the room in the first shot, he opens the door, walks in[...]

### [ON-SCREEN] HANDLES block in the shot list (focus2/focus5, 48:35)
> HANDLES
> `@image1` -> @roko character sheet
> `@image2` -> @apartment two-view reference

### [ON-SCREEN] FAILURE MODES block (focus5, 48:38, partially legible)
> WARNING / FAILURE MODES: "Handle contamination: @image2 is the apartment reference, not a still to recreate - use it for geometry, not as a literal frame. Identity drift: Roko's red nose bandage MUST be present across all four shots... do not allow it to flood the entire frame... 21.3, do not flip to front-key. Camera-on-shadow-side rule: 21.2 must keep the cold moon backlight, do not flip to front-key..."

### [ON-SCREEN] The actual Seedance prompt (focus5, 48:38) - Chinese, highlighted/selected
The full prompt is rendered in Chinese (multiple paragraphs, one per shot 21.1-21.4). It begins with `参考 @image1 是 Roko...` (reference @image1 is Roko...) and `@image2 是 Old Apartment...`. The Chinese body is NOT individually legible at this resolution, but the structure is: a `参考` (reference) line declaring each handle, then a per-shot block (21.1, 21.2, etc.) with shot scale, lens, camera move, lighting (e.g. 2700K), and the action. [Mark: Chinese body illegible at 1024px; re-grab at higher res if exact glyphs needed.]

### [SPOKEN] Dictated prompt edit for 21A (55:47-57:38)
> "for prompt 21A, for the first shot, let's do a push hand in from a medium angle, go to a closeup at the beginning. The door is closed, Roco opens it, the shot, on a closeup on him. And for the lighting, let's do haze from a cold light outside... For the second shot, I want a super low angle closeup on his legs and his boots as he steps in, so we get this really dramatic, tense moment."

## Techniques & pro tips

1. **Chinese-language prompts beat the 3,000-char cap.** Seedance 2.0 launched with a hard 3,000-character-per-prompt limit and worked better with Chinese. Chinese is 1-2 characters per concept vs 5-10 in English, so you fit far more shot detail under the cap. Have Claude write the final prompt in Chinese. [49:11-49:35]
2. **One skill invocation, full-thread context.** Invoke the film-pipeline skill ONCE at the start of the chat; for every later step (build shot list, edit prompt 21A) just talk to Claude in plain language - it keeps the whole-thread context. Don't re-invoke. [46:14-46:19]
3. **The HTML shot list as a living prompt database.** Claude builds a browser-openable HTML artifact with a structured table (#, PLAN, LENS, CAMERA, ACTION, SCRIPT BEAT) and a per-prompt card with HANDLES and FAILURE MODES. When you want to change a shot, say "for prompt 21A, [change]" and Claude edits it IN PLACE in the same artifact. This lets you track all prompts in a big project and re-find/tweak any clip later. [47:34, 54:06-54:21]
4. **Two-column layout: description left, prompt right.** Makes a non-Chinese-speaker able to read what each (Chinese) prompt is supposed to do. [49:52-50:21]
5. **Push failure-mode warnings INTO the prompt body (in Chinese).** "Prompt handles like this tend to do a lot better in the prompt" than as separate notes. The warnings are written as direct shot-spec language so the model reads them as part of the spec, not as optional suggestions. Examples: don't drift the small Polaroid; keep red-nose-bandage identity consistent; don't flip the cold moon backlight to front-key. [50:25-50:54, FAILURE MODES block]
6. **Reference order = description order.** When passing 2+ reference images, the first-described subject's reference goes first. Roko (described first) is `@image1`, apartment `@image2`. [48:38-48:55]
7. **Batch of 8, then triage.** Render 8 at once; if several share the same mistake, STOP and fix the prompt in Claude rather than burning more credits batching. [48:56-49:08]
8. **Skim, don't watch.** When triaging a batch, judge by composition first; only watch the whole clip if the composition is right. A subject standing weirdly in the middle of the room = skip. [51:44-52:02]
9. **Edit as you go, with music.** Build the NLE timeline and drop in a temp music track early so you know what's missing and how shots cut together before the project is done. [47:01-47:20]
10. **21:9 for cinema.** Choose 21:9 over the social 16:9 when the film is for the big screen. [48:25-48:30]
11. **Production cadence.** Week 1 = generate the full 80 minutes; week 2 = refine key moments. Generate broad first, polish later. [54:23-54:34]
12. **Custom style block applied to every prompt.** A reusable cinematography style block (8K IMAX / Lubezki x Deakins / contre-jour / 60:30:10 color ratio / pore-level detail) is pasted at the top of the thread and applied to every prompt. [46:30 Phase-3 note + frame 0017]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Spatial-awareness failures on entrances.** Having a character "enter from outside into the room" makes Seedance struggle - it invented "15 doors in this room," put Roko on the wrong side, missed the key in the lock, and couldn't place the camera "facing inwards." ALL 8 of the first batch failed. Fix: move the camera inside the room and simplify the action. [52:11-55:28]
- **Don't keep batching a broken prompt.** When all 8 share the failure, the prompt is wrong - stop and fix it; more batches just waste credits. [52:47-52:53]
- **Light too bright on entry.** Exterior hallway light blew out; he had to dial it down ("a little too bright"). [55:43-55:47]
- **Forgetting an asset.** He forgot to upload the sticky note; gambled that Seedance renders it on its own (small note) and would generate+upload it only if it struggled. [46:45-46:54]
- **Token burn.** Reformatting the shot list in Claude "is taking quite a bit of time and burning quite a few tokens" - the reformat is heavy but he judges it worth it. [52:56-53:02]
- **False-alarm layout bug.** The two-column shot list LOOKED broken but actually worked - the browser window was just too narrow; widening it showed both columns. Verify the viewport before assuming the artifact is wrong. [53:04-53:13]

## Numbers

- **3,000 characters** = hard cap per Seedance 2.0 prompt at launch. [49:19]
- **5-10 characters per English word vs 1-2 per Chinese word** = the compression rationale. [49:26-49:31]
- **Batch of 8** clips per generation run; **8/8 failed** on the first attempt. [48:58, 52:47]
- **2 reference images** (ordered). [48:42]
- **21:9** aspect ratio; output size **2316x864**, **1080p** quality. [48:28, video panel]
- Each generated clip ~**15 seconds** (player shows 0:15; HTML DURATION "15s (7s + 8s)"). [video panel, 56:03]
- **6 shots** in Scene 21 (rows 21.1-21.6). [shot list]
- Production plan: **80 minutes** total film, **week 1** generate all, **week 2** refine. [54:27-54:32]
- 3 phases in the pipeline skill: shot list / assets / prompt mapping. [46:24]
- No explicit credit cost shown on-screen in this window.

## Replication notes (Higgsfield MCP / CLI at equal or higher level)

- **Model + params:** Use `generate_video` with `model: seedance_2_0`. Pass `aspect_ratio: "21:9"` for cinema (or 9:16 for social), `quality: "1080p"`, and the two reference images via `medias[]` in description order (character first, location second). CLI equivalent: `higgsfield generate create seedance_2_0 --prompt "$(cat 21a_zh.txt)" --image <roko_ref_id> --image <apartment_ref_id> --aspect_ratio 21:9 --duration 15 --wait`. Confirm whether the CLI preserves multi-image order; if not, embed `@image1/@image2` handle references in the prompt body as shown.
- **Chinese prompt under cap:** Have Claude author the final Seedance prompt in Chinese to maximize detail under the ~3,000-char limit, keeping an English description column alongside for human review. We can automate this: English shot spec -> Claude translates to compact Chinese -> char-count check < 3000 -> fire. (Verify the current Seedance 2.0 char cap before relying on 3,000; it may have changed since launch.)
- **Shot-list artifact:** Reproduce the HTML structure (# / PLAN / LENS / CAMERA / ACTION / SCRIPT BEAT table + per-prompt card with HANDLES and FAILURE MODES). Keep failure-mode warnings INSIDE the prompt body as direct spec language, not as separate advisory notes - this is the single biggest craft lever in this window for getting Seedance to obey.
- **Batch + triage loop:** Fire batches of 8 (use `generate_video` n times or a batch param), poll with `job_status`, surface keyframes via `job_display` / `reveal_generation`, and gate: if >half a batch shares one defect, stop and revise the prompt before re-firing. This matches the existing CLAUDE.md "show every keyframe before more clip credits" discipline.
- **Spatial-awareness fix:** For interior entrances, place the camera INSIDE the room facing the action and simplify the beat (door closed -> opens -> push-in to face -> low-angle insert on boots), rather than describing a character walking from an exterior into the room. Encode this as a known Seedance failure pattern in the prompting playbook.
- **Editorial discipline:** Build the NLE timeline + temp music early; generate the full runtime in pass 1, refine hero moments in pass 2.

---
Legibility note: the Phase-3 Claude message (focus1), the two-column reformat request (focus2), the prompt-edit text (focus3), the full shot-list table with lens/camera values (focus4), and the HANDLES + FAILURE MODES blocks (focus5) are all legible at 1024px. The Chinese-language body of the actual Seedance prompt is visible but individual Chinese glyphs are NOT reliably legible at 1024px; re-grab at higher resolution if exact Chinese text is required.
