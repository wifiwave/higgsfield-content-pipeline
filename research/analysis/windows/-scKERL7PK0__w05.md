# -scKERL7PK0__w05 - Adding Narrative Lore through Props (25:01-31:50)

> Window theme is titled "Adding Narrative Lore through Props," but the **on-screen action in this 25:01-31:50 slice is entirely about locking a SET (an apartment "location bible")**: regenerating a room layout from scratch via Claude-authored prompts, generating a reverse hallway angle of the same room, and combining both angles into one reference plate. The "props/lore" payoff (roko_present.png, note_food.png, polaroid_rokolulu.png) is only *named* here in a Claude to-do list (28:00, 28:23) and is built in a later window. This window's craft lesson = **multi-angle location consistency for AI film.**

## What happens (chronological, timestamped)

- **[25:02-25:12]** Creator is in the Higgsfield asset/detail view looking at iterated apartment images. Picks his favorite still and (in his file system, frame 0002 at 25:09) is about to "Save As" with filename `apt12` into a folder named `Hell Grind` (project codename). Says "let's call it apartment two." [25:02-25:12]
- **[25:17-25:34]** Brings the chosen image "to Claude." Tells Claude: he likes the general layout but will **regenerate it from scratch**, and asks Claude to "give me the full prompt for it. There will be **no reference image attached**." (i.e. he wants a pure text prompt that reproduces the layout without an image ref). [25:17-25:42]
- **[25:46-26:32]** Dictates targeted edits to Claude (typed live, frames 0007-0011): pipes should NOT be on the wall, they should be **on the ceiling starting from the hallway**; the **skateboard should be to the right (corrects to "the left") from the couch**; he wants **colder, greenish color tones**. [25:46-26:32]
- **[26:38-26:50]** Claude returns a "super detailed" prompt describing every layout element (visible on screen frames 0006/0009/0012/0019 - sections like FURNITURE POSITIONS, SKATEBOARD, PIPES, CRUSHED BLACKS, FILM GRAIN, STYLE). He pastes it into Higgsfield and runs a **new batch with no reference image**. [26:38-26:53]
- **[26:53-27:21]** Reviews the new batch in the Higgsfield grid (frame 0030 = 16-image grid). Likes a version where the hallway is "nice and dark," the skateboard finally appears, camera pulled back for a wider view, pipes make sense. [26:53-27:21]
- **[27:24-27:44]** Curation pass: most variants changed the layout completely "even though the prompt was very detailed, which is a little surprising" - rejects those, keeps the one matching layout. [27:24-27:44]
- **[27:44-27:58]** Likes + **downloads** the winner; names it **`old apartment`** (`old_apt.png`, frame 0022). Cleans his folder: deletes the first two versions and the city image he no longer needs. [27:44-28:00]
- **[28:00-28:13]** Decides to create a **SECOND VIEW of the same layout** "because we're going to be navigating the scene a lot throughout the video generations, I want to give the model as much context as possible." Uploads `old apartment` to Claude and asks for **"a view from the hallway looking into the room,"** with the image attached as reference, "but I also want a detailed prompt." [28:00-28:39]
- **[28:39-28:49]** Takes the resulting **"15 million character prompt"** (his hyperbole for its length) back to **Nano Banana Pro**, pastes it, and **drags in the apartment as reference**. (Higgsfield panel, frame 0019/0033, shows model = Nano Banana Pro, 21:9, 4K, batch 4/4, GENERATE x16.) [28:39-28:49]
- **[28:55-29:14]** While it renders, he reflects on progress: it took **44 iterations to get the final layout of the room**, and estimates "like 20 more iterations to get the view from inside the hallway." [28:55-29:14]
- **[29:17-29:37]** First hallway-view results are "the wrong hallway." Diagnoses orientation: the fridge should be on the left, looking out at the correct wall, window on the right - all wrong in the first output. [29:17-29:37]
- **[29:37-30:20]** Edits the Claude prompt (frames 0035-0040, focus2): tells Claude **"The hallway in the original image is on the right side by the fridge. In the reverse angle view, the fridge should be on the left and the mirrors should be on the right."** [29:37-30:20]
- **[30:24-30:30]** Re-renders with the **same reference, only changing the prompt** ("Same reference. We're just changing the prompt and generate"). Gets a new reverse angle. [30:24-30:30]
- **[30:34-31:08]** Reviews variants. Finds the winner: it kept the doors from the very first layout prompt, kept the fridge where wanted, added bookshelves and posters, "the texture is just right. The lighting too... it doesn't feel plasticky. It feels real, like a real still from a movie." [30:34-31:08]
- **[31:10-31:23]** Rejects a fully-wrong variant ("here I just gave up completely"). Picks the good reverse angle. [31:10-31:23]
- **[31:23-31:31]** Downloads it, names it **"all department reverse"** (intended "old apartment reverse"), notes he misspelled it, shrugs. [31:23-31:31]
- **[31:32-31:48]** Instead of uploading two images every generation, he **combines the two views into one image** in his image tool (frame 0049/0050): top = front-facing wide angle, bottom = hallway view. **Switches to a 16:9 aspect ratio** "so I didn't have to cut too much out from both images." [31:32-31:48]

