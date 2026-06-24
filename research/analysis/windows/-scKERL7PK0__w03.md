# -scKERL7PK0__w03 - Environment Concept: The Apartment (09:44-13:01)

Window density: high. Source: "How to Make AI Films That Don't Look AI (Full Tutorial)" (id -scKERL7PK0). Creator handle shown on assets: `adilinthewild`. This window is the **environment/location concept loop**: prompt-from-Claude -> paste into Higgsfield -> batch-generate the apartment "location plate" -> critique -> go back to Claude to revise the layout -> re-batch. The location plate is being built as a *reference* that later video shots will inherit lighting and style from.

## What happens (chronological, timestamped)

- **[09:44-09:46]** "Let's move to the apartment. So we're back on our new project." Higgsfield is on a fresh project (the "NEW PROJECT IS READY / SHARE & CREATE TOGETHER" share card with link `https://higgsfield.ai/s/t30pDiySWwo` is visible behind the composer). [ON-SCREEN, focus2 frame_0002]
- **[09:46-09:49]** "I'm going to paste in the prompt that Claude gave us." He pastes the long structured apartment prompt into the Higgsfield image composer. [SPOKEN + ON-SCREEN]
- **[09:49-09:52]** "I'm going to do 21x9 and generate four images." NOTE: the first paste shown is actually at **16:9** in the bar (focus2 frame_0002); he changes aspect to 21:9 for later batches (focus1 frame_0008 confirms 21:9). Batch size is **4/4**. [SPOKEN + ON-SCREEN]
- **[09:52-10:03]** Why the location matters: "Nailing the location is very important because when we generate videos later, most of the lighting and the style is going to come from this reference. So if we mess it up, the video is going to be very sloppy." Core principle of the window. [SPOKEN]
- **[09:54-10:01]** Generation in progress: the grid shows 4 cells reading "Queued" then "Processing" / "Queued" with Cancel buttons (focus2 frame_0008 shows the queue; ov frame_0005 shows "Queued/Queued/Queued/Processing"). [ON-SCREEN]
- **[10:07-10:10]** "All right, we got four images. Let's take a look." Four 21:9 apartment plates render in the grid (ov frame_0005, focus1 frame_0014). [SPOKEN + ON-SCREEN]
- **[10:10-10:19]** Critique of batch 1 in the detail/lightbox view (focus3 frame_0004): "These don't look too bad. So we got everything we asked for. Some big windows, the city in the background, the couch over here, the hallway." Detail panel confirms **Model: Nano Banana Pro, Quality: 4k, Size: 6336x2688**. [SPOKEN + ON-SCREEN]
- **[10:19-10:26]** Problems flagged: "I prefer this to be a full wall... but it messed up the hallway here. So we're going to have to do some more batches." [SPOKEN]
- **[10:26-10:36]** Texture problem named: "the textures on the image look a little plasticky. It's very common for Nana[na] Pro. So we're going to have to fix that with a prompt." (Plastic-look is a known Nano Banana Pro failure mode he fixes via prompt, not a different model.) [SPOKEN]
- **[10:36-10:52]** Layout edits dictated to Claude: move posters to a wall, move the kitchen, "make the windows a little smaller." He switches to the Claude desktop app (Opus 4.7) and types a free-form revision request. [SPOKEN + ON-SCREEN]
- **[10:52-11:54]** The exact revision message typed into Claude is captured letter-by-letter across ov frames 31-52 and reads (assembled): "On the left side of the room there are 2 windows, the front side is a wall covered in posters with a tv on a tv stand, make the couch L shaped, facing the tv. The kitchen should be really small along the wall on the right side. And add light atmospheric haze." [ON-SCREEN, verbatim below]
- **[11:54-12:00]** "This little line in the bottom over here makes a big difference in terms of lighting and textures. You'll see in a second." (Referring to the lighting/atmosphere line he adds to the prompt.) [SPOKEN]
- **[12:00-12:09]** "The keywords I added here for lighting are very important. It's going to help us fight that plasticky look that Nana Banana Pro always gives you. So here's the new prompt. We're going to copy it over, bring it back to Higsfield, and do another batch." Claude's full revised structured prompt is visible (focus1 frame_0003). He copies it back into Higgsfield (focus1 frame_0008, now at 21:9 / 4K / 4-4). [SPOKEN + ON-SCREEN]
- **[12:18-12:29]** Why batch of 4: "The reason I'm doing batches of only four is because with such a detailed prompt, Nana Banana Pro will give you fairly consistent results. So if something is off, the issue is probably in the prompt." [SPOKEN]
- **[12:29-12:35]** Batch-2 critique: "I think we're getting there. We lost the hallway in this one. This one looks pretty good." New batch renders (ov frame_0070/0073 show warmer, more-built-out plates with the poster wall + TV + L-couch). [SPOKEN + ON-SCREEN]
- **[12:35-12:45]** "The image is a little too boring. So maybe let's add some contrast by changing the colors. So maybe make this wall red and the couch blue." [SPOKEN]
- **[12:45-12:53]** "For the vibe of this scene specifically, I want colder tones. So we're going to tweak that as well. But layout-wise, I think it's not bad." [SPOKEN]
- **[12:57-13:01]** "So we're going to go back to Claude and do some more adjustments." (Window ends mid-iteration; loop continues in w04.) [SPOKEN]

