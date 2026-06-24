# -scKERL7PK0__w10 - Day 2: Scrapping Scenes & Credit Burn (pt3) (1:20:20-1:31:10)

Window covers the creator iterating Scene 21 ("Roko returns home alone") of a moody narrative short titled **HELL GRIND**. The loop is: generate Seedance 2.0 video batches in Higgsfield -> bring picks into DaVinci Resolve Studio 20 -> judge them against the cut -> go back to **Claude (Opus 4.7)** to rewrite the shotlist prompt -> regenerate. This is a director-in-the-loop, edit-driven prompt-refinement workflow, not a one-shot generate. All claims below are timestamped to this window.

## What happens (chronological, timestamped)

- **[1:20:23-1:20:51]** Reviewing freshly generated video variants in the Higgsfield generations grid (dark hallway/silhouette horror shots). He approves emotional tone ("The scene feels intense. This works. I think I like this one." [1:20:36-1:20:40]), notes a camera-shake variant he likes ("I like this like shake of the camera, side to side." [1:20:49-1:20:51]), and flags a timing problem ("the room was revealed a little too early." [1:21:05]).
- **[1:21:16-1:21:36]** Picks his "best bet" and decides to **download two variants to test in the timeline**, naming them by shot ID: **21B 1** and **21 V2** (i.e. shot 21B, takes 1 and 2). [1:21:27-1:21:36]
- **[1:21:36-1:23:19]** Switches to **DaVinci Resolve Studio 20** timeline. Drags the two clips in to "see how they fit." Editorial decisions: the walk is too long, so **keep only the first 4-5 seconds** [1:21:55]; trim a little off the head so Roko is "a little further in the room" [1:22:34]; performs an **L-cut** ("right when the door closes... we could cut this and do a little cut, so the sound here and then" [1:22:40-1:22:54]) - audio leads the next picture.
- **[1:23:29-1:24:05]** Spots a continuity error: "the room itself is wrong... the mirror or the window shouldn't be here." Fix is editorial, not regeneration: **cut earlier, before the room is seen**, then reintroduce the room from a different angle as a **wide establishing shot**. [1:23:31-1:23:49]
- **[1:24:08-1:24:27]** Moves to shot **21C** (the fridge note + the Nov 14 Polaroid). Realizes the timeline never established the room, so he needs an **intermediate shot between 21B and 21C** for a clean transition. [1:24:08-1:24:23]
- **[1:24:27-1:25:36]** **Goes to Claude (Opus 4.7)** and dictates a new shot request out loud while typing it (see verbatim prompt). He specifies: wide establishing shot, Roko walks in from the hallway toward the windows; camera pans left to follow him, then **slow push-in on his face** when he stops, for the "dramatic effect." [1:24:42-1:25:30]
- **[1:25:36-1:26:24]** While Claude writes the prompt, he checks "the directors" (his generations queue). One batch **stopped generating** [1:26:07]. He takes the new prompt ("white establishing shot"), notes he only has two reference images so he **drops the Polaroid reference attachment** ("We only have two images, so I don't think we need the Polaroid attached" [1:26:18-1:26:22]), and hits generate. [1:26:24]
- **[1:26:27-1:28:08]** Reviews the new 4-video batch. All four share the same angle because he "just pulled the one from the top panel of our reference sheet." [1:26:29-1:26:35] Variant-by-variant critique: #1 rejected, camera "moving too fast" [1:26:48]; #2 the camera **glides alongside him instead of a static pan that just turns** - rejected [1:27:09-1:27:20]; #3 is a pan then follow to window, "happened too fast" but he likes it - **downloads it and names it 21C** [1:27:45-1:27:56]; #4 rejected, Roko **walks through the couch** (geometry violation) and walks too fast "like he's on a mission" [1:28:08-1:28:24].
- **[1:28:33-1:29:13]** Brings the last shot into the timeline: "too awkward and too long," cuts it. Diagnoses the **speed-ramp glitch**: "here he's walking very slowly and now watch this, boom, he's speeding." [1:29:02-1:29:10] Also a **camera-distance mismatch at the cut**: close behind him, then "way too far out... a rough cut." [1:29:15-1:29:27]
- **[1:29:27-1:30:14]** Decides the fix: place the camera **further in, near the fridge**, for a nice pan as he walks in, then follow by the window. Returns to **Claude** with three refinements dictated aloud: (1) "the shot needs to start closer to the hallway," (2) "he walks slower," (3) **add emotional context to give Seedance more context** - "he's very upset and heartbroken." [1:29:42-1:30:10] Meanwhile he cleans the Higgsfield grid, **deleting failed shots** [1:30:16-1:30:23].
- **[1:30:26-1:30:54]** Claude returns the revised prompt. He reads back the changes: camera moved closer to the hallway, and Claude **escalated the emotion language** to "slower than tired, slower than exhausted, so slow it barely reads as walking, more like being dragged forward by grief." He approves: "This is exactly the emotion that we want to convey." [1:30:34-1:30:49]
- **[1:30:54-1:31:09]** Copies the new prompt from Claude and **pastes it into the Higgsfield prompt box** to generate. While those render, he transitions to introduce the next topic (window cut). [1:30:54-1:31:09]