## Tools / models / features used (exact names)

- **Claude (Anthropic), model = Opus 4.7** - the model selector reads "Opus 4.7" in every chat frame (0003, 0035-0040). Used as the **prompt-writing / cinematographer brain**: turns the creator's plain-English layout edits into a long, structured generation prompt. [25:17 onward; 25:34 "give me the full prompt"]
- **Nano Banana Pro** - the Higgsfield image model used for all room renders in this window (NOT GPT Image, NOT Seedance here). Confirmed in the asset Information panel ("Model: Nano Banana Pro") and the generate bar ("G Nano Banana Pro"). [frame 0001, 0016, 0019, 0033, 0042/focus2-0002] (Note: spoken transcript says "Nana Banana Pro" - a mishear of Nano Banana Pro.)
- **Higgsfield web app** - generation grid (16-up batches), asset detail panel with **PROMPT / Copy**, **Information** (Model / Quality / Size), and action bar: **Animate, Publish, Open in, Reference, Download**, plus image-edit tools **Overview, Upscale, Enhancer, Relight, Inpaint, Angles**. [frames 0001, 0016, focus2-0002]
- **Local file system (macOS Finder save dialog)** - project folder `Hell Grind`; visible sibling assets: `apt12.png`, `city_location.png`, `Hell_Grind_Scenes_21-23.pdf`, plus recs/temp/scripts subfolders. [frame 0002]
- **An image-compositing step** (off-tool) to stack the two angles into one plate. [31:32-31:43]

## Exact settings & parameters

- **Image model:** Nano Banana Pro [frame 0019, focus2-0002]
- **Quality:** **4K** (generate bar shows "4K"; Information panel shows "Quality: 4k") [frame 0019, focus2-0002]
- **Aspect ratio for the room renders:** **21:9** (generate bar) - the reverse-angle asset Information panel reports **Size: 6336 x 2688** px (a 21:9 ultrawide 4K plate). [frame 0019, focus2-0002]
- An EARLIER front room render shows **Size: 1080x608** in its Information panel (frame 0016/0020) - a ~16:9 lower-res variant, indicating he stepped up resolution/aspect during iteration.
- **Batch size:** **GENERATE x 16** button (the grid shows 16 variants); the counter pill reads **"4/4"** (a per-prompt batch-of-4 setting; the x16 reflects total queued). [frame 0019, 0033]
- **Claude model:** Opus 4.7. [all chat frames]
- **Final reference-plate aspect ratio:** switched to **16:9** for the combined two-view image. [31:45]
- **Iteration counts (spoken):** ~**44 iterations** to lock the room layout; estimated **~20 more** for the hallway view. [28:55-29:13]

## Verbatim prompts / on-screen text

### [SPOKEN] The layout-edit request to Claude (25:17-26:38, paraphrased to verbatim from transcript)
"I like the general layout, but I'm going to regenerate it from scratch. Give me the full prompt for it. There will be no reference image attached. Now the edits that I want to make: the pipes should not be on the wall. They should be on the ceiling starting from the hallway. The skateboard should be to the right from the couch - or to the left, sorry, from the couch. And I want colder, greenish color tones."

### [ON-SCREEN] Typed into Claude (frames 0003-0011)
"I like the general layout, but I'm gonna regenerate it from scratch, give me the full prompt for it (there will be no reference image attached)
The pipes should not be on the wall, the should on the ceiling starting from the hallway
The skateboard should be to the left from the couch
I want [colder greenish color tones]"