## Tools / models / features used (exact names)

- **Higgsfield** image generation composer (web app). Project share card: "NEW PROJECT IS READY. SHARE & CREATE TOGETHER," share link `https://higgsfield.ai/s/t30pDiySWwo`, note "With Auto join, Collaborate, Show on feed, Viewers can send messages." [ON-SCREEN]
- **Nano Banana Pro** - the image model selected in the composer model dropdown (bottom-left chip with a "G" Google glyph: "G Nano Banana Pro"). This is the image generator for the location plate, NOT Seedance/Soul. [ON-SCREEN, focus1 frame_0008 + detail panel]
- **Claude desktop app, model "Opus 4.7"** - used as the prompt engineer / art director. The model selector reads "Opus 4.7" next to the send button; footer reads "Claude is AI and can make mistakes. Please double-check responses." Left rail shows New chat / Projects / Artifacts / Ask your org / Customize / Pinned / Recents; a project named "Higgsfield" is open (bottom-left "Aa Adil  Higgsfield"). [ON-SCREEN, ov frame_0034, focus1 frame_0003] (NOTE: "Opus 4.7" as labeled on screen; this is the in-app version string shown in the video, transcribe as-is.)
- **Higgsfield asset detail panel** features (right-side action stack): **Animate** (yellow primary button -> the image-to-video handoff), **Publish**, **Open in**, **Reference**, **Download**, plus heart/share/more. [ON-SCREEN, focus3 frame_0004]
- **Higgsfield image-edit toolbar** along the bottom of the lightbox: **Overview | Upscale | Enhancer | Relight | Inpaint | Angles**. [ON-SCREEN, ov frame_0008, focus3 frame_0004]
- Detail panel sections: **Details / Comments** tabs; **PROMPT** (with a **Copy** button and a **See all** expander); **INFORMATION** (Model / Quality / Size + **See all**). [ON-SCREEN]

## Exact settings & parameters

From the Higgsfield composer settings bar and the asset INFORMATION panel:

- **Model:** Nano Banana Pro [detail panel + composer chip]
- **Aspect ratio:** first batch shown at **16:9** (focus2 frame_0002 bar reads `16:9`); he states intent "21x9" and the revised batch bar reads **21:9** (focus1 frame_0008). The Claude prompt itself still says "16:9" in its STYLE block (prompt vs. UI mismatch - see Pitfalls). [ON-SCREEN]
- **Quality:** **4K** (composer chip "♡ 4K"; detail panel "Quality 4k"). The first batch detail panel shows the older spec but Quality already = 4k. [ON-SCREEN]
- **Output resolution (rendered):** **6336 x 2688 px** (detail panel "Size 6336x2688") - this is the 21:9-ish 4K output. [ON-SCREEN, focus3 frame_0004]
- **Batch size:** **4** images per generation ("4/4" stepper with - / + in the bar; he explicitly keeps it at 4). [ON-SCREEN + SPOKEN]
- **Generate button** cost badge: the green GENERATE button shows a small credit number; ov frame_0061 reads "GENERATE  10" and ov frame_0001's video-tab generate reads "...640". (Image batch generate badge appears to read ~10 next to a lightning glyph; legibility is low at the small size - see Numbers, flagged uncertain.) [ON-SCREEN, partially legible]
- **References used:** 0 explicit reference images attached to the image generation in this window - the prompt is text-only (the prompt internally says "must match the reference plate," meaning a prior establishing image, but no `Reference` chip is loaded in the composer here). [inferred from ON-SCREEN]
- No seed value is shown or locked in this window.

## Verbatim prompts / on-screen text

### [ON-SCREEN] The Higgsfield image prompt - REVISED version (focus1 frame_0008, the batch he re-fires at 21:9/4K). Transcribed verbatim; only the visible portion (top scrolled off):