## Tools / models / features used (exact names)

- **Seedance 2.0** - the text/image-to-video model doing all clips. Confirmed both on-screen (workspace label "Seedance 2.0" top-left of Higgsfield, and "SEEDANCE 2.0" in the shotlist prompt metadata bar) and in the prompt panels ("15S · 21:9 · SEEDANCE 2.0").
- **Higgsfield** - generation app. Shows a **4-video batch grid**, a **generations gallery**, a per-asset **detail/inspect panel** with PRESET, INFORMATION (Feature: Seedance 2 / Quality: 1080p / Size: 2016x864), and **Recreate / Publish / Video edit / Download** buttons.
- **Claude (Opus 4.7)** - used as the **prompt engineer / shotlist author**. Web UI, model selector reads "Opus 4.7," send button orange, footer "Claude is AI and can make mistakes. Please double-check responses." It produces an **HTML artifact** ("Shotlist hellgrind s..." Code · HTML, with an "Open in Google Chrome" button).
- **HELL GRIND - Shotlist** - the HTML artifact rendered in a browser. Structured, bilingual (English narrative + Simplified Chinese render-language). Has per-scene blocks with **PROMPT 21A / 21C / 21D** headers and metadata fields **PLAN, SHOTS, LENS, MOVEMENT, DURATION, ACTION**.
- **DaVinci Resolve Studio 20** - the NLE (status bar bottom-left: "DaVinci Resolve Studio 20"). Edit page. Uses **multi-track timeline** (Video 1/2, Audio 1/2/3), the **Inspector > Audio tab** (Volume, Pan, AI Voice Isolation, AI Dialogue Leveler, AI Music Remixer, Pitch, Speed Change, **AI Music Editor**, Equalizer with 6-band), media bin named **"Seedance 2.0"** holding clips (sad_music..., Scene 21&23, 218_1.mp4, 218_2.mp4, 21A.mp4, 21A_1.mp4).
- Reference/identity via **@image1 / @image2 / @image3** tokens inside the Seedance prompt (multi-reference-image conditioning).

## Exact settings & parameters

- **Model:** Seedance 2.0 [ON-SCREEN, prompt metadata bar + workspace label]
- **Output resolution / quality:** **1080p**, size **2016x864** [ON-SCREEN, Higgsfield inspect panel INFORMATION] - 2016x864 is ~21:9 cinemascope.
- **Aspect ratio:** **21:9** [ON-SCREEN, "15S · 21:9 · SEEDANCE 2.0" prompt bars, and "21:9。" / "21:9 ratio" reference-sheet note]
- **Clip duration:** **15s** per generation [ON-SCREEN, "15S" prompt bars; shotlist DURATION "15s (6s + 9s)" for 21A = two beats]
- **Batch size:** **4 videos per generate** [SPOKEN 1:26:29 "We got the same angle in all four videos"; grid shows 4]
- **References:** up to **3 images** (@image1/2/3); he chose to **omit the Polaroid (@image3)** when only two were needed [SPOKEN 1:26:18]
- **Claude model:** **Opus 4.7** [ON-SCREEN selector]
- **DaVinci timecode shown:** 00:00:14:12, 00:00:14:05, 00:00:15:16, 00:00:17:09 across edits [ON-SCREEN]
- **Equalizer band centers (Resolve Audio inspector):** 97, 117, 239, 1.2K, 6.0K, 19.0K Hz, all gains 0.0 [ON-SCREEN, frame 1:24:28]
- Shotlist per-shot metadata example (PROMPT 21A) [ON-SCREEN]:
  - PLAN: MED -> CU · LOW CU BOOTS
  - SHOTS: 21.1 + 21.2
  - LENS: 50mm push-in -> 35mm
  - MOVEMENT: Slow dolly push-in -> Static low
  - DURATION: 15s (6s + 9s)

## Verbatim prompts / on-screen text