### [ON-SCREEN] Claude's returned room prompt - excerpts visible (frames 0003, 0009, 0019, focus1-0012)
**PIPES section:**
"PIPES - move from wall back to ceiling, keep thin and vertical-character:
- Remove the vertical pipes currently running down the right wall.
- Instead: add 2-3 THIN pipes on the CEILING, running across the upper portion of the right side of the room (above the kitchen and hallway doorway).
- Pipes are skinny - diameter ~2-3cm, conduit-style, not thick industrial. Run them along the ceiling parallel to the right wall, with one or two small vertical drop sections where a pipe bends 90 degrees downward briefly before continuing along the ceiling (giving the 'vertical character' feel without running down the full wall)."

**SKATEBOARD section:**
"SKATEBOARD - move against the wall:
- Move the skateboard from leaning against the couch to leaning against the WALL on the left side of the room..."

**CRUSHED BLACKS:**
"- Push shadow regions deep. Hallway near pitch-black. Under coffee table, behind couch, room corners, area below TV stand, underside of kitchen counter - all crushed with minimal detail. Maintain detail in lit areas (front of couch, rug center, window sills, parts of poster wall catching light). Increased contrast."

**FILM GRAIN:**
"- Fine 35mm-style film grain across the entire image - natural, organic, slightly heavier in shadow areas. Not digital noise. Feels like Kodak 5219 / 500T pushed one stop. Subtle but present."

**STYLE:**
"- Photographic, lived-in, slightly dusty, scuffed floor, fingerprints on the yellow fridge, slight wear on the blue couch fabric, frayed grey rug edges, peeling skateboard graphic. Pore-level material realism.
- No people in frame.
- Physical cine lens, natural look, no fisheye, no barrel distortion, straight architectural lines.
- 8K detail, 16:9.
- Mood: late-night solitude, quiet apartment, Lubezki x Deakins x Fincher color reference."

### [ON-SCREEN] Claude's to-do / asset list after the layout was locked (frames 0024, focus1-0001/0012)
"Save the output as `apartment_hallway_view.png` and upload alongside the existing `old_apt.png` (so I have both angles for the shotlist). Then the remaining assets:
- `roko_present.png` - Roko character sheet (present-day, post-loss state)
- `note_food.png` - 'Food in the fridge <3' sticky note
- `polaroid_rokolulu.png` - horizontal polaroid of Roko + Lulu
Then confirm 'build 21 and 23' and I'll lock scope and assemble the HTML."

### [ON-SCREEN] Typed into Claude for the second (hallway) view (frames 0025-0029, focus1)
"I want a view from the hallway looking into the room. The image will be attached as reference, but i also want a detail[ed prompt]"

### [ON-SCREEN] Claude's reverse-angle prompt - full visible head (focus2-0008/0011/0014)
"**Edit prompt - Old Apartment, reverse angle from hallway looking into living room**
Generate a NEW view of the same apartment shown in the reference image, from a different camera angle. KEEP every element identical - same furniture, same colors, same posters, same fridge, same skateboard, same windows, same city out the windows, same lighting mood. Only the CAMERA POSITION changes.

NEW CAMERA POSITION:
- Camera placed INSIDE the narrow rectangular hallway, positioned roughly halfway down the hallway (between the hallway midpoint and the living-room threshold), shooting OUTWARD toward the living room.
- The camera looks through the narrow rectangular doorway frame as a foreground compositional element - the doorway frames the living-room scene like a portal.
- Wide angle (24-28mm equivalent), horizontal 16:9 frame, eye-level. Slight tunnel-[...]"

**WHAT THE FRAME SHOWS / FOREGROUND (inside the hallway, framing the shot) - focus2-0005:**
"- The narrow rectangular doorway opening fills the camera's field of view as a vertical rectangular frame at the front of the composition. Sharp 90 degree corners at the top of the opening (no arch).
- The hallway walls on left and right are partially visible as dark vertical edges flanking the frame - warm off-white but in deep shadow, almost black, only catching the faintest cold spill from the living room beyond.
- One of the closed wooden doors along the hallway wall is visible at the edge of frame (left or right side, partially in view) - plain wood, simple metal handle, in deep shadow.
- The hallway floor (dark wood plank) is visible in the immediate foreground[...]"