> - The apartment is UNLIT — no lamps, no overhead lights, no screens on. The only light source in the entire frame is the city outside, spilling cold blue-white light through the two left windows. That light rakes across the floor and the back of the couch from camera-left, catches in the haze, and leaves the poster wall, the kitchen, and the far corners in deep shadow. Faint warm red spill on the left wall and the edge of the couch from neon signs across the street.
>
> CITY OUT THE WINDOWS (must match the reference plate, NIGHT version):
> - Dense Hong Kong / Kowloon-style high-rise apartment blocks directly opposite, white facades with vertical red painted stripes, a few neon-red Chinese characters glowing on the building faces (e.g. 館, scattered red signage), an elevated concrete overpass with handrail visible at mid-frame height, tangled overhead wires crossing between buildings.
> - NIGHT version of the plate: dark blue sky, building windows lit warm yellow at random, glowing red neon signs, street lamps on, very few cars.
>
> STYLE:
> - Photographic, lived-in, slightly dusty, scuffed floor, fingerprints on the fridge, faded poster edges. Pore-level material realism.
> - 60:30:10 color: dominant warm muted off-white walls + dark wood floor / secondary cold blue city light / accent red neon spill.
> - No people in frame.
> - Physical cine lens, natural look, no fisheye, no barrel distortion, straight architectural lines.
> - 8K detail, 16:9.

### [ON-SCREEN] The Higgsfield image prompt - FIRST version (focus2 frame_0002), differs slightly in the opening paragraph:

> - The apartment is UNLIT — no lamps, no overhead lights, no screens on. The only light source in the entire frame is the city outside, spilling cold blue-white light through the two left windows **and the small kitchen window**. That light rakes across the floor **and the front of the couch** from camera-left, leaving the poster wall, hallway, and far corners in deep shadow. Faint warm red spill on the window glass and a sliver of left wall from neon signs across the street.

(The rest - CITY OUT THE WINDOWS / STYLE - matches the revised version above.)

### [ON-SCREEN] Claude's structured prompt panel (focus1 frame_0003) - the upstream spec Claude produced. Verbatim:

> A wide photographic interior shot of a lived-in city apartment at late night. 8K IMAX, photorealistic, no 3D render, no game engine look. Camera placed in the back corner of the living room near the hallway entrance, shooting across the room toward the front wall — wide angle (24-28mm equivalent), horizontal 16:9 frame, eye-level, the full apartment legible in one frame.
>
> LAYOUT (must match exactly):
> - FRONT WALL (facing camera, fills the back of the frame): entirely covered, salon-style, in a dense cluster of 14-18 framed posters and prints — band posters, art prints, film posters, a couple of polaroids and photos pinned among them, slightly off-grid arrangement, mismatched frames (black, wood, thin gold), packed edge to e[dge].
> - Centered against that front wall: a low wooden TV stand with a flat-screen TV on top (TV is OFF, screen black). A few items on the stand — a game console, a couple of books stacked, a ceramic mug.
> - CENTER of the room: a large L-shaped sectional couch upholstered in worn olive-green fabric, facing the TV (so facing the front wall, BACK of the couch toward camera). The long arm of the L runs parallel to the front wall, the short arm extends toward camera-right. Throw blanket draped over one corner, a couple of cushions. Low coffee table in front of the couch (between couch and TV) with a few magazines, a half-empty glass, a closed laptop.
> - LEFT side of the frame: two tall vertical windows side by side, floor-to-ceiling, industrial steel-frame, slightly dirty glass. The city is visible through them.
> - RIGHT side of the frame: a very small galley kitchen running along the right wall — a single short counter run tight against the wall with a stainless-steel sink, two-burner gas stove, a small white fridge (magnets, a couple of photos, a handwritten sticky note stuck to the door), narrow open shelving above with mugs and plates. No island, no table — minimal, just a strip of kitchen along the wall.
> - BEHIND camera (implied, not visible): the hallway leading to the entrance door.
> - Dark wood plank floor throughout. Warm off-white walls, slightly yellowed.
>
> ATMOSPHERE:
> - Light atmospheric haze throughout the room — soft, even, just enough to give depth and catch the window light. No god rays, no visible beams, no fog density — only thin air-quality haze that softens the deep background and adds dimensional fall-off.

### [ON-SCREEN] The revision message typed into Claude (assembled from ov frames 31-52, letter-by-letter capture). Verbatim:

> On the left side of the room there are 2 windows, the front side is a wall covered in posters with a tv on a tv stand, make the couch L shaped, facing the tv. The kitchen should be really small along the wall on the right side. And add light atmospheric haze.

### [ON-SCREEN] Misc UI text:
- "NEW PROJECT IS READY. SHARE & CREATE TOGETHER" / "Copy Link" / "With Auto join, Collaborate, Show on feed, Viewers can send messages" / `https://higgsfield.ai/s/t30pDiySWwo`
- Claude footer: "Claude is AI and can make mistakes. Please double-check responses." Model chip: "Opus 4.7." Composer hint: "Write a message..." / "Relaunch to update v1.5354.0" / "Reattach to update."
- Higgsfield image-edit toolbar: "Overview / Upscale / Enhancer / Relight / Inpaint / Angles." Action stack: "Animate / Publish / Open in / Reference / Download."

## Techniques & pro tips (the replicable craft)

1. **Treat the environment as a "location plate" reference, not a throwaway image.** WHY: later video shots inherit lighting + style from this plate, so a sloppy plate cascades into sloppy video. Invest batches here before any motion. [09:52-10:03]
2. **Two-tool pipeline: Claude (Opus 4.7) is the art director, Higgsfield (Nano Banana Pro) is the renderer.** Claude writes a long, sectioned spec (CAMERA / LAYOUT / ATMOSPHERE / CITY / STYLE); you paste it into Higgsfield; you critique the render in plain English back to Claude; Claude re-emits the full revised prompt; you re-paste. The human never hand-edits the prompt - they speak intent, Claude structures it. [10:36-12:09]
3. **Structure the prompt in labeled blocks with explicit spatial language.** Claude's spec uses headers (LAYOUT must match exactly, ATMOSPHERE) and camera-relative directions ("camera-left," "BACK of the couch toward camera," "long arm of the L runs parallel to the front wall"). This is what makes a single image read as a coherent set you can shoot multiple angles in. [focus1 frame_0003]
4. **Lock the camera in the prompt:** "wide angle (24-28mm equivalent), horizontal 16:9 frame, eye-level, the full apartment legible in one frame" + "physical cine lens, no fisheye, no barrel distortion, straight architectural lines." This fights the AI-look (warped walls, fisheye). [prompt]
5. **Fight Nano Banana Pro's plastic texture with explicit material + lighting keywords.** His named fix: "slightly dusty, scuffed floor, fingerprints on the fridge, faded poster edges, Pore-level material realism" + a dedicated lighting/atmosphere line. He calls the lighting line "the little line in the bottom" and says it "makes a big difference in terms of lighting and textures." [10:26-10:36, 11:54-12:09]
6. **Use a single-light-source rule for realism.** "The apartment is UNLIT... the only light source in the entire frame is the city outside." One motivated source + named spill colors reads cinematic; flatly-lit AI rooms read fake. [prompt]
7. **Use 60:30:10 color budgeting.** "60:30:10 color: dominant warm muted off-white + secondary cold blue city light + accent red neon spill." A named ratio gives the image deliberate color grading instead of mush. [prompt]
8. **Batch exactly 4, not more.** WHY: with a highly detailed prompt, Nano Banana Pro returns *consistent* results, so 4 is enough to judge; if something's wrong across all 4, the fault is in the prompt, not variance. Small batches turn generation into a controlled debugging loop. [12:18-12:29]
9. **Build contrast deliberately when a plate reads "boring."** His fix: assign saturated local color ("make this wall red and the couch blue") + shift overall temperature ("I want colder tones for this scene"). Specify per-object color, then a global grade. [12:35-12:53]
10. **Add atmospheric haze - but constrained.** The prompt explicitly bans the cheap version: "No god rays, no visible beams, no fog density — only thin air-quality haze." Haze adds depth/fall-off without looking like a smoke machine. [prompt]
11. **"NIGHT version of the plate"** - he keeps a consistent city backdrop ("must match the reference plate") and just swaps the day/night variant, so multiple time-of-day plates stay continuous across the film. [prompt]

## Pitfalls / failure modes / what NOT to do