**[ON-SCREEN, Claude input box, typed over 1:24:27-1:25:30]** (final visible state):
> "Add another shot between 21B and 21C. It should a wide establishing shot, Roko walks into the room from the hallway, and slowly walks towards the window. The camera follows Roko with a pan to the lef[t]..."
(Spoken continuation [1:25:27-1:30]: "...with a pan to the left and then when Roko stops, we get a slow push in on his face.")

**[ON-SCREEN, Claude artifact narrative block, design rationale - frame 1:23:48]**:
> "Read top to bottom it's now one continuous slow movement from black hallway -> black walking -> black walking -> black walking -> cold reveal at the end. The lack of beat structure should stop Seedance from inserting transitions where there shouldn't be any."

**[ON-SCREEN, Claude artifact, Scene 21 fridge-note description]**:
> "He finds a note on the fridge that Lulu once wrote: 'Food in the fridge <3'. A photo of the two of them hangs there too. He takes it."

**[ON-SCREEN, Claude artifact "Updated. Three things changed in 21C:" - frame 1:30:43]**:
> "Camera position - moved from the back wall (28mm wide establishing) to just 2 meters from the hallway opening (35mm med wide). When Roko emerges from the hallway he's already at medium scale in frame, not a distant figure. The pan still sweeps the room as he crosses, but the audience starts intimate with him.
> Step pace - explicitly redefined as '心碎的步速 / a heartbroken pace' - slower than tired, slower than exhausted. The Chinese now reads: '慢到几乎不像在走路，更像是被悲伤拖着前行 / so slow it barely reads as walking, more like being dragged forward by grief.' Each step has visible pauses between it. Shoulders deeply sunk, neck slightly bowed. The note: '他不是疲惫，他是被掏空 / he isn't tired, he's been hollowed out.'
> Emotional state - the failure-mode block now explicitly bans 'just tired' performance. Required language: 'the posture of someone who just lost everything.' The final close-up's eye direction is locked too: empty, wet, the kind of eyes someone has right after a death - not melancholy, not weary, but freshly [hollowed]."

**[ON-SCREEN, shotlist PROMPT 21A block - frame 1:30:31]**:
> "PROMPT 21A — Push-in MED->CU on Roko at the door + super low [CU] on his boots stepping in
> ACTION: Camera planted close to the front door inside the apartment, framed medium on the door from a short throw. Slow push-in begin[s as he] turns, door swings inward — cold hazy backlight from the [public] corridor outside silhouettes Roko in the doorway. He doesn't [see us] yet — he stops at the threshold and looks into the dark apar[tment], mysterious, weighing it. Push continues into a close-up on h[is face]. Cut to a super low angle close-up on his boots — this is wh[ere he] finally steps in. Heel touches hardwood, the board takes his [weight], the door eases shut behind him."

**[ON-SCREEN, shotlist PROMPT 21D block, bilingual - frame 1:30:57]** (header right rail: "15S · 21:9 · SEEDANCE 2.0"):
> "@image1 是 Roko：黑色长发凌乱，小胡子，鼻梁横贴一条红色绷带。@image2 是这间老公寓的两视图参考——浅黄色复古冰箱位于画面右侧厨房一端，冰箱门朝向房间，门上贴有拍立得照片和磁铁。@image3 是 Lulu 与 Roko 的拍立得照片：横向构图，二人在床上，Lulu 穿浅蓝色衬衫亲吻 Roko 脸颊，Roko 穿红色 T 恤大笑，鼻梁红绷带清晰可见，白色底部上手写 'NOV 14'。
> 镜头一（0-7秒）：50mm 镜头，机位静止于厨房一侧，对准 Roko @image1 站在浅黄色冰箱前的中景，机位略高于他的胸口，从他左侧斜 30° 角拍摄。Roko 站在冰箱前，距离冰箱约 60 厘米。冰箱内部没有打开。冰箱门表面密集贴着小磁铁、几张拍立得（包括底部那张 NOV 14 拍立得 @image3）、一张褪色蓝色便签。便签上是 Lulu 的连笔字：'Food in the fridge <3'. Roko 的目光锁定在便签上。他的右手缓慢从身侧抬起，手指接近便签——但停在距离纸面约 3 厘米处。手指悬停，微微颤抖一下。他没有触碰。喉结上[下滚动]..."

**[ON-SCREEN, shotlist failure-mode / negative block, Chinese - frame 1:30:20]** (PROMPT 21C tail):
> "...全静止的过渡时刻。整个镜头中绝对没有任何台灯被打开——没有暖光，没有实用灯光源。客厅必须保持冷暗状态，只有窗外冷蓝月光作为光源。Roko 在窗前的剪影必须真正逆光——禁止填充光'补救'他的脸，他的脸在窗前阶段大部分必须在阴影中。最后的推进特写中他的脸必须保留一半在阴影里——禁止让他的脸完全被照亮。最终特写中 Roko 的眼神必须传达深度的心碎——空洞、湿润、未落的泪水。禁止'只是疲倦'的眼神、禁止任何戏剧化的眼泪或表情。镜头从头到尾不见 Roko 的正面——他始终背对或侧背对摄像机，最终是过肩 / 侧脸构图，不是他直视镜头。15秒。21:9。"

