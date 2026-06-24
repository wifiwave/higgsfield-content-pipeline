# -scKERL7PK0__w09 - Day 2: Scrapping Scenes & Credit Burn (pt2) (1:09:10-1:20:20)

Window covers the creator (channel "adilinthewild") directing Scene 21 of an AI feature film ("HELL GRIND"), iterating a single shot of the character **Roko** walking into an apartment. The workflow is a tight loop: **write/edit the shot prompt in Claude (an artifact "shotlist" that outputs both an English director's sheet AND a Chinese-language Seedance prompt) -> paste into Higgsfield -> generate with Seedance 2.0 -> review the grid -> diagnose what broke -> go back to Claude and refine.** This is a "scrapping scenes / credit burn" segment: most generations fail and get tossed.

## What happens (chronological, timestamped)

- **[1:09:11-1:09:18]** Creator makes a "director's call": try a shot where Roko does NOT turn on the lamp (overriding what was in the earlier prompt). Slow music, wants to "really feel this moment." (Spoken over a studio B-roll cutaway of the creator, frame 1:09:10.)
- **[1:09:40-1:09:59]** Continuity reasoning: the previous shot had the camera FACING Roko, so for continuity the new shot's camera "should be positioned behind him so we don't have the two shots clashing with each other." (Pro continuity logic, spoken.)
- **[1:10:01-1:10:31]** He dictates the edit to Claude: "So in Claude, for prompt **21B**... I want a shot **behind Roco** as he is entering the room. The camera follows him... in the first shot, and then the second shot can stay the same, and he doesn't turn on the lamp." On-screen: Claude composer reads **"For prompt 21 b, I"** with model selector **"Opus 4.7"** (frame 1:10:04).
- **[1:10:42-1:11:16]** Higgsfield shows a **new reference tag**. He narrates the reference slots: **"image one is Roco. Image two is the location. What's image three?"** -> realizes **image three is the Polaroid / photo wall**. Notes a downside: when the prompt is pasted, the handles need to already exist.
- **[1:11:16-1:11:27]** PRO TIP: **"before pasting in the prompt, I'm going to upload the picture of the photo wall... that way when I paste in the prompt, the handle gets tagged in automatically."** (Upload references FIRST so the @image handles auto-bind on paste.)
- **[1:11:32-1:11:44]** First generation comes back. One result "lost" (failed) but he KEEPS the failed cell: **"I like to have one row per badge. If I delete this, it's going to throw me off for the next generations."** (Workflow / organization tip.)
- **[1:11:48-1:12:27]** Reviews output: Roko isn't walking in from the right side, he's already deep in the room, the photo wall is wrong. **"Oh, that's terrible... they're probably all going to be the same."** Diagnoses two issues: (1) not entering from the hallway, (2) photo wall broken.
- **[1:12:29-1:13:17]** Decides to simplify to **"one continuous shot of him just walking in."** Re-dictates to Claude (prompt 21B): "one continuous shot, camera follows him from behind as he walks in. In the current version he is not walking in from the right place. Maybe I'll upload the location one more time." On-screen Claude artifact (frame 1:12:58) shows the failure-mode reasoning block: *"The lamp is gone from this prompt entirely. The failure-mode block in Chinese explicitly bans any lamp turn-on, any warm light source, and any 'warm memory glow' - and locks the cool-light-over-Polaroids effect as the emotional engine: warm photos in cold present-tense light read as estrangement, not nostalgia."*
- **[1:13:26-1:14:21]** Spatial problem-solving: he tells Claude exactly where the hallway is in the reference image: **"It's a hallway. The hallway is in the top right corner of the top panel. Describe it in detail."** Prompt: walking into the room from that place, camera follows from behind, very dark. Claude responds by adding a **"spatial layout block"** that describes room layout + desired camera position. (On-screen Claude artifact, frame 1:13:38, shows the HELL GRIND Shotlist with "Scene 21 - INT. OLD APARTMENT - NIGHT.")
- **[1:14:32-1:14:56]** He misreads the new prompt as splitting into "five shots" (Roko walks to hallway, drifts left, etc.) then realizes it's **one continuous shot described in phases** (beats), not 5 separate cuts. Decides "that'll do" and copies it in.
- **[1:14:59-1:15:12]** Generates ONE batch only: **"I'm only doing one batch here. We're trying to nail the camera positioning. You can usually tell if it's off with just a couple generations and then you have to tweak your prompt."** (Credit-saving discipline.)
- **[1:15:13-1:16:01]** While waiting, reads YouTube comments (on-screen, frames 1:15:32 / 1:17:27). Key budget exchange: a commenter computes **10 million credits = ~$600,000** ("almost half a million dollars in credits to make an 80 minute film"). Creator confirms: 14-day deadline came from a team idea to make a full feature film and go to **Cannes**; **15 people** on this project, vs. normal AI-production teams of **3-4 people max**.
- **[1:16:45-1:16:51]** Reviews new generation: **"I think it is working. He's in the right place. The spatial layout block definitely worked."**
- **[1:16:56-1:17:24]** New problem: a hard CUT appears in the middle of the "continuous" shot. Diagnoses root cause: **the prompt splits the shot into sub-shots ("first 3 seconds... next 3 seconds... next 3 seconds"), and that per-second beat structure is what forced Seedance to cut.** (Frame 1:17:10 shows the full PROMPT 21B artifact with the Chinese Seedance prompt panel.)
- **[1:17:45-1:18:14]** Goes back to Claude: selects the per-second beats and says **"defining what happens at each second is forcing seedance to do cuts. Just define it as one continuous shot."** (On-screen composer, frame 1:18:06, verbatim: "defining what happens at each second is forcing seedance to do cuts. Just define as one continous shot".) Claude fixes the prompt. Re-runs.
- **[1:18:30-1:18:44]** Notes a SECOND problem: **"aside from the cuts... he's walking too fast. It doesn't match our mood or our music."**
- **[1:18:48-1:19:22]** Reviews the re-run grid: most clips unusable, **"still doing that cut thing,"** the "closest one" has the room break completely.
- **[1:19:22-1:20:09]** Final refinement to Claude: **"it needs to be one continuous shot. Don't split it or define different beats. I think that's what's confusing seedance. Also he is walking very slowly... we only see the full room reveal at the very end."** Claude updates: now described as **"one continuous motion."** Window ends with the updated prompt ready and "yeah, here's slow down too."

## Tools / models / features used

- **Claude (Anthropic), model "Opus 4.7"** - the prompt-writing brain. Runs as an **Artifact** titled **"HELL GRIND - Shotlist"** that renders a structured director's shot sheet (left = English narrative beats / "The shot" / failure-mode reasoning; center = formatted shot card with PLAN/SHOTS/LENS/MOVEMENT/DURATION/ACTION; right = the actual **Chinese-language Seedance prompt** to paste). [1:10:04, 1:12:58, 1:13:38, 1:15:13-1:18:06]
- **Higgsfield** web app - generation grid + asset detail panel. [1:10:42, 1:11:11, 1:18:33, 1:19:13]
- **Seedance 2.0** (labeled **"Seedance 2"** / **"Seedance 2.0"** in the Higgsfield UI) - the video model. [detail panel 1:17:53; artifact header "SEEDANCE 2.0"]
- **Reference / @image handles** - multi-image conditioning: **@image1 = Roko (character)**, **@image2 = the location/apartment**, **@image3 = the Polaroid photo wall**. [1:10:42-1:11:16, panel 1:17:53 shows 3 reference thumbnails]
- **"Recreate" / "Publish" / "Video edit" / "Download"** action buttons in the Higgsfield asset detail panel. [1:11:11, 1:17:53]

## Exact settings & parameters

From the Higgsfield asset **detail panel** (frame 1:17:53) - INFORMATION section:
- **Feature: Seedance 2**
- **Quality: 1080p**
- **Size: 2016x864** (this is a ~2.33:1 / 21:9 cinematic widescreen aspect, NOT 9:16)
- PROMPT block shows **3 reference image thumbnails** (Roko / location / photo wall) with "See all" and a "Copy" button.

From the Claude shot-card artifact **PROMPT 21B** (frames 1:13:38, 1:17:10):
- **PLAN: TRACKING OTS** (over-the-shoulder)
- **SHOTS: 21.3 (single continuous)**
- **LENS: 35mm**
- **MOVEMENT: Tracking dolly behind subject**
- **DURATION: 15s**
- Header right side reads **"15S - 21.3 - SEEDANCE 2.0"**

From the Claude shot-card artifact **PROMPT 21C** ("The fridge note + Polaroid pull", frames 1:18, 1:49 ov / 1:11:51 ov):
- **PLAN: MED -> MACRO INSERT**
- **SHOTS: 21.5 -> 21.6**
- **LENS: 50mm -> 100mm macro**
- **MOVEMENT: Static -> Static**
- **DURATION: 15s (7s + 8s)**

Claude composer setting: **model = Opus 4.7**, footer "Claude is AI and can make mistakes. Please double-check responses." [every Claude frame]

Generation discipline: **"only doing one batch"** per test while dialing in camera position. [1:15:04]

## Verbatim prompts / on-screen text

**[ON-SCREEN, Claude artifact, PROMPT 21B header, 1:13:38 / 1:17:10]**
> PROMPT 21B
> Continuous tracking shot - following Roko in from the hallway
> PLAN: TRACKING OTS
> SHOTS: 21.3 (single continuous)
> LENS: 35mm
> MOVEMENT: Tracking dolly behind subject
> DURATION: 15s

**[ON-SCREEN, Claude artifact, PROMPT 21B - ACTION block, 1:17:10]**
> Single continuous take. The hallway opens into the apartment from the top-right corner of the living room (per @apartment reference). Camera is in the dark hallway behind Roko at shoulder height. He emerges from the hallway corridor and walks slowly down into the living room, the camera dollying behind him the whole way. He passes the kitchenette on his right, drifts past the navy sectional, stops near the photo wall on the left side of the apartment. Very dark - only cool window moonlight from the far left bleeding into the deep space ahead of him. He never turns. The shot ends on his back, still.

**[ON-SCREEN, Claude artifact, "He turns on a lamp" caption under ACTION, 1:13:38]**
> He turns on a lamp. Photos of the four of them hang on the wall.

**[ON-SCREEN, Claude left-pane "The shot" beat list, 1:17:36 - the per-second beats that CAUSED the cuts]**
> - 0-3s: Camera deep in the hallway behind Roko at shoulder height, OTS framing. Near-total black - only his silhouette edge readable from the dim cool spill ahead. Footsteps echoing on hardwood.
> - 3-6s: Roko walks out of the hallway opening into the living room from the top-right. Camera follows through the threshold. As he crosses out, cool window moonlight starts bleeding into the frame from the left, and the room begins to read.
> - 6-10s: He drifts left through the living room - fridge passes briefly on the right, sofa armrest with the purple throw flashes lower-right, the long cool shadow of his body stretches forward across the hardwood.
> - 10-13s: He stops near the left wall (between the windows and the photo wall). Camera stops with him. He holds for two seconds.
> - 13-15s: Tiny tilt of the head left - eyeline locks onto the photo wall offscreen. Chest rises once. Hold on his back.

**[ON-SCREEN, Claude left-pane "Failure-mode block locks", 1:17:36]**
> - Hallway position must match the top-right corner per @apartment - explicit ban on entering from any other direction
> - Single continuous take - no cuts, no jumps,

**[ON-SCREEN, Claude artifact narrative, 1:12:58 / 1:18 ov]**
> The lamp is gone from this prompt entirely. The failure-mode block in Chinese explicitly bans any lamp turn-on, any warm light source, and any "warm memory glow" - and locks the cool-light-over-Polaroids effect as the emotional engine: warm photos in cold present-tense light read as estrangement, not nostalgia. That contrast carries the whole scene.

**[ON-SCREEN, Claude artifact, PROMPT 21C, frame 1:18 ov]**
> PROMPT 21C - The fridge note + Polaroid pull
> PLAN: MED -> MACRO INSERT | SHOTS: 21.5 -> 21.6 | LENS: 50mm -> 100mm macro | MOVEMENT: Static -> Static | DURATION: 15s (7s + 8s)
> ACTION: Roko stands at the fridge. He sees Lulu's sticky note: "Fo[od] <3". His hand hovers but doesn't touch. Macro insert on [the] NOV 14 Polaroid below it. His hand enters frame, plucks [it]...
> He finds a note on the fridge that Lulu once wrote: "Food..." A photo of the two of them hangs there too. He takes it.

**[ON-SCREEN, Claude composer typed prompts]**
- 1:10:04: "For prompt 21 b, I"
- 1:13:11 (frame 1:24 ov): "for prompt 21B, i want just 1 continuous shot, camera follows him from behind as he walk in. In the current version, he is not walking in from the right place. The hallway is in the top right corner of the top panel. Describe"
- 1:18:06: "defining what happens at each second is forcing seedance to do cuts. Just define as one continous shot"

**[ON-SCREEN, Claude artifact header, 1:13:38]**
> HELL GRIND - Shotlist
> Scene 21 & 22 - Old Apartment, Night (preview) - backtracking Scene 22 flashback

**[ON-SCREEN, the Chinese Seedance prompt panel, right pane, 1:17:10]** Right pane is a long Chinese-language prompt referencing `@image1` (Roko: black curly hair, mustache, small build), `@image2` (the apartment/location reference), broken into timed paragraphs (第0-3秒 / 第3-6秒 etc.), ending with English camera-craft tags including **"8K IMAX"**, **"35mm"**, **"3D"**, and cinematographer reference **"Emmanuel Lubezki"**. (Chinese body not transcribed verbatim - it mirrors the English beats.)

**[ON-SCREEN, YouTube comments, 1:15:32 / 1:17:27]**
- @VistaLargaGames: "Unlimited credits is the only factor here"
- @TitanUpCEO: "The person on staff who recommended teaching us exactly how to use Higgsfield deserves a raise. I get so discouraged with it and was thinking about canceling until I figured things out bc I was tired of burning through credits. Keep doing this please."
- @giacomomineo73: "I am not questioning the budget (10 million credits, it is still 600 thousand dollars) because for a full VFX film like this one, it is incredibly low, but why make it in 14 days? That is nut..."
- @wejibone3976: "Wow, almost half a million dollars in credits to make a 80 minute film"
- @USBEN.: "Its very good you talked about credits spent before and included a tracking in this series."

## Techniques & pro tips

- **Continuity by camera-axis reasoning:** if the previous shot faced the subject, put the next shot BEHIND the subject so the two angles don't clash. Think in terms of the cut before you prompt. [1:09:51-1:09:59]
- **Upload reference images BEFORE pasting the prompt** so the `@image` handles already exist and auto-bind when the prompt text is pasted in. Pasting a prompt that references handles that don't yet exist breaks the tagging. [1:11:16-1:11:27]
- **Tell the model WHERE things are spatially** in the reference image, in plain coordinates: "the hallway is in the top-right corner of the top panel." This produced Claude's **"spatial layout block"** which fixed Roko entering from the wrong side. Naming a region of the reference image is more reliable than abstract direction words. [1:13:41-1:14:32, confirmed working 1:16:49]
- **For a CONTINUOUS shot, do NOT write per-second beats.** Per-second / "first 3 seconds... next 3 seconds" structure makes Seedance insert hard CUTS. Describe it as "one continuous shot / one continuous motion," never as discrete timed sub-shots. This is the single biggest craft lesson of the window. [1:17:01-1:17:17, 1:18:01-1:18:14, 1:19:26-1:20:14]
- **The Chinese-language failure-mode block:** Claude bakes an explicit BAN list into the Seedance prompt (no lamp, no warm light, no "warm memory glow") to lock the emotional read (cold light over warm Polaroids = estrangement). Negative-constraint blocks are part of the prompt, not an afterthought. [1:12:58 narrative]
- **Test with ONE batch when dialing camera position.** You can tell within a couple of generations if the camera is off, then tweak - no need to burn a full batch on an unproven prompt. [1:15:04-1:15:12]
- **Keep failed cells in the grid** ("one row per badge") so the layout stays aligned for subsequent generations; deleting a failed cell shifts everything and confuses tracking. [1:11:34-1:11:44]
- **Pacing is a promptable axis:** "he's walking too fast, doesn't match the mood/music" -> explicitly prompt "he is walking very slowly" and "we only see the full room reveal at the very end." Match motion speed to the music bed. [1:18:30-1:18:44, 1:19:53-1:20:09]
- **Shot-card formatting (PLAN / SHOTS / LENS / MOVEMENT / DURATION / ACTION)** as a reusable template per shot, with lens transitions written as "50mm -> 100mm macro" and duration as a sum "15s (7s + 8s)" for two-beat inserts. [21B and 21C cards]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Per-second beat lists silently force cuts in Seedance** even when you want one continuous take. Multiple full batches were scrapped before he traced the cuts to the beat structure. [1:16:56-1:19:16]
- **Subject enters from the wrong side / is "already deep in the room"** when the prompt doesn't pin the entry point to a specific region of the reference image. [1:11:48-1:12:27]
- **The room/environment "broke completely"** in the closest near-miss take - background geometry degrades when the prompt is over-stuffed. [1:19:16-1:19:22]
- **Walking too fast** breaks the emotional pacing against a slow music bed; motion speed must be explicitly prompted. [1:18:34]
- **Pasting a prompt before its reference handles exist** mis-tags the images. [1:11:16]
- **"Restricted content detected" / "Credits refunded"** flag appears on at least one cell in the grid (frame 1:18:33 ov), i.e., Seedance content-filter rejections happen mid-batch (credits are refunded on those).
- **Heavy credit burn is the headline failure mode of the whole day** - this is literally the "Credit Burn (pt2)" segment; most generations are tossed.

## Numbers

- **Total project budget cited: 10 million credits ~= $600,000** (commenter math, creator does not dispute). [1:15:54-1:16:00, frame 1:15:32]
- **"Almost half a million dollars in credits to make an 80 minute film"** (commenter). [frame 1:15:32]
- **Film length referenced: 80 minutes** (full feature). [comment]
- **Production deadline: 14 days**, to take the film to **Cannes**. [1:15:58-1:16:22]
- **Team size: 15 people** on this film, vs. typical AI-production teams of **3-4 people max**. [1:16:25-1:16:36]
- **Shot duration: 15s** (Seedance 2.0 clips for 21B; 21C is 15s split 7s + 8s). [21B/21C cards]
- **Output spec: 1080p, 2016x864 px** (~21:9). [detail panel 1:17:53]
- **Lens: 35mm** (21B); **50mm -> 100mm macro** (21C). [shot cards]
- Generation batches scrapped this window: at least **3-4 full re-runs** of shot 21B before getting "the closest one." [1:11:34 through 1:19:22]

## Replication notes (how WE reproduce this at equal or higher level)

- **Two-stage brain:** use Claude (here Opus 4.7; we run Opus 4.8) as the prompt engine that emits a structured shot card (PLAN/SHOTS/LENS/MOVEMENT/DURATION/ACTION) PLUS the final model-ready prompt. Keep an explicit **failure-mode / negative-constraint block** in every prompt. Mirror this in our `playbook/PROMPTING-PLAYBOOK.md` 7-part framework, adding a "spatial layout block" when an entry point or camera position matters.
- **Continuous-shot rule (must encode in our skill):** NEVER timestamp per-second beats when the goal is a single continuous take - that forces cuts in Seedance. Write "one continuous motion." Reserve timestamped micro-beats (our CLAUDE.md motion-prompt convention) ONLY for intentionally multi-shot sequences. This is a direct correction to apply when the user wants a single oner.
- **Reference handles via MCP:** upload all references first, then build the prompt around them. With the Higgsfield MCP: `media_upload_widget` / `media_import_url` to register each reference, capture the returned `media_id`, then pass them in `params.medias[]` to `generate_video` so the equivalent of @image1/@image2/@image3 binds cleanly. Never paste a prompt referencing handles that aren't uploaded.
- **Settings to match this look:** `seedance_2_0`, duration 15s, **2016x864 / ~21:9 cinematic widescreen at 1080p** (not 9:16) for the film aesthetic; lens 35mm tracking-OTS for "follow from behind." Add cinematographer reference tags ("Emmanuel Lubezki", "8K IMAX", "3D") as quality anchors as the creator does.
- **Credit discipline:** generate ONE batch to validate camera/position before committing a full batch; check `balance` (Higgsfield MCP) before big runs; expect content-filter refunds on flagged cells. Our CLAUDE.md already warns at batch cost - extend it to "single-clip probe first when nailing camera blocking."
- **Pacing:** expose motion-speed as an explicit prompt knob ("walks very slowly," "full room reveal only at the very end") and match it to the music bed length.