**Reverse-angle prompt tail sections (frame 0007/focus1, frame 0033):**
"- 60:30:10 = dominant cold green-cyan ambient + dark hallway foreground / secondary warm wood floor + grey rug / accent red wall + yellow fridge through the doorway frame.
ATMOSPHERE: Light atmospheric haze throughout - slightly thicker in the living room where the window light catches it, lighter in the hallway. Subtle volumetric softness. NO god rays, NO visible beams.
CRUSHED BLACKS: Hallway foreground deeply crushed - only the silhouette of the doorway opening, the suggestion of one wooden door at the edge of frame, and the pipe lines tracing across the ceiling are legible. Maintain shadow detail in the living room beyond.
FILM GRAIN: Fine 35mm-style organic grain across the entire image, slightly heavier in the dark hallway shadow areas. Kodak 5219 / 500T pushed one stop feel.
STYLE: Photographic, lived-in, pore-level material realism. Same Lubezki x Deakins x Fincher mood as the reference image. No people in frame. Physical cine lens, natural look, no fisheye, no barrel distortion, straight architectural lines. 8K detail, 16:9. Mood: a quiet, almost voyeuristic look from inside the dark corridor into the empty lit-by-window living room. The doorway as proscenium, the room as stage."

### [ON-SCREEN] Typed into Claude to fix the wrong orientation (focus2-0008/0011/0014)
"The hallway in the original image is on the right side by the fridge. In the reverse angle view, the fridge should be on the left and the mirrors should be on the right."

### [ON-SCREEN] File / project labels
- Save dialog filename: `apt12`; folder `Hell Grind`; PDF `Hell_Grind_Scenes_21-23.pdf` [frame 0002]
- Final picks named "old apartment" / "old apartment reverse" (typed "all department reverse", misspelled) [27:49, 31:26]
- Higgsfield author handle: **adilinthewild** [focus2-0002]

## Techniques & pro tips (the replicable craft - how AND why)

1. **Use Claude (Opus) as your cinematographer/prompt author, not just the image model's text box.** He never hand-writes the long prompt. He gives Claude the *previous* image plus plain-English edits ("pipes on the ceiling," "colder greenish tones") and asks for "the full prompt." Claude returns a sectioned, technical prompt (PIPES / SKATEBOARD / CRUSHED BLACKS / FILM GRAIN / STYLE / color-ratio 60:30:10). This is the core force-multiplier of the whole tutorial. [25:17-26:47]
2. **Regenerate-from-scratch beats image-edit for big layout changes.** He explicitly tells Claude "no reference image attached" and runs a text-only batch when he wants the layout to actually move - because image-conditioned edits cling to the old composition. He then re-attaches the reference only once the layout is locked (for the second-angle pass). [25:34, 26:50]
3. **Build a location "bible" = the same set from MULTIPLE camera angles, saved as named plates.** "Because we're going to be navigating the scene a lot throughout the video generations, I want to give the model as much context as possible." Front wide angle (`old_apt.png`) + hallway reverse angle (`apartment_hallway_view.png`). This is how you keep a set consistent across many shots. [28:00-28:13]
4. **Stack multiple angles into ONE composite reference image** so every downstream generation gets both views in a single attachment, instead of uploading two files each time. Top = front wide, bottom = hallway view. [31:32-31:43]
5. **Match aspect ratio to the composite, not the shot.** He switched the combined plate to 16:9 "so I didn't have to cut too much out from both images" - the merge dictates the AR. [31:45]
6. **Describe a reverse angle by anchoring to known landmarks + their new screen position.** The fix prompt ("fridge should be on the left and the mirrors on the right") works because it tells the model where each fixed object lands in the *new* frame, not just "flip the camera." [29:37-30:16]
7. **The "real, not plasticky" recipe is in the prompt language**: pore-level material realism, scuffs/fingerprints/wear, Kodak 5219 / 500T pushed one stop film grain (not "digital noise"), crushed blacks with maintained shadow detail, physical cine lens / no fisheye / no barrel distortion / straight architectural lines, a named color-DP reference (Lubezki x Deakins x Fincher), and a 60:30:10 color-ratio breakdown. He calls the winning output "a real still from a movie." [STYLE blocks; 31:03-31:08]
8. **"No people in frame" + "no god rays/visible beams"** appear in both prompts - keeping environment plates clean of accidental subjects and AI light artifacts. [STYLE/ATMOSPHERE blocks]
9. **Curate hard, expect drift.** Even with a "very detailed" prompt, most of a 16-batch changed the layout. He keeps only the layout-faithful variant and discards the rest - he was "surprised" the detailed prompt didn't hold, which is itself the lesson: budget many gens per locked frame. [27:24-27:44]
10. **Iterate the prompt, hold the reference constant.** "Same reference. We're just changing the prompt and generate." Isolate one variable (the text) so you learn what the words do. [30:24]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Detailed text prompts still drift the layout.** A multi-section prompt produced variants where "the layout changed completely... which is a little surprising." Do not assume one good prompt = consistent batch; over-generate and cull. [27:26-27:38]
- **Reverse-angle generations get orientation wrong by default** ("it's the wrong hallway"; fridge/window/wall on the wrong sides). Fix by explicitly stating each landmark's new left/right position. [29:21-30:16]
- **Image-conditioned editing fights large changes.** When he wanted the pipes/skateboard/colors to truly move, the image-ref path resisted; he had to drop the reference and regenerate from text. [25:34]
- **It is expensive in iterations: ~44 gens to lock ONE room layout, ~20 more for a second angle.** Budget credits/time accordingly; this is not a one-shot workflow. [28:55-29:13]
- **A fully-wrong variant is a total write-off** ("here I just gave up completely... kept the fridge, but pretty much everything else is wrong") - don't try to salvage; pick the best and move on. [31:10-31:19]
- Minor: he **misspelled the save name** ("all department reverse") and didn't bother fixing it - sloppy asset naming can bite later in a shotlist; name plates carefully. [31:26-31:31]