**[ON-SCREEN, shotlist scene header - frame 1:30:31 right rail]**: "ROKO RETURNS HOME ALONE · SILENCE · THE PHOTO[...]"
**[ON-SCREEN, document title - frame 1:30:05]**: "HELL GRIND — Shotlist / Scene 21 & 23 — Old Apartment, Night · ... — Assembling Scene 21 flashback"

## Techniques & pro tips (the replicable craft - how AND why)

1. **Edit-in-the-loop prompting, not blind batch.** Every regeneration is triggered by a *specific defect seen in the Resolve cut* (room revealed too early, walk too long, camera glide vs pan, walks through couch, speed ramp). The timeline is the judge; the prompt is the fix. [throughout]
2. **Use Claude as the cinematographer/shotlist author.** He describes the *intent* in plain English ("wide establishing, pan left to follow, then slow push-in on his face") and Claude expands it into a precise, bilingual, parameterized Seedance prompt with LENS/MOVEMENT/DURATION and a negative block. [1:24:42, 1:29:42]
3. **Feed emotion as model context, not just blocking.** Explicit insight [1:29:57-1:30:05]: "let's describe his emotions to give Seedance more context... he's very upset and heartbroken." Claude escalates it to physical, anti-cliche language ("slower than tired... dragged forward by grief," "hollowed out," banning "just tired") - emotional adjectives change the *performance and pacing* Seedance renders, not just the look. [1:30:34-1:30:46]
4. **Write to defeat the model's auto-edit instinct.** The artifact states the goal of a beat-less continuous description is to "stop Seedance from inserting transitions where there shouldn't be any." [1:23:48] Pro lesson: Seedance 2.0 will invent cuts/transitions if your prompt has implied beats; keep it one continuous motion when you want one continuous shot.
5. **Hard negative/lighting lock block.** The Chinese tail is an explicit ban list: no practical/table lamps, keep room cold-dark, true backlight silhouette, no fill light "rescuing" the face, keep half the face in shadow even on the push-in, eyes empty/wet not "just tired," never show the front of the face (always back/over-shoulder/profile). This is how you get consistent moody horror across a 4-video batch. [1:30:20]
6. **Multi-image reference contract.** Each @image token is *defined in-prompt* (image1 = Roko's look incl. red nose bandage; image2 = the apartment two-view layout reference incl. fridge position; image3 = the Lulu+Roko Polaroid with handwritten "NOV 14"). Defining what each reference IS keeps identity + set geometry consistent. [21D prompt]
7. **Drop unneeded references.** When the shot only needs two of three images, omit the third (Polaroid) so it doesn't pollute the frame. [1:26:18]
8. **Batch from one reference panel for angle consistency.** He pulled the start frame from "the top panel of our reference sheet," which is why "all four videos" share the same angle - intentional consistency, then he varies on motion. [1:26:29]
9. **L-cut for cinema feel.** Cut picture at the door-close but let the audio lead/lag across the cut so it reads as edited film, not stitched AI clips. [1:22:40]
10. **Trim to the usable seconds.** A 15s generation rarely uses all 15s; he keeps "only the first 4-5 seconds" of the walk. Generate long, cut short. [1:21:55]
11. **Resolve AI audio tools available** (AI Voice Isolation, AI Dialogue Leveler, AI Music Remixer, AI Music Editor) sit in the Audio inspector for cleaning the diegetic/score mix.

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Geometry violation:** Roko walks *through the couch* - immediate reject, "we cannot have." Set layout must be respected; reference-sheet (@image2 two-view) exists to prevent this. [1:28:12]
- **Camera-intent mismatch:** asked for a *static pan that just rotates*; Seedance gave a *gliding/tracking* camera "alongside him." Distinguish "pan" (rotate in place) from "track/glide" explicitly or the model picks the wrong one. [1:27:09-1:27:20]
- **Speed ramp / inconsistent pace:** clip starts slow then "boom, he's speeding... on a mission." The fix was to put "he walks slower" + heavy emotional context into the prompt. Pace drift is a common Seedance artifact. [1:29:02]
- **Cut discontinuity from camera-distance jump:** close behind him then "way too far out" = rough cut; solution is to re-place the camera (near the fridge) so the framing matches across shots. [1:29:24]
- **Revealing set elements too early / wrong set:** "the room itself is wrong, the mirror or window shouldn't be here" + "room revealed too early." Sometimes the cheaper fix is editorial (cut before the reveal) rather than re-rolling. [1:21:05, 1:23:31]
- **Generation can silently stop:** "It stopped generating" - re-fire with the fresh prompt; don't assume it finished. [1:26:07]
- **Too-long / too-awkward takes:** "too awkward and too long," "this is probably too slow," "happened too fast" - lots of takes are rejected on *timing*, which is why he iterates in batches.
- Implied: expect to **"iterate and do a couple more batches"** - he says so explicitly. [1:28:30] AI film = many credit-burning batches per shot.

## Numbers

- **4 videos per batch** (every generate). [1:26:29]
- **15s** clip duration; 21A budgeted as **6s + 9s** two-beat. [ON-SCREEN]
- **2016x864 / 1080p** output. [ON-SCREEN]
- **21:9** aspect. [ON-SCREEN]
- **Up to 3 reference images** (@image1/2/3). [ON-SCREEN]
- Lenses cited: **50mm, 35mm, 28mm**; push-in **50mm -> 35mm**. [ON-SCREEN]
- Camera-position move quantified: **back wall (28mm wide) -> 2 meters from the hallway opening (35mm med wide)**. [ON-SCREEN]
- Multiple takes downloaded and named: **21B-1, 21 V2, 21C**. [SPOKEN]
- DaVinci timeline tracks: **2 video, 3 audio**. [ON-SCREEN]
- No explicit credit/cost figure stated in this window (episode title flags "Credit Burn" but a per-clip number is not spoken here).

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

- **Model:** use `seedance_2_0` (CLI `higgsfield generate create seedance_2_0` or MCP `generate_video`). Set **aspect_ratio 21:9**, **duration up to 15**, quality 1080p (2016x864). Generate 4 per batch where the API/MCP allows variants, otherwise fire 4 jobs with the same start frame for angle consistency.
- **Reference contract:** pass up to **3 reference images** and, inside the prompt, *define each @image token* (subject look, set layout two-view, prop/Polaroid). For our skill this means: still-generate (GPT Image 2 / Nano Banana) a clean two-view set reference and a subject reference FIRST, then I2V with those as `--image` references. Omit references the shot doesn't need.
- **Prompt structure to copy from HELL GRIND:** (1) per-@image definitions, (2) **镜头/SHOT beats with explicit second ranges (0-7s)**, lens (50mm), camera height/angle (30 deg from left, slightly above chest), distance (60 cm from fridge), (3) a **hard negative/lighting-lock block** (no practical lamps, true backlight, half-face in shadow, never show the front of the face, no "just tired" eyes), (4) an **emotion-as-context paragraph** in performance terms ("dragged forward by grief," "hollowed out"), (5) end with the technical footer "15s. 21:9." This maps onto our existing 7-part still framework + timestamped-beat motion framework - extend our playbook with the *negative-lock* and *emotion-context* blocks, which we currently underweight.
- **Anti-auto-transition trick:** when we want ONE continuous shot, write the description as one unbroken slow movement with NO beat list, and state the intent to suppress model-inserted cuts. When we want multiple cuts, give explicit beats (this is the inverse of our current "always break into 4-6 beats" default - the right choice is shot-dependent).
- **Use Claude (Opus-class) as the shotlist author** behind our skill: feed it the defect observed in the cut + the new intent, have it emit the full Seedance prompt + metadata block. We can wire this as the prompt-generation step before `generate_video`.
- **Editorial discipline:** plan to generate long (15s) and trim to the usable 4-5s; budget multiple batches per shot; use L-cuts; respect set geometry via the layout reference image. Track takes by shot ID (21B-1, 21C) like he does.
- **NLE:** DaVinci Resolve Studio 20 for assembly; its AI audio tools (Voice Isolation, Dialogue Leveler, Music Editor) handle the diegetic-vs-score mix our CLAUDE.md already insists on ("NO MUSIC... native diegetic sound only," score laid in post).

## Notes / legibility caveats
- focus1 pass actually rendered 1:24:00-1:24:55 (script rounded the requested 5040-5095s range); it still captured the full Claude prompt being typed, so no re-grab needed.
- Some shotlist edges are cut off by the frame (text runs past the right margin); bracketed words above are confident reconstructions from context and are marked where uncertain.
- The artifact is bilingual by design: English = director's rationale, Simplified Chinese = the actual render prompt fed to Seedance. Both transcribed verbatim above.
