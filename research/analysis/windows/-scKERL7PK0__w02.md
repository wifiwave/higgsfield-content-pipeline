# -scKERL7PK0__w02 - Collaboration Workflow for 15 People (05:27-09:44)

Window covers two distinct lessons: (A) how the team uses **Claude (Opus 4.7)** as a "prompt-engineer / art-director" to turn a plain-language location request into an exhaustive image-generation prompt, with the **city plate uploaded into Claude (not the image generator)** to dodge Nano Pro's spatial-awareness failure; and (B) a full walkthrough of Higgsfield's **Collab** feature for a 15-person film team (project creation, sharing/permissions, asset+prompt+tool provenance, comments, and an in-app video call).

## What happens (chronological, timestamped)

- **[05:27-05:35]** Narrator explains the apartment scene must be in the same city the characters live in. They have a "location sheet" (a city street reference image) for it. He downloads it and names it **"city location."** [05:32-05:37]
- **[05:37-05:42]** In **Claude** ("clot" = mishear of "Claude"), he drops in the city image and starts writing a detailed description of the apartment he wants. The Claude side panel shows a structured "asset list" project document (Characters / Locations / Props / Style block) already pinned. Model selector reads **"Opus 4.7."**
- **[05:42-07:06]** He types the apartment spec into Claude as a run-on natural-language request (visible verbatim, see below): same city visible from window, wide living room with a centered couch, posters on the wall, two windows on the left side / right side a hallway to the entrance, along the hallway two doors on the left and three on the right, and a small kitchen on the right.
- **[07:06-07:11]** Calls it "an oddly detailed description" - clarifies **this level of detail came from the directors**, who had a specific look in mind. "So we're going to go with that."
- **[07:11-07:21]** PRO TIP / branch: "if you don't have a specific image in mind, I recommend using **Soul Cinema**. You could just type in something like 'an old apartment' and then just **batch a ton of images and pick the ones you like**." But with demanding directors they must hit the exact spec.
- **[07:23-07:37]** KEY TECHNIQUE: "The reason I uploaded the city here [into Claude] and not in the image generator is because **Nano Pro has a pretty hard time with spatial awareness.** If you upload any images of locations, it tries to fit them in the image. So we probably end up having a room outdoors." (i.e., upload the reference to the text model for reasoning, not to the image model where it would be composited literally.)
- **[07:39-07:45]** Claude returns a **4-view reference sheet** prompt by default. He doesn't want that yet, so he tells Claude "**I just need a one view image**" (this exact text is visible being typed at [07:45], frame focus2 t=07:50).
- **[07:45-08:00]** Claude regenerates a **single, very detailed prompt**: layout (where everything is placed exactly), lighting, what the city outside looks like, and the **style from the style prefix.** The full structured prompt is on screen (VIEW 01 / LAYOUT / LIGHTING / CITY OUT THE WINDOWS / STYLE - transcribed verbatim below).
- **[08:00-08:04]** "I'm going to copy this prompt." (copies Claude's output to paste into Higgsfield.)
- **[08:04-08:12]** Pivots to teach the **Collab feature** ("a lot of you don't know about it yet").
- **[08:09-08:25]** In **Collab**, clicks **New project**, names it **"Scenes 21&23"** (typed live; the create modal shows Private/Public toggle, defaults Private). "That way I stay organized and I can keep all my scenes separately in different projects."
- **[08:28-08:35]** "Now I have access to all **the best image models and video models all in one place.**" A bottom toolbar/model picker is shown listing models: **Minimax Hailuo, Kling, OpenAI Sora 2, Google Veo, Higgsfield, Wan (2.x), Seedance, Grok Imagine, Hunyuan** (model-select dropdown, frame ov t=08:32). Bottom bar shows **Seedance 2.0 | 21:9 | 1080p | 10s | 4:4 | On**.
- **[08:35-08:44]** "Watch this." Clicks **Share** -> makes the project **public**. Share modal "Share Scenes 21&23": **Invite by email**, toggle **Viewer / Invite**, **Copy Link** (link shown: `https://higgsfield.ai/s/t30pDiy5Wvo`).
- **[08:41-08:52]** Walks the **Permissions** panel: Joining = **Approval required** / **Anyone can join**; Default role = **Viewer** / **+ Collaborator**; Other = **Visible on community** (toggle), **Viewers can send messages** (toggle).
- **[08:55-09:08]** Shows a real shared project they're all working on: **"Hell Grind"** (a.k.a. "HELL GRIND: MOVIE", **22 members, 3 online**). "Some people are working on the chase scene, some people are creating assets, some people are creating the samurai."
- **[09:08-09:21]** KEY ADVANTAGE: sharing the **folder/project** (vs downloading one image and sending it separately) means "I get **all the assets, all the inputs including the prompts, and I even know which tools were used** to create certain images. So if I ever want to go back and tweak them, I have everything I need." (Asset detail panel earlier at [09:13-09:18] shows per-asset metadata: Feature = **Cinema Studio Image**, Camera = **Premium Large Format Digital**, Lens = **70s Cinema Prime**, with **Animate / Open in / References / Download** actions and an **Overview / Color Grading / Upscale / Enhance / Relight / Inpaint / Angles** action bar.)
- **[09:21-09:33]** Can **leave comments** on individual generations OR on the entire project by opening the **chat** (right-side panel).
- **[09:36-09:40]** "And I can even hop on a **video call.** Look at that. What else could you possibly need for teamwork?" (in-app call UI: mic/headphone/camera/hang-up controls, his webcam circle, "HELL GRIND: MOVIE" header).
- **[09:42-09:44]** "Anyways, let's move to the apartment." (transition out of window.)

## Tools / models / features used (exact names)

- **Claude (Opus 4.7)** - used as the prompt engineer / art director. Model label "Opus 4.7" visible in the composer at [05:48], [07:50], etc. (This is the in-video build's model label; treat as on-screen text, not a recommendation.)
- **Higgsfield Collab** - shared multiplayer project workspace (top nav tabs visible: Explore, Image, Video, Audio, **Collab**, Canvas (New), Edit, Character, Marketing Studio (New), Cinema Studio (New), Originals, **MCP**, Apps, Assist, Community).
- **Soul Cinema** - recommended for the "no specific image in mind" path: type a loose prompt ("an old apartment") and batch generate.
- **Nano Pro** (Nano Banana Pro / "Nano Pro") - the image generator they would normally use; called out for poor spatial awareness with uploaded location images.
- **Cinema Studio** - the asset detail panel shows "Cinema Studio Image" as the Feature used to make the samurai reference.
- Collab's in-app **model picker** (one place for all models): **Minimax Hailuo, Kling, OpenAI Sora 2, Google Veo, Higgsfield, Wan, Seedance (2.0), Grok Imagine, Hunyuan.**
- Per-asset edit actions: **Overview, Color Grading (New), Upscale, Enhance, Relight, Inpaint, Angles**, plus **Animate, Open in, References, Download.**
- Collab social features: **Share, Invite by email, Copy Link, Comments, Chat, Video Call.**

## Exact settings & parameters

- Claude model: **Opus 4.7** [05:48, 07:50].
- Collab project name #1: **"Scenes 21&23"** (typed as "Scenes 2..." in the create modal at [08:17]). Create modal visibility default: **Private** (selected, green check); alternative **Public** ("Anyone with the link").
- Collab bottom generation bar (default state shown) [08:32, 09:08]: model **Seedance 2.0**, aspect **21:9**, resolution **1080p**, duration **10s**, batch **4:4**, a toggle **On**, action **GENERATE +75 credits** (yellow button at frame ov t=08:32).
- Share permissions [08:41-08:52]: Joining toggle (**Approval required** | **Anyone can join**); Default role (**Viewer** | **+ Collaborator**); **Visible on community** toggle; **Viewers can send messages** toggle. Roles surface: **Viewer / Invite** tab. Link: `https://higgsfield.ai/s/t30pDiy5Wvo`.
- Hell Grind project: **22 members, 3 online.**
- Samurai asset metadata (Cinema Studio): Feature **Cinema Studio Image**, Camera **Premium Large Format Digital**, Lens **70s Cinema Prime.**
- Claude's first output format: a **4-view reference sheet** (rejected); regenerated to a **single one-view** image prompt.
- The asset-list document target spec (bottom of the pinned doc): **"60:30:10, 24fps, no music, no subtitles"** with the instruction to use **24fps not 60fps.**

## Verbatim prompts / on-screen text

### [ON-SCREEN] The pinned Claude "asset list" / smart-list document (Characters / Locations / Props / Style block)
*(Top of the document, legible at 512px frames ov-04 / ov-11; bottom lines confirmed at 1024px focus1 t=05:46/05:55. Some mid-lines are small; transcribed as accurately as legible, marked [partly illegible] where unsure.)*

> Here's the asset list:
>
> **Characters**
> - **Roku:** lead, late 20s, present-day "after time" state — heavier under the eyes, exhausted, dark wardrobe. Single character sheet (front + ¾ profile).
>
> **Locations**
> - **Old Apartment — present-day night state:** 4-view reference sheet of the same apartment. Lived-in but emptied: couch, kitchen with fridge, hallway with photos on the wall, bedroom door visible. Cold city light through windows in the only light source. No flashback warmth.
>
> **Props (visible on camera)**
> - **Wall photo arrangement:** 3-4 framed photos of the four of them (Roku, Lulu, Bots, Jax) on a section of wall — group shots, candid moments. Reference layout sheet showing approximate frame sizes and positions.
> - **"Food in the fridge - F" note:** handwritten on a small piece of paper or sticky note. Lulu's handwriting. Single isolated reference. Verbatim text: ["Food in the fridge -F" — partly illegible]
> - **Polaroid of Roku + Lulu:** horizontal selfie polaroid - 35cm × 8.5cm[?], the two of them close together — affectionate, exposed. Stuck to the fridge alongside the note.
>
> **Style block** Custom style block uploaded — Ludochi[?] + Deakins, conveys your natural light only, 60:30:10, 24fps, no music, no subtitles. I'll translate it into the Chinese style block verbatim per your spec (24fps not 60fps, etc.).
>
> Generate these in **Nano Banana / Soul / your tool of choice** and upload them back. Name f[iles ...]

*(Note: character/prop proper nouns - Roku, Lulu, Bots, Jax - and "Ludochi" are best-effort reads of small 512px text and may be slightly off. The structure - Characters / Locations / Props / Style block, with a 60:30:10, 24fps, no-music, no-subtitles spec and a "generate in Nano Banana / Soul" instruction - is certain.)*

### [ON-SCREEN] The apartment request the narrator types INTO Claude (verbatim, assembled across frames ov-06 through ov-19, t=05:53-06:54)

> The apartment needs to be in this city (you can see the same buildings from the window). I need a wide living room, with a couch in the center. On the wall there are a bunch of posters. There are 2 windows on the left side, on the right side there's a hallway that leads to the entrance. Along the hallway I want 2 doors on the left, and 3 doors on the right. and there's a small ki[tchen on the right]

### [ON-SCREEN] Follow-up instruction typed into Claude (t=07:45-07:50)

> I just need a [one view image]
*(spoken confirms: "I just need a one view image")*

### [ON-SCREEN] Claude's generated single-view apartment prompt (Opus 4.7 output, FULL, transcribed at 1024px focus2 t=07:43-08:00)

> **[Header]** Prompt — Old Apartment, 1-view production reference sheet
>
> A 1-view architectural reference sheet of a single apartment, laid out in a [?] grid on a clean dark gray background. Each view labeled at the bottom in small white sans-serif: "01 LIVING ROOM (wide)" / "02 HALLWAY (toward entrance)" / "03 KITCHEN" / "04 LIVING ROOM × WINDOW (with city view)". Photographic, 8K, lived-in but tidy, late-night unlit interior — the apartment is dark, the only light source is cold blue-white city light spilling in through windows. Visible city out the windows must match the reference plate: dense Hong Kong / Kowloon-style high-rise apartment blocks, white facades with vertical red painted stripes, a few neon-red Chinese characters glowing on building faces (e.g. 館, scattered red signage), an elevated concrete overpass with handrail at mid-frame height, tangled overhead wires crisscrossing between buildings, a wide street below — but at NIGHT (the day plate becomes night: dark blue sky, building windows lit warm yellow, neon signs glowing red, street lamps on, fewer cars).
>
> **VIEW 01 — Living Room (wide):** horizontal frame, shot from the window side looking inward toward the hallway. Dark wood plank floor. A long mid-century low-back couch upholstered in worn olive-green fabric sits dead center of the room facing camera-left, throw blanket draped over one arm. Behind the couch on the back wall: a dense salon-style cluster of 8-12 framed posters and prints — band posters, art prints, a couple of polaroids and photos pinned in among them, slightly off-grid arrangement, mismatched frames (black, wood, thin gold). Low coffee table in front of the couch with a few magazines, a half-empty glass, a closed laptop. To the left edge of the [frame, two tall vertical windows side by side (floor-to-ceiling, industrial steel-frame, slightly dirty glass) showing the city. To the right edge, the room opens into a hallway. Background dark. Only light: cold blue city light raking in from the left windows across the floor and the front of the couch, leaving the poster wall in deep shadow.]
>
> **[full apartment legible in one frame, horizontal 16:9 frame, eye-level — appears as an aspect/framing line above LAYOUT]**
>
> **LAYOUT (must match exactly):**
> - Center of frame: a long mid-century low-back couch upholstered in worn olive-green fabric, facing camera, a throw blanket draped over one arm, low coffee table in front with a few magazines, a half-empty glass, a closed laptop.
> - Behind the couch on the back wall: a dense salon-style cluster of 10-14 framed posters and prints — band posters, art prints, a couple of polaroids and photos pinned among them, slightly off-grid arrangement, mismatched frames (black, wood, thin gold).
> - LEFT side of the frame: two tall vertical windows side by side, floor-to-ceiling, industrial steel-frame, slightly dirty glass.
> - RIGHT side of the frame: the room opens into a hallway running away from camera. Visible down the hallway: 2 closed doors on the LEFT wall of the hallway (evenly spaced), 3 closed doors on the RIGHT wall of the hallway (evenly spaced), all plain wood with simple metal handles. The hallway terminates in the entrance door at the far end — heavier door with a deadbolt, coat hooks beside it, small console table with keys.
> - ALSO right side, between camera and the hallway: a small open galley kitchen tucked into a nook — single counter run with stainless-steel sink, two-burner gas stove, a small white fridge (magnets, a couple of photos, a handwritten sticky note stuck to the door), open shelving above with mugs and plates, a small two-person table pushed against the side wall with two mismatched chairs, a small window above the sink.
> - Dark wood plank floor throughout. Warm off-white walls, slightly yellowed.
>
> **LIGHTING (critical):**
> - The apartment is UNLIT — no lamps, no overhead lights, no screens on. The only light source in the entire frame is the city outside, spilling cold blue-white light through the two left windows and the small kitchen window. That light rakes across the floor and the front of the couch from camera-left, leaving the poster wall, hallway, and far corners in deep shadow. Faint warm red spill on the window glass and a sliver of left wall from neon signs across the street.
>
> **CITY OUT THE WINDOWS (must match the reference plate, NIGHT version):**
> - Dense Hong Kong / Kowloon-style high-rise apartment blocks directly opposite, white facades with vertical red painted stripes, a few neon-red Chinese characters glowing on the building faces (e.g. 館, scattered red signage), an elevated concrete overpass with handrail visible at mid-frame height, tangled overhead wires crossing between buildings.
> - NIGHT version of the plate: dark blue sky, building windows lit warm yellow at random, glowing red neon signs, street lamps on, very few cars.
>
> **STYLE:**
> - Photographic, lived-in, slightly dusty, scuffed floor, fingerprints on the fridge, faded poster edges. Pore-level material realism.
> - 60:30:10 color: dominant warm muted off-white walls + dark wood floor / secondary cold blue city light / accent red neon spill.
> - No people in frame. [line continues below cut]

### [ON-SCREEN] Other UI text
- Claude composer footer: "Claude is AI and can make mistakes. Please double-check responses." [throughout]
- Collab empty-project state: "**NEW PROJECT IS READY. SHARE & CREATE TOGETHER**" [08:11-08:42]
- Failed generations in Hell Grind grid: "**Failed** — Credits refunded — Please try again, or change your input files or prompt." [08:58-09:03]
- Group: "**HELL GRIND: MOVIE** — 22 members · 3 online — Call" [09:34]

## Techniques & pro tips (the replicable craft - how AND why)

1. **Use an LLM (Claude) as your prompt engineer / art director, not just the image model.** Feed it the directors' plain-language spec plus a reference image, and have it author the exhaustive, structured generation prompt (LAYOUT / LIGHTING / CITY OUT THE WINDOWS / STYLE). The model converts loose intent into pore-level, spatially-exact instructions. [05:37-08:00]
2. **Upload the location/reference plate to the TEXT model, NOT the image generator.** Nano Pro (and similar) have weak spatial reasoning and will try to literally composite an uploaded location into the scene (e.g., "a room outdoors"). Let the text model *read* the plate and *describe* the city as words ("dense Hong Kong / Kowloon-style high-rise... white facades with vertical red stripes... 館 neon"), then feed that DESCRIPTION to the image model. This is the single biggest craft insight in the window. [07:23-07:37]
3. **Maintain a structured "asset list" / smart-list doc** (Characters / Locations / Props / Style block) pinned in Claude so every generation inherits consistent identity, props, and a locked style block ("60:30:10, 24fps, no music, no subtitles"). [05:42, ov-04/11]
4. **Two routes by how locked the look is:** demanding directors with a fixed look -> author an exact spec; no fixed image in mind -> use **Soul Cinema**, prompt loosely ("an old apartment"), **batch many, pick favorites.** [07:11-07:21]
5. **Ask for a single view, not the default 4-view reference sheet,** when you only need one usable still ("I just need a one view image"). [07:39-07:45]
6. **Lock the day/night transform in the prompt:** the prompt explicitly converts the daytime reference plate into a NIGHT version ("the day plate becomes night: dark blue sky, building windows lit warm yellow, neon signs glowing red"). Describe the transform, don't expect the model to infer it. [07:55-08:00]
7. **Motivated single-source lighting for realism:** "The apartment is UNLIT — no lamps, no overhead lights, no screens on. The only light source... is the city outside." One motivated source + deep shadow reads cinematic, not AI-flat. [LIGHTING section]
8. **60:30:10 color discipline:** dominant / secondary / accent color ratio baked into the style block (warm off-white + wood / cold blue city light / red neon accent). [STYLE section]
9. **Collab = single source of truth for a team.** Sharing the project/folder (not individual downloaded files) preserves **assets + inputs + prompts + which tool made each image**, so any teammate can reopen and tweak. Provenance is the point. [09:08-09:21]
10. **Organize by scene-grouped projects** ("Scenes 21&23") to keep a large film's assets separable. [08:13-08:28]
11. **Granular collaboration controls:** approval-required vs open join, default Viewer vs Collaborator, community visibility, and whether viewers can chat - set per project. [08:41-08:52]
12. **In-project comments + chat + video call** keep all coordination inside the workspace next to the assets. [09:21-09:40]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Don't upload a location image into the image generator** - Nano Pro's poor spatial awareness will composite it literally and you "end up having a room outdoors." [07:29-07:37]
- **Don't accept the default 4-view reference sheet** if you only want one still; explicitly request one view. [07:39-07:45]
- **Don't share by downloading-and-sending individual images** - you lose the prompts, inputs, and tool provenance. Share the project. [09:08-09:17]
- Generation **failures happen** even on the platform (Hell Grind grid shows multiple "Failed — Credits refunded" tiles); the fix is "change your input files or prompt." Credits are refunded on failure. [08:58-09:03]
- Implicit: a loose one-line prompt ("an old apartment") is only acceptable when the look isn't locked; demanding directors require the exhaustive spec. [07:11-07:23]

## Numbers

- Claude model label: **Opus 4.7.**
- Color ratio spec: **60:30:10.**
- Frame rate spec: **24fps** (explicitly "24fps not 60fps").
- Couch poster cluster: **8-12** framed (VIEW 01 text) / **10-14** framed (LAYOUT text) posters and prints.
- Hallway doors: **2 on the left, 3 on the right** (matches the typed request).
- Collab default generation bar: **Seedance 2.0, 21:9, 1080p, 10s, batch 4 (4:4), GENERATE +75 credits.**
- Hell Grind project: **22 members, 3 online.**
- Default image-output request: **4-view** reference sheet -> reduced to **1-view.**
- Share link slug: `higgsfield.ai/s/t30pDiy5Wvo`.

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

1. **Two-stage prompting (LLM art-director -> image model).** Mirror the video exactly: have Claude (our default Opus 4.8, higher than the video's 4.7) author the structured still prompt. Maintain a pinned/asset-list doc per project with Characters / Locations / Props / Style block and a locked style block string ("60:30:10, 24fps, no music, no subtitles, [DP] color science"). Our `higgsfield-generate` skill + the 7-part still framework in `CLAUDE.md` already align; add a **"describe the reference plate in words, never upload a location image to the image model"** rule to the IP/prompting playbook.
2. **Reference-as-words pattern.** When a client gives a location photo, run it through a vision pass (Claude reads it) to emit a textual description ("dense Hong Kong / Kowloon high-rise, white facades with vertical red stripes, 館 neon, elevated overpass, tangled wires, NIGHT version"), then pass that *text* to `generate_image`. Do NOT pass the location image as a `medias[]` reference into a spatially-weak model. (Character/face refs are different - those still go in as references via `higgsfield-soul-id`.)
3. **Single-view vs sheet.** Default our location-still generations to a single clean 16:9 (or 9:16 for reels) frame; only request multi-view sheets when we need turnaround consistency for a recurring set.
4. **Day->night and motivated-light transforms** belong in the prompt explicitly (single motivated source + deep shadow + 60:30:10 ratio). Bake these as reusable prompt fragments in `playbook/PROMPTING-PLAYBOOK.md`.
5. **Collab for client/multi-person builds.** Higgsfield MCP exposes `select_workspace` / `list_workspaces` and `show_generations` / `show_medias`; for a 15-person or client-shared engagement, mirror the video's pattern - one project per scene group, share with role controls, rely on Collab preserving prompt+tool provenance so any agent or teammate can reopen and re-tweak. Per-asset edit chain available (Color Grading / Upscale / Enhance / Relight / Inpaint / Angles -> Animate) maps to our MCP tools (`upscale_image`, `outpaint_image`/`reframe`, `remove_background`, `motion_control`, then `generate_video` to animate).
6. **Cinema Studio metadata is queryable** (Feature / Camera "Premium Large Format Digital" / Lens "70s Cinema Prime") - when we want a specific cinematic look, set these via the Cinema/Soul Cinema path, and record them in our render logs for reproducibility.
7. **Failure handling:** expect "Failed — credits refunded"; build retry-on-prompt-change into our render loop (we already warn re: `--wait` timeouts; add the credit-refund-on-fail expectation so we don't double-spend).