- **Nano Banana Pro's plastic/CGI texture.** Stated outright: "the textures look a little plasticky... it's very common for Nana[na] Pro." Fix in-prompt with pore-level realism + lighting keywords; do not accept the default smoothness. [10:26-10:36]
- **Layout regressions across batches.** Batch 1 "messed up the hallway"; batch 2 "we lost the hallway in this one." Each re-roll can break a region that was previously correct - hence iterate and keep the best, don't expect one clean batch. [10:19, 12:29]
- **Boring/flat plates** with no color or temperature intent - fix with the contrast technique above. [12:35]
- **Aspect-ratio mismatch between prompt and UI.** The pasted prompt's STYLE block still says "16:9" while the Higgsfield bar is set to 21:9 (and the Claude camera line says "horizontal 16:9 frame"). The UI aspect ratio governs the actual crop; the stale "16:9" text in the prompt is a residue, not a setting. Don't trust the prompt's stated AR over the composer setting. [focus1 frame_0008 vs frame_0003]
- **Don't under-invest in the location.** "If we mess it up, the video is going to be very sloppy" - the whole window is a warning against rushing the environment. [10:01]
- **Generic "atmospheric haze" can over-fog.** The prompt pre-empts this by banning god rays/beams/density. [prompt]

## Numbers

- **Batch size: 4 images** per generation (stated and shown, kept at 4/4). [12:18, ON-SCREEN]
- **Output resolution: 6336 x 2688 px** at Quality 4K. [focus3 frame_0004]
- **Aspect ratios:** 16:9 (first batch), 21:9 (revised batch). [ON-SCREEN]
- **14-18 framed posters** specified on the front wall; **24-28mm equivalent** wide lens; **two-burner** stove; **two** left windows. [prompt]
- **Generate credit badge:** image GENERATE button shows a small number (appears ~10) and the project's video-tab generate earlier showed "...640"; exact image-batch credit cost is NOT cleanly legible in this window. [ON-SCREEN, FLAGGED uncertain - re-grab at higher res if exact credits matter]
- **Claude model string shown: "Opus 4.7."** Higgsfield app build string: "v1.5354.0." [ON-SCREEN]

## Replication notes (how WE reproduce this with the Higgsfield MCP / CLI)

The video uses the Higgsfield *web* composer + the Claude desktop app. We can reproduce the same loop headless:

1. **Art-director step (Claude, us):** Generate the location-plate spec ourselves using the same block structure the video shows - CAMERA (lock focal length + AR + eye-level + "full room legible"), LAYOUT (must-match-exactly, camera-relative directions), ATMOSPHERE (constrained haze), CITY/BACKDROP (named day/night variant to keep continuity), STYLE (60:30:10 color, pore-level realism, anti-fisheye, no-people). Store as `NN_location_still.txt` per the workspace conventions.
2. **Render step (Higgsfield):** Model = **Nano Banana Pro** (image), Quality = **4K**, aspect = **21:9** (or 16:9), batch of **4**. Via the higgsfield CLI:
   ```bash
   higgsfield generate create nano_banana_pro --prompt "$(cat 01_apartment_still.txt)" \
     --quality 4k --aspect_ratio 21:9 --batch 4 --wait
   ```
   (Confirm the exact model id with `higgsfield-generate` skill / `models_explore action:recommend`; the on-screen chip reads "Nano Banana Pro" with a Google "G" glyph, i.e. Google's image model surfaced inside Higgsfield. If the CLI lacks a 21:9 enum, render 16:9 then `reframe` to 21:9.)
3. **Critique-and-revise loop:** keep the prompt as the single source of truth; when a render is wrong, edit the *prompt block* responsible (layout vs. lighting vs. color) rather than re-rolling blind. Re-fire batches of 4 until the plate is clean. This maps 1:1 to our production loop's "show stills for approval before spending clip-level credits."
4. **Anti-plastic kit (reusable snippet):** append to every Nano-Banana-Pro location prompt: `Pore-level material realism, slightly dusty, scuffed floor, faded edges; single motivated light source with named color spill; physical cine lens, no fisheye, no barrel distortion, straight architectural lines; 60:30:10 color budget.`
5. **Then hand off to motion:** the plate's **Animate** button = our image-to-video step (Seedance 2.0 with the plate as `--start-image` / `--image` reference). Because the plate carries the lighting, the I2V motion prompt can stay focused on camera move + action, exactly the dependency the creator warns about ("most of the lighting and style comes from this reference").
6. **MCP path:** `generate_image` with model Nano Banana Pro -> review via `show_generations` / `reveal_generation` -> when approved, `generate_video` (Seedance) using the returned media_id as the start image. Use `upscale_image` only if the 4K/6336px output needs more.

WE can exceed the video by: scripting the Claude-spec -> 4-batch -> auto-critique loop so the iteration is unattended, generating matched day/night/dusk variants of the same plate in one pass for time-of-day continuity, and locking a seed (not shown in the video) so layout regressions like "lost the hallway" stop happening between batches.