## Numbers

- **~44 iterations** to lock the final room layout. [29:06]
- **~20 more iterations** estimated for the hallway/reverse view. [29:10]
- **16-image batches** (GENERATE x 16) at **4/4** per-prompt count. [frame 0019/0033]
- **Reverse-angle plate size: 6336 x 2688 px** (21:9, 4K). [focus2-0002]
- Earlier front-room variant size: **1080 x 608 px** (a lower-res 16:9). [frame 0016/0020]
- **3 named props** queued for later lore build: roko_present.png, note_food.png, polaroid_rokolulu.png + a request to "build 21 and 23." [frame 0024]
- No on-screen credit cost shown in this window.

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

1. **Prompt authoring stage (free, subscription Claude):** Feed Claude (Opus) the current best still + plain-English edits and ask for "the full Nano Banana Pro prompt, sectioned: SUBJECT/LAYOUT, [object] positions, COLOR (give a 60:30:10 ratio), ATMOSPHERE, CRUSHED BLACKS, FILM GRAIN (Kodak 5219/500T pushed one stop), STYLE (pore-level realism, no people, cine lens, straight architectural lines, named DP color reference)." This is the exact template the tutorial used and we can hard-code it as a `location-bible` prompt scaffold in the pipeline.
2. **Generate the room plate via Higgsfield MCP** `generate_image` with **model = Nano Banana Pro** (`models_explore action:'recommend'` confirms Nano Banana Pro/Pro 2 is the default for character/reference/scene work), **quality `4k`**, **aspect_ratio `21:9`** for the wide master, **batch n=16**, **no reference image** for big layout changes (text-only). CLI equivalent: `higgsfield generate create <nano_banana_pro_model> --prompt "$(cat room_master.txt)" --quality 4k --aspect_ratio 21:9 --batch 16`.
3. **Second angle:** re-attach the locked master as `--image` reference AND paste a Claude-authored reverse-angle prompt that re-states each landmark's new left/right position; iterate prompt-only while holding the reference constant. Generate, cull, download as `apartment_hallway_view.png`.
4. **Composite the angles** (front master + reverse) into a single **16:9** plate (ffmpeg vstack or any image tool) so all downstream shot generations attach one file carrying both views = our location-consistency reference.
5. **Budget reality:** plan for dozens of gens per locked frame (the tutorial spent ~44). At ~15 credits/still that is ~660 credits to lock one room and another ~300 for the second angle - warn the operator and run in batches of 16, cull, repeat. Our edge: store the Claude prompt + the winning seed/job-id per plate so re-renders don't re-explore from zero.
6. **Naming discipline (do better than the tutorial):** enforce `NN_location_angle.png` and validate filenames before saving to avoid the "all department reverse" typo problem.
7. The "props/lore" assets (character sheet, sticky note, polaroid) are generated separately and dropped INTO the set in a later window - our pipeline should treat props as their own named-asset generation step keyed to the locked location plate.
