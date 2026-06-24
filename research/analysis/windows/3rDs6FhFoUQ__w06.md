# 3rDs6FhFoUQ__w06 - Scene 2 Stadium + Scene 3 Street start + layout map trick (20:54-26:45)

Source video: 3rDs6FhFoUQ "3-Step Workflow To Make Ultra-Realistic AI Ads". This window covers the back end of Scene 1 handoff, the full Scene 2 (stadium / running) build, and the opening of Scene 3 (Brooklyn street / dance) where the layout-map trick is introduced (the trick itself is teed up at the very end of the window and continues into the next window). The creator works in a two-tool loop: Claude (Opus 4.8) writes/edits the shot-list prompts; Higgsfield runs the actual image and video generation (GPT Image 2 for outfit stills, Seedance 2.0 for video). The product being advertised is a pair of over-ear headphones.

## What happens (chronological, timestamped)

- **[20:54]** Wraps Scene 1 ("That's scene one"). Cuts to Scene 2, the stadium. "Let's start with prompt 2A." [SPOKEN]
- **[20:57-21:05]** Frames the stadium as "completely different energy." States the first thing he deals with is NOT a prompt, it is the hero's clothes. His "hero's lock sheet" (the established character sheet) is in the casual look = a pink shirt; he is not going to run in a button-down. [SPOKEN; frame_0006 t21:16 shows the presenter at the desk talking, no UI yet]
- **[21:11-21:31]** Before generating a single frame he builds an athletic wardrobe version. He goes to Claude, attaches the existing character sheet, and ALSO drops the sneakers as a reference image. He types the request to Claude. [ON-SCREEN at t21:25/21:26, focus1 frame_0003: a Claude chat with two attached reference thumbnails (a pink-shirt character look + a grid of sneakers) and the typed prompt visible in the composer]
- **[21:32-21:43]** Explains WHY: because he must stitch slices from different takes together, the outfit would "jump" - every generation gives different shorts or different shoes. To stop that, he locks the outfit down as a reference. [SPOKEN]
- **[21:45-21:51]** He takes Claude's prompt into GPT Image 2, feeds it the character sheet plus the sneakers, and generates "a few solid consistent options." [SPOKEN]
- **[21:54-22:03]** Reviews the GPT Image 2 outputs in the Higgsfield Assets view (focus1 frame_0013, t21:54): a row of generated outfit triptychs (front face / front body / back body) in navy and light-blue athletic kits. He chooses the blue outfit as his "dry athletic hero" and saves it into Higgsfield Elements as the `@s_hero` element (the "New Element" dialog appears, focus1 frame_0014 t21:57).
- **[22:03-22:26]** "The move that saves me 10 minutes." He creates a SECOND sheet: same guy, same outfit, but soaked/sweaty, because by the finish line he must be drenched. Rationale: if you take a DRY reference and ask the model to "sweat him up" with words, it improvises and "the face drips off of him" (identity breaks). So he makes the wet version on purpose now. He attaches the character sheet and asks Claude for: "same character sheet postrun sweaty chest sweat stains on the shirt." Saves it as the element `@s_hero_wet`. [SPOKEN; the two-sheet concept is dramatized as two floating reference cards, focus2 frame_0006 t22:41 and frame_0010 t22:49]
- **[22:36-22:50]** States the rule: "Two sheets, one dry, one wet." If a character must change mid-sentence, do not fight one reference - build a second, "because images are cheap, videos aren't."
- **[22:50-23:08]** He then tells Claude WHEN to use which: for 2A, use the dry `@s_hero` for the warm-up and run cuts, switch to `@s_hero_wet` for the final test-on-stop - "the only cut where he's soaked." [ON-SCREEN, overview frame_0040 t23:45: Claude returned the full triptych reference-sheet description (the "A professional three-panel triptych reference sheet..." text) and below it the user typed the dry/wet usage instruction referencing `@s_hero` and `@s_hero_wet`]
- **[23:09-23:51]** Runs 2A. First fix = light. The lighting prefix fix from Scene 1 was perfect for the kitchen but wrong for a stadium. A stadium at midday should be harsh: blazing sun, hard shadows on the track, saturated color. The Scene-1 prefix is "just a default"; when one scene needs its own look you OVERRIDE that scene only. He types the scene-2-only lighting override into Claude. [ON-SCREEN, focus3 frame_0008 t24:00: the override prompt + Claude's confirmation; frame_0030 t23:01 shows a 3-up of stadium running stills]
- **[23:53-24:08]** Two more fixes: (1) the warm-up should be dynamic from the first frame, not stretching; (2) the opening cut into Scene 1 - the hand tap - does not match (different hand, slightly off motion). He sends it back and asks Claude to "rework 2A": kill the warm-up, match the opening tap to the closing tap of 1C exactly (same hand, same motion) so it match-cuts clean. [SPOKEN + ON-SCREEN, focus4 frame_0001/focus3 frame_0013 t24:11: the "rework 2a" prompt typed]
- **[24:23-24:41]** To make the ad interesting he also asks Claude for: broadcast-style wides from the stands, tight tracking shots of his legs driving, and a worm's-eye view from track level where he spins straight over the lens. Save that as 2B. [ON-SCREEN, focus4 frame_0011 t25:05: Claude returns "Updated 2b - stadium run, 5 cuts, no warm-up..." then the user types the 2C request]
- **[24:42-24:51]** Reviews 2B output (overview frame_0052 t24:38 shows a 4-up of track shots: finish-line tape, lane markers, etc.). Keeps the opening, the finish, the tracking leg shots and the wide shots - all good.
- **[24:51-25:08]** Scene is still missing a real PRODUCT shot. The whole ad is the headphones; he wants one cut that's nothing but them. So he adds version 2C: keep the same opening and closing tap, swap the middle for a single body-rig "snorricam" locked on the right ear cup - camera bolted to his body, the headphones rock-solid dead center, everything behind him ripping past in motion blur. [ON-SCREEN, focus4 frame_0011 t25:05: full 2C prompt typed in composer]
- **[25:20-25:25]** Copies/pastes the 2C prompt into Seedance and hits Generate. [SPOKEN; overview frame_0063 t25:26 / frame_0067 t25:44 show the projected result: a profile running shot with the white over-ear headphones dead-center on screen, track tearing past behind]
- **[25:25-25:36]** Result praised: headphones sit dead center locked while the track tears past behind. "That's the shot your eye goes straight to."
- **[25:36-25:57]** Cost framing: normally a move like that = a body rig, a camera operator, a day on location, "a few thousand before anyone ever hits record." Here he just generated it. Recaps Scene 2 = "Three prompts, six videos pulled into the cut" (the dynamic wide + the worm's-eye from one, the body-rig shot from another, the finish from a couple more). Stitch the best seconds. "And that's the stadium." [SPOKEN]
- **[26:05-26:16]** Scene 3 (Brooklyn street, the dance scene) introduced as "the hard one - the most dancing in the whole ad and a ton of stuff that has to stay locked frame to frame: the corner, the props, the sky dancer." Runs the starting prompt to see what comes out. [SPOKEN; overview frame_0076 t26:23 / frame_0079 t26:36 / focus5: 3-up of a "BROOKLYN DELI & GROCERY" corner with the NYC skyline behind and an inflatable tube-man / sky dancer]
- **[26:17-26:42]** "I already see what's breaking." Three problems: (1) the lighting is off - the whole ad plays as one continuous midday so it must read that way, sun straight overhead; (2) the hero walks a different direction every generation; (3) the sky dancer is "huge in one take, tiny in the next, jumps to a different spot every time." [SPOKEN; frame_0079 vs frame_0080 clearly show the sky dancer changing size/position between takes]
- **[26:42-26:45 -> next window]** The fix here "isn't words. Text just can't pin a location down. So I give the model a..." - this is the cliff-hang into the LAYOUT MAP trick, which is set up here but executed in the next window. [SPOKEN]

## Tools / models / features used

- **Claude, model "Opus 4.8"** - shown in the chat composer model selector ("Opus 4.8") in every Claude frame (focus1 frame_0003, focus3 frame_0008/0013, focus4 frame_0001/0011). Used as the prompt-engineering / shot-list author. It outputs both prose shot descriptions AND a downloadable artifact labeled **"Shotlist - Code . HTML"** with a Download button (an HTML shot-list file). Footer reads "Claude is AI and can make mistakes. Please double-check responses."
- **GPT Image 2** (creator says "GPT image 2") - the image model used to render the outfit/wardrobe character sheets from Claude's prompt + the attached references. [SPOKEN t21:45]
- **Seedance 2.0** - the video model. Confirmed in the Higgsfield generate bar label "Seedance 2.0" (focus1 frame_0013). Used to render the Scene 2 / 2C clip and the Scene 3 starting clip.
- **Higgsfield Assets / Folders** - left sidebar folders visible: ASSETS, SCENES, KITCHEN, STADIUM, STREET, OFFICE (focus1 frame_0013, t21:54). One folder per scene plus a global ASSETS folder. Breadcrumb at top: "All / ASSETS". Workspace name top-left: "Headphones ..." (the project).
- **Higgsfield Elements (Reference Elements)** - the "New Element" creation dialog (focus1 frame_0014, t21:57) with fields: Name ("Enter name"), Description ("Add description"), Category dropdown (default "Auto"), and an "Upload media / Drag & drop or click to upload" drop zone, with Cancel / Create buttons. This is where the dry hero and wet hero are saved as named, reusable identity elements (`@s_hero`, `@s_hero_wet`) that Claude can then reference by handle in prompts.
- **Higgsfield generate bar (bottom)** - "Describe the video you want to create..." composer with a GENERATE button (yellow/green). Controls row described under settings below.
- **Image-as-reference workflow** - sneakers dropped as a reference into both Claude (for prompt authoring) and GPT Image 2 (for actual generation).

## Exact settings & parameters

From the Higgsfield generate bar at t21:54 (focus1 frame_0013), left-to-right in the control row:
- Mode toggle: **Image / Video** (Video selected)
- Model: **Seedance 2.0**
- Aspect ratio: **16:9** (icon + "16:9")
- Resolution: **1080p**
- Duration: **10s**
- A "1/4" control (likely number of variations / batch = 1 of 4, or output count)
- Quality: **High**
- A toggle: **On**
- **GENERATE** button showing a credit cost of **~330** (the small number next to a coin/diamond icon on the GENERATE button reads ~"330"; legible but small - treat as approximate)

New Element dialog defaults (focus1 frame_0014): Category = **Auto**.

Claude composer: model **Opus 4.8** (fixed across all chat frames).

Aspect ratio of the triptych reference sheet that Claude specifies: **16:9** (stated in the triptych prompt text, see below). Note: the ad scenes themselves are shown 9:16 vertical in the result projections, but the reference SHEETS are authored 16:9 to fit three panels side-by-side.

No seed value, no 2k/4k upscale, and no explicit frame-count were shown for the video renders in this window.

## Verbatim prompts / on-screen text

**[ON-SCREEN, focus1 frame_0003, t21:26] - Claude composer (athletic outfit edit request), with character-sheet + sneakers thumbnails attached:**
> give me a prompt to edit this character sheet so that he is wearing a blue athletic outfit, with these sneakers.

**[ON-SCREEN, focus1 frame_0003, t21:26] - Claude's prior turn output visible above (reworked Scene 1 shotlist, "Reworked Prompt 1c"):**
> Reworked Prompt 1c - the exit. CUT 1: he drops the cream sneakers into the green backpack and zips it shut. CUT 2: he breaks into a loose dance toward the doors - two head nods, shoulders rolling one at a time, a knee-dip, a finger-snap. CUT 3: a quarter-spin as he reaches the door, ending on a soft tap of the ear cup before he steps out into the garden. Light and playful all the way through.
> (artifact: "Shotlist - Code . HTML" with Download button)

**[ON-SCREEN, overview frame_0040, t23:45] - Claude's triptych reference-sheet description (the `@s_hero` sheet GPT Image 2 rendered):**
> A professional three-panel triptych reference sheet presented on a solid neutral gray background, with panels separated by thin black vertical lines. Image 1 shows the face reference.
> Left panel displays a tight close-up headshot of the young man's face from Image 1, fully preserving his green eyes, wavy reddish-brown hair, freckles across his nose and cheeks, and the small silver hoop earring in his left ear. On this left panel, his clothing is updated to show the top straps of dark navy blue minimalist athletic tank top. No necklace or chain.
> Middle panel displays a full-body front view of a headless male figure, cleanly cropped at the neck with no head or neck visible, wearing athletic sports clothing: a matching sleek dark navy blue athletic tank top, athletic running shorts, white athletic crew socks, and dark blue athletic running sneakers. No tattoo, no accessories.
> Right panel displays a full-body back view of the same dark navy blue sports outfit. Clear, even studio lighting.
> Aspect ratio 16:9.

**[ON-SCREEN, overview frame_0040, t23:45 / focus2 - user instruction to Claude on dry vs wet usage:**
> for 2a use the dry @s_hero for the warm-up and run cuts, switch to @s_hero_wet for the final decel-and-stop. that's the only cut where he's soaked.

**[SPOKEN, t22:30-22:33] - the wet-sheet request to Claude (paraphrase of typed prompt):**
> same character sheet postrun sweaty chest sweat stains on the shirt

**[ON-SCREEN, focus3 frame_0008, t24:00] - Scene-2-only lighting override prompt (typed) + Claude's confirmation:**
> User: for scene 2 only - override the prefix lighting. bright genuinely sunny midday, strong direct sun high and frontal behind the camera, deep blue sky, crisp hard-edged shadows on the track, saturated color.
> Claude: Overrode the prefix lighting for Scene 2 only - it now reads bright, genuinely sunny midday with strong direct sun high and frontal behind the camera, deep blue sky, crisp hard-edged shadows on the track, and saturated color. Every other scene stays on the unified prefix.

**[ON-SCREEN, focus4 frame_0011 / focus3 frame_0013, t24:11-25:05] - "rework 2a" prompt (typed):**
> rework 2a - kill the warm-up. match the opening tap to the closing tap of 1c exactly: same hand, same motion, so it match-cuts clean. Give me broadcast-style wides from the stands, tight tracking shots of his legs driving, and a worm's-eye view right from track level where he sprints straight over the lens. save it as 2b.

**[ON-SCREEN, focus4 frame_0011, t25:05] - Claude's 2B response:**
> Updated 2b - stadium run, 5 cuts, no warm-up. Opens on a double ear-cup tap with the smile held, then a worm's-eye sprint over the lens, a telephoto broadcast shot through the curve, a ground-level detail of his shoes striking the track, and a front-on decel-and-stop. Dry @s_hero throughout, switching to @s_hero_wet only on that final stop. Carries the sunny-midday front-lit override.

**[ON-SCREEN, focus4 frame_0011, t25:05] - 2C prompt (typed):**
> add a version - 2c. keep the same opening and closing tap. swap the middle for a single body-rig snorricam locked on the right ear cup: camera bolted to his body, the headphones rock-solid dead center, everything behind him ripping past in motion blur.

**[ON-SCREEN window title bar across all Claude frames]:** "Give me a prompt for location. Runni..." (the Claude conversation/tab title, truncated).

## Techniques & pro tips (the replicable craft - how AND why)

1. **Wardrobe-as-reference-element, not as prompt text.** Build the new outfit (athletic kit + specific sneakers) as a generated character sheet and SAVE it as a named Higgsfield Element (`@s_hero`). Then reference the element by handle in every shot prompt. WHY: across multi-take stitching, a text-described outfit "jumps" (different shorts/shoes each generation); a locked reference element holds it constant. [t21:32-21:51]

2. **Two-state reference rule: build a second sheet, do not transform with words.** When the same character must visibly change state mid-scene (dry -> drenched), pre-build BOTH states as separate elements (`@s_hero` dry, `@s_hero_wet`). WHY: asking the model to "sweat him up" from a dry reference makes it improvise and "the face drips off of him" - identity drift. The mantra: "images are cheap, videos aren't" - spend the cheap still-render to protect the expensive clip-render. [t22:03-22:50]

3. **Explicitly script which reference each cut uses.** In the shot-list prompt, tell the model: dry hero for warm-up/run cuts, wet hero only for the final decel-and-stop. This binds identity-state to specific beats so the editor/model doesn't guess. [t22:50-23:06]

4. **Triptych reference-sheet spec is highly structured.** The reference sheet is authored as: neutral gray background, thin black vertical separators, 3 panels = (1) tight face close-up preserving named identity features (eye color, hair, freckles, earring), (2) headless full-body FRONT (cropped at neck, "no head or neck visible") in the exact outfit, (3) headless full-body BACK of the same outfit, even studio lighting, 16:9. WHY headless body panels: forces the model to lock WARDROBE without re-deriving the face, keeping the face panel as the single identity source. [overview frame_0040, t23:45]

5. **Scene-scoped lighting override.** Maintain a global lighting "prefix" for continuity, but override it for a single scene when the location demands it ("for scene 2 only - override the prefix lighting..."). Claude confirms "Every other scene stays on the unified prefix." WHY: one default look can't serve an interior kitchen AND a harsh midday stadium; override surgically, not globally. [t23:09-23:51]

6. **Match-cut engineering across scene boundaries.** The opening hand-tap of Scene 2 must match the closing hand-tap of Scene 1 (1C) exactly - "same hand, same motion, so it match-cuts clean." Author this as an explicit instruction. WHY: continuity at the cut point is what makes stitched AI clips read as one film rather than disjointed generations. [t23:58-24:20]

7. **Coverage thinking - generate a shot menu, then cut.** Ask for multiple distinct camera setups in one shot-list version (broadcast wide from stands, tight leg-tracking, worm's-eye over-the-lens). Then "keep the opening, keep the finish, the tracking, leg shots, wide shots." Result: "Three prompts, six videos pulled into the cut... stitch the best seconds." Treat each generation as raw coverage, not a finished shot. [t24:23-25:57]

8. **A dedicated product hero cut.** For a product ad, dedicate one version (2C) to nothing but the product: snorricam/body-rig locking the headphones dead-center with the world ripping past in motion blur. WHY: "the shot your eye goes straight to" - guarantees the product is unmissable, the thing the whole ad exists to sell. [t24:51-25:36]

9. **Cost reframe as the sales hook.** Verbally contrast the real-world cost (body rig + operator + a day on location + "a few thousand before anyone hits record") against "Here I just generated it." This is both a production truth and the persuasion beat for the ad-about-making-ads. [t25:36-25:47]

10. **Diagnose failures BEFORE iterating (Scene 3).** On the first Scene-3 generation he immediately names three concrete breakages (continuous-midday light, hero facing different directions, sky-dancer scale/position jumping) rather than re-rolling blindly. WHY: name the specific failure mode -> apply the specific fix (here: a layout map, because "text just can't pin a location down"). [t26:17-26:42]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Outfit jump across takes.** Without a locked reference, "every generation would give him different shorts or different shoes." Fix: save outfit as a reference element. [t21:36-21:43]
- **Identity drift when transforming state via text.** Asking a dry reference to become wet "with words" makes the model improvise and "the face drips off of him." Fix: pre-build the wet sheet as its own element. [t22:17-22:24]
- **Reusing a default lighting prefix everywhere.** The Scene-1 prefix (good for the kitchen) was "not fantastic" for a midday stadium. Fix: scene-scoped override. [t23:14-23:33]
- **Hidden continuity mismatch at cut points.** The Scene-1-to-2 hand tap was a different hand with slightly-off motion - "easy to miss." Fix: explicit match-cut instruction. [t23:58-24:07]
- **Location/prop instability in a busy scene (Scene 3).** Hero walks a different direction every generation; the sky dancer is huge in one take, tiny in the next, and jumps position. Text alone cannot pin a location. Fix (teased): give the model a layout map. [t26:17-26:42]

## Numbers (credits, generation counts, costs, durations)

- Seedance 2.0 generate cost shown on GENERATE button: **~330 credits** per render (legible but small in frame; treat as approximate). [focus1 frame_0013, t21:54]
- Video render settings: **10s** duration, **1080p**, **16:9**, quality **High**. [focus1 frame_0013]
- Scene 2 recap: **3 prompts (2A, 2B, 2C) -> 6 videos pulled into the cut.** [t25:44-25:53]
- 2B described by Claude as a **5-cut** stadium run. [focus4 frame_0011]
- Reference sheets created for Scene 2: **2** (`@s_hero` dry, `@s_hero_wet`). [t22:36]
- Higgsfield folders in this project: ASSETS, SCENES, KITCHEN, STADIUM, STREET, OFFICE (one per scene + globals). [focus1 frame_0013]
- Real-world equivalent cost of the body-rig shot, per the creator: "a few thousand" dollars. [t25:38-25:41]
- Claude model: Opus 4.8. [all Claude frames]

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

1. **Build state-locked wardrobe elements.** Generate the dry and wet character sheets as separate stills, then register each as a named reference element. Via Higgsfield MCP use `show_reference_elements` to list and the Elements/character flow (`show_characters` / media upload + element create) to persist them. Equivalent CLI: render the outfit sheet with `text2image_soul_v2` (or GPT Image 2 image-edit if available) using the existing character sheet + sneakers as references, then save as a reusable reference. Keep one element per state - never try to "wet" a dry reference in the video prompt.

2. **Author the triptych reference sheet with the exact structure above:** neutral gray bg, thin black vertical separators, panel 1 = tight face close-up listing the locked identity features verbatim, panel 2 = headless full-body FRONT in-outfit (explicitly "cropped at the neck, no head or neck visible"), panel 3 = headless full-body BACK, even studio lighting, 16:9. This is a copy-pasteable template - parametrize the identity-feature list and the outfit description.

3. **Maintain a global lighting prefix + per-scene override pattern in our prompt assembly.** Store a default lighting prefix, and allow a scene to declare "for scene N only - override the prefix lighting: <new lighting>" while every other scene inherits the default. This maps cleanly to our shot-list generator: a base prefix string + optional per-scene override field.

4. **Generate coverage, then cut.** For each scene fire multiple distinct camera setups (wide-from-stands, tight leg-tracking, worm's-eye over-the-lens, plus a dedicated product snorricam) as separate Seedance 2.0 renders at 10s / 1080p / 16:9 (or 9:16 for vertical), then stitch the best seconds. Our `seedance-*` skills already produce timestamped multi-beat prompts; add an explicit per-scene "product hero cut" beat where the product is dead-center with motion-blur background.

5. **Engineer match-cuts explicitly.** When chaining scenes, pass the closing action of scene N-1 into the opening-beat instruction of scene N ("match the opening tap to the closing tap of 1C exactly: same hand, same motion"). Encode this as a continuity field in the shot list.

6. **Pre-flight the busy scene and diagnose before re-rolling.** On the first generation of a prop-heavy scene, check the three usual breakages (continuity lighting, hero facing/direction, prop scale+position drift). When text can't pin a layout, switch to a spatial reference (layout map) rather than re-rolling - this is the trick set up at the end of this window and continued next.

7. **Cost discipline matches our CLAUDE.md loop:** stills (~15 credits) are cheap, Seedance clips (~150-330 credits depending on settings) are not - render and approve outfit sheets before spending clip credits, exactly the "images are cheap, videos aren't" rule the creator states. Warn on batch cost before firing.

8. **Note for IP safety:** the headphones are over-ear and unbranded in-frame; keep brand marks off product hero cuts to avoid Seedance IP flags (per our IP filter rules).
