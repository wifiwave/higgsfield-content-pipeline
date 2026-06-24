# DEFINITIVE TECHNIQUE REPORT
## "3-Step Workflow To Make Ultra-Realistic AI Ads" (YouTube id `3rDs6FhFoUQ`)

Source: Higgsfield official tutorial, uploaded 2026-06-22/23. Presenter: Adil. Companion blog/prompt-library authored by Mariam Barova ("Cinematic Ad Prompt Library"). Render stack: Higgsfield web app (GPT Image 2 + Soul Cinema + AI Cast + Cinematic Locations for assets; Seedance 2.0 for video) orchestrated by Claude Opus 4.8 running a custom shotlist skill. All claims below are timestamped to the eight window analyses and the harvested prompt library.

---

## 1. Overview + headline result

The video builds a complete, ~60-second, ultra-realistic cinematic headphones commercial (5 scenes: kitchen, stadium, street, office, street-packshot) entirely inside Higgsfield, with zero live footage. The thesis, stated verbatim at the end: **"the finished ad is just the best few seconds out of 100 tries cut together. That's the whole game. Iteration is the skill."** The method is a 3-stage pipeline: (1) generate, motion-test, and LOCK every asset (product, hero, side characters, locations, props) as reusable named reference Elements; (2) feed a written script + every locked asset + @-names into a custom Claude skill that emits ONE connected shotlist (a single HTML artifact) with a Global Style Prefix glued to every prompt and named/numbered cut-broken 15s prompts; (3) paste each named prompt into Seedance 2.0, diagnose what breaks, send surgical edits back to Claude, re-render, and harvest "keeper phases" across multiple takes.

**Headline numbers (on-screen recap card):** total **56 generations** and **6,725 credits** for the entire finished 5-scene commercial. Per-scene example (Scene 1): 3 prompts -> 9 generations -> keeper phases pulled from 9 different 15-second clips. Quality claim: "8K IMAX commercial" look, "ultra-realistic," "like a car ad." Cost-reframe hook: a single body-rig "snorricam" product shot would cost "a few thousand dollars" with a real rig + operator + a location day; here it is one generation.

---

## 2. The COMPLETE end-to-end workflow (numbered, reproducible)

### STAGE 0 - Setup and organization
1. Create a Higgsfield project (named "HEADPHONES AD"). Build a folder structure FIRST (ASSETS + one folder per scene: KITCHEN, STADIUM, STREET, OFFICE, plus a SCENES board). Rationale: "You're about to make a ton of files; if they're scattered you'll waste half your day digging through images mid-edit." [w01 01:55-02:04]
2. Write the full ad as a one-page script PDF up front (header: "~60 sec . 16:9 . diegetic sound, no music"; a one-line Concept; per-scene INT/EXT beats). One emotional beat per scene. [w04 13:19-13:39]

### STAGE 1 - Build, motion-test, and LOCK every asset
3. **Product sheet (anti-hallucination):** one product photo is not enough ("the model needs to see them from every angle or it'll hallucinate halfway through a scene"). Drop the single headphone image into the GPT Image 2 bar, reference it as `@Image 1`, and generate a multi-view product sheet (front + 3/4). Settings: GPT Image 2 / Auto / High / 2K / batch 4 = +28 credits. [w01 02:04-02:33]
4. **Hero character sheet (identity lock):** use Soul Cinema ("the best model for photorealistic looks"). Ask Claude (Opus 4.8) to write the prompt: "a character sheet of a young man with an expressive face - two panels, close-up and full body - front and back, on a grey background." Gray background = empirically higher win rate (zero clutter). Batch wide (8 images = 1 credit in Soul Cinema), "scroll until the face stops me." [w01 02:53-03:53]
5. **Keep 2+ finalist faces; motion-test before locking.** A face that looks great as a still "might fall apart the moment it moves." Drag candidates onto the Canvas, lay side by side, decide later "with actual footage." [w01 03:53-04:30]
6. **Side characters cheap (triage by narrative weight):** the boss is a side character, so use AI Cast (one prompt -> many styled persona contact sheets: front/back/face). Prompt "An office boss in his 50s with a pot belly, wearing a suit." Bump batch to 10/10 = 1.25 credits (~0.125 cr/image). Cast for the emotional read ("genuinely furious / pure villain," reject "too friendly"). [w02 04:31-05:08]
7. **Locations (make-or-break realism):** use Cinematic Locations. ALWAYS generate at a 3/4 angle, not flat head-on - the angle gives the room depth/parallax that Seedance can "hold onto" when the camera moves = much higher I2V win rate. Lock one look phrase across every location: "bright, clean, high budget commercial vibe." For complex locations, give Claude a 3-word brief ("Running track, 3/4 view, sunny day") and let it expand into a sectioned prompt (FOREGROUND/ROOF, TRACK, FIELD, BACKDROP, LIGHT & SKY, COLOR GRADE, CAMERA & LENS) + hard footer. Keep >=2 winners per location. [w02 05:11-06:04, w03 08:29-09:39]
8. **First real A/B test (controlled):** run a fixed I2V test ("The hero walks into the kitchen, headphones on, dance a little") and swap exactly ONE variable (hero OR location) between renders, nothing else. Judge on the MOVING clip (face visibility + brightness in motion), not the still. Dark locations whose "faces just vanish" lose even if the still looked fine. [w02 06:06-06:50]
9. **Edit the set to fit the planned action (before final animation):** with GPT Image 2 inpainting, mold the location to the blocking ("Clear everything off the kitchen island ... add a gas stove ... remove the TV and put a door there instead. Keep everything else the same."). ~7 credits/edit. [w02 07:07-07:46]
10. **Erase duplicate faces (biggest consistency fix):** a multi-face character sheet renders fine as a still but the video model "doesn't know which face to grab, so it drifts." Send the sheet to GPT Image 2: "Erase the face from the full-body shot on the right panel." Leave exactly ONE face. Do it per character (hero AND boss). [w03 07:55-08:28]
11. **Wardrobe via Claude combinatorics:** ask Claude for "10 casual outfit ideas for this character, each as a prompt" (every prompt MUST lead with an identity-preservation line). Run all 10 in GPT Image 2 (4-up = +28 cr). Then mix-and-match: "Take the shirt from the second look, make it pink, keep the jeans from the first. Combine them into one prompt." [w03 09:58-11:03]
12. **Quality-recovery layer trick (the "credit lifesaver"):** every GPT Image edit softens detail = "flat plastic AI slop." Recovery: open the original high-detail Soul Cinema shot AND the GPT-edited version in any photo editor; Soul Cinema on TOP, edited version UNDERNEATH; mask out only the old outfit so the new outfit shows through. Face/skin/background come from the crisp Soul layer; only the outfit comes from the edit. [w03 11:03-11:55]
13. **Props get still reference sheets only - no motion.** Headphones, sky dancer, sneakers, backpack each get one clean GPT Image 2 reference sheet. "They're objects. They don't perform. The prop sheet's enough." [w03 11:55-12:16]

### STAGE 2 - Script -> connected shotlist (the custom Claude skill)
14. **Never hand-write Seedance prompts.** Open a fresh Claude chat (Opus 4.8, effort High) inside the Higgsfield Claude surface, invoke the custom skill `/seedance-director-shotlist`, and give it exactly THREE inputs: (a) the script PDF, (b) every locked asset image uploaded directly "straight from the canvas" (NOT described in words - "the more you can actually see, the better it writes"), (c) a name for each asset. [w04 12:42-14:00]
15. The skill emits ONE connected shotlist (a downloadable Code/HTML artifact), connected two ways: (i) a **Global Style Prefix** glued to the top of every prompt (change once -> changes everywhere); (ii) **named, numbered prompts** (1A, 1B, 2A...) so you can address Claude "like an editor": "edit prompt 1a, do this" changes only that shot. Each prompt is a 15s shot broken into explicit CUT 1/2/3 beats with lens choices. SFX notes sit UNDER each prompt as a sound-design reference, deliberately excluded from the copied prompt. [w04 14:08-14:54]

### STAGE 3 - Generate, diagnose, fix, harvest
16. **Save assets as Higgsfield Elements with @names that match the Claude references** so that when you paste a prompt containing `@kitchen`, `@hero`, `@moka_cream`, etc., all required images auto-attach (one paste, not ten clicks). [w05 15:09-15:31]
17. Paste each named prompt into Seedance 2.0 and render. Settings: 16:9 / 1080p / 15s / batch 4 / High / audio On = ~135-330 credits/run (discounted batches seen at 720->540). [w05 15:32, w06 21:54, w07 30:44]
18. **Diagnose in three explicit axes - light, camera, content - before re-rolling.** Example Scene 1: wrong light, static camera, overstuffed shot. Fix globally where possible (rewrite the style prefix once for all scenes), surgically where needed (edit one named prompt). [w05 15:36-16:46]
19. **Scene-scoped lighting override:** keep a global prefix for continuity but override ONE scene when the location demands it ("for scene 2 only - override the prefix lighting: bright sunny midday..."). Every other scene inherits the default. [w06 23:09-23:51]
20. **Lock drifting props/wardrobe** mid-build: generate a clean still per drifting prop in GPT Image 2, save as an Element, and tell Claude to "lock @moka_cream and @mug_cream as exact references." For state changes (dry -> sweat-soaked), build a SECOND sheet (`@s_hero_wet`) rather than asking the model to "sweat him up" with words (which makes "the face drip off of him"). "Images are cheap, videos aren't." [w05 17:27-18:49, w06 22:03-23:08]
21. **Choreograph every move by name; "he dances" means nothing to Seedance.** Spell it out: "two head nods, shoulders rolling one at a time, a knee-dip, a finger-snap, a quarter-spin at the door, end on a tap of the ear cup." [w05 19:25-20:07]
22. **The layout-map / schematic trick ("the number one hack to steal"):** when text can't pin geography (hero walks a different direction each take, sky dancer changes size/position), generate a top-down SCHEMATIC in GPT Image 2 ("make a schematic - mark the fire hydrant, lock the skydancer to its right, it should be two times a person's height, on the same line"), tag it `@street_schematic`, and have Claude rewrite the scene around it. Converts a stochastic lottery into a deterministic constraint. [w07 26:47-28:05]
23. **Anchor the subject to a fixed landmark** ("under the tree on the left") and add absolute per-cut continuity locks ("lock the backpack on both shoulders in EVERY single cut"). [w07 28:12-29:23]
24. **Drop the real music track in as an input** and instruct "dance in time with its beat" (tag `@audio_1`, audio toggle On) so moves land on the beat. [w07 30:10-30:44]
25. **Engineer match-cuts across scene boundaries:** open each scene's first cut on the exact pose the previous scene's last cut ended on ("match the closing tap of 1C exactly: same hand, same motion"). [w06 23:58-24:20, w07 32:00-32:14]
26. **Generate coverage, harvest keeper phases, cut on action.** Roll each prompt several times; pull the single best sub-clip from each take (spoon from one, flame from another, pour from a third, sip from a fourth) and join by matching motion across the cut. [w05 18:49-20:27, w06 24:23-25:57]
27. **Assemble on the Project timeline** (color-coded clips Scene 1a/1b/1c, 2, 3, 4, 5, each with an audio waveform), then lay ONE unified music bed over the full cut in post (NOT per clip - the prompt footer forbids per-clip music). [w07 30:51, w08 33:34-34:29]

---

## 3. Every tool / model / feature with EXACT settings

| Tool / model | Role | Exact settings (as shown) |
|---|---|---|
| **Higgsfield web app** | Platform; project "HEADPHONES AD" | Folders ASSETS + per-scene; tabs Elements / Canvas / Chats / AI Director; toolbar Filter/View/Upload/Share |
| **GPT Image 2** (`imageModel=gpt`) | Product sheet, face-erase, outfits, prop sheets, schematic/map, set edits | Auto / High / 2K; batch 1/4 (1 edit = +7 cr) or 4/4 (=+28 cr); tagged NEW; "best model for product editing" |
| **Soul Cinema** (Soul Cinema Studio) | Photoreal hero/character sheet | gray background; batch wide (8 images = 1 credit); "best for photorealistic looks" |
| **AI Cast** | Side-character cast (boss) | 2K; batch 10/10 = 1.25 cr (~0.125 cr/image); returns front+back+face contact sheets per persona; guided "CREATE YOUR SOUL CAST" modal exists but he types a plain prompt instead |
| **Cinematic Locations** | All locations | 2K; batch up to 12 (he over-typed 16/12) = 1.25 cr; ALWAYS 3/4 angle |
| **Seedance 2.0** (`videoModel=seedance_2_0`) | All scene video (I2V) | 16:9 / 1080p / 15s clip cap (8s directed for held packshot) / batch 4 / High / audio On; ~135 cr (1080p) up to ~330-540 cr; discounted batch 720->540 seen |
| **Claude Opus 4.8** | Prompt-writer / shotlist orchestrator | effort **High**; runs inside the Higgsfield Claude surface; emits a downloadable "Shotlist - Code/HTML" artifact |
| **Custom Claude skill** | `/seedance-director-shotlist` (public: `higgsfield-seedance-shotlist-director.skill`) | Free in description; turns script + assets + @names into the connected shotlist |
| **Higgsfield Elements** | Named reusable reference assets | New Element dialog: Name / Description / Category (default Auto) / Upload media; @names must match Claude refs to auto-attach |
| **Canvas** | Side-by-side comparison + "lock winner to top" | per-folder tab |
| **Project timeline** | Built-in assembly strip | color-coded clip blocks + audio waveforms |
| **Basic photo editor** (Photoshop-style) | Quality-recovery layer/mask trick | Soul layer on top, GPT-edit layer underneath, mask out old outfit |
| **Models seen in selector, not chosen** | - | Cinematic Cameras; Higgsfield Soul 2.0; Seedream 4.5 (ByteDance 4K image-edit); Nano Banana Pro (UNLIMITED); Nano Banana 2 (NEW, UNLIMITED) |

**Global style values applied to EVERY prompt:** 8K IMAX commercial; 16:9 widescreen; photorealistic (no 3D render, no game engine); 60:30:10 color ratio (dominant/secondary/accent); physical cine lens; 180-degree shutter motion blur (1/50s at 24fps); 24fps; "No music. No subtitles." (NOTE: this English ad workflow uses 16:9/24fps; the internal sibling skill `shotlist-builder` on disk defaults to Chinese prompts at 21:9/60fps - same architecture, different localization.)

---

## 4. FULL verbatim prompt library (sources labeled)

Sources: **[BLOG]** = harvested from the prompt-library page (`ads-cinema-studio.html`); **[SCREEN]** = read off the video UI in the window analyses; **[CLAUDE-IN]** = the creator's instruction typed to Claude; **[CLAUDE-OUT]** = Claude's returned prompt.

### Stage 1 - asset prompts

**Product sheet** [SCREEN/BLOG, GPT Image 2]
> Make a product sheet with front and 3/4 perspective views of the headphones from @Image 1.

**Hero character-sheet request** [CLAUDE-IN]
> create a prompt for a character sheet of a young man with an expressive face — two panels, close-up and full body - front and back, on a grey background.

**Hero character sheet (Soul Cinema)** [BLOG]
> Cinematic character reference sheet, split-frame layout, photorealistic.
> Left panel — facial close-up: a 20-year-old white American young man, fair skin tone, the entire head fully inside the frame including all the hair, nothing cropped, short curly hair, soft natural freckles across nose and cheeks, real skin texture with subtle pores, calm neutral expression, looking straight into lens. Shot on 85mm portrait lens, shallow depth of field, soft cinematic key light with gentle fill.
> Right panel — full-body front and back views side by side: the same young man shown twice within this panel — on the left, a full-body front view facing the camera; on the right, a full-body back view photographed from directly behind. In both, he stands straight in a normal relaxed pose, arms hanging down at his sides, full height in frame head-to-toe, tall lean build (1.85m), fair skin, short curly hair, same streetwear outfit. The front view shows his face and the front of the garment; the back view shows the back of his head, hair, shoulders, garment seams and the rear of the pants and shoes. Both figures matched in framing, scale and lighting for consistency. Shot on 35mm lens, even full-length lighting.
> Look: clean studio character sheet, plain solid grey background, consistent character across all views, soft diffused cinematic lighting, muted natural color grade, fine detail, true-to-life skin tones, vertical divider lines separating each view.

**Face-erase (consistency lock)** [SCREEN/BLOG, GPT Image 2 edit; run on boss sheet too]
> Erase the face from the full-body shot on the right panel.

**Boss / side character** [SCREEN/BLOG, AI Cast]
> An office boss in his 50s with a pot belly, wearing a suit.

**Athletic outfit edit request** [CLAUDE-IN]
> give me a prompt to edit this character sheet so that he is wearing a blue athletic outfit, with these sneakers.

**Triptych athletic sheet (`@s_hero`)** [CLAUDE-OUT]
> A professional three-panel triptych reference sheet presented on a solid neutral gray background, with panels separated by thin black vertical lines. Image 1 shows the face reference. Left panel: tight close-up headshot preserving green eyes, wavy reddish-brown hair, freckles, small silver hoop earring in left ear; clothing updated to dark navy athletic tank top. Middle panel: full-body FRONT of a headless male figure (cropped at neck, no head/neck visible) in matching navy athletic tank, running shorts, white crew socks, dark blue running sneakers. Right panel: full-body BACK of the same outfit. Clear even studio lighting. Aspect ratio 16:9.

**Wet-state sheet (`@s_hero_wet`)** [CLAUDE-IN]
> same character sheet, post-run, sweaty chest, sweat stains on the shirt.

**Dry/wet usage instruction** [CLAUDE-IN]
> for 2a use the dry @s_hero for the warm-up and run cuts, switch to @s_hero_wet for the final decel-and-stop. that's the only cut where he's soaked.

**Outfit batch request** [CLAUDE-IN]
> Give me 10 casual outfit ideas for this character. Write each as a prompt.

**Example outfit prompt (identity-preserve line leads)** [SCREEN, GPT Image 2]
> Image 1: reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s. Look: lightweight dusty-pink washed cotton T-shirt, relaxed straight-leg faded light-wash denim jeans, black classic canvas high-top sneakers. Dark green washed canvas backpack with patches on both shoulders. No visible brand logos anywhere. Lighting: soft diffused studio light from above-right, subtle shadow on the ground.

**Outfit combine request** [CLAUDE-IN]
> Take the shirt from the second look, make it pink, and keep the jeans from the first. Combine them into one prompt.

**Final hero look (pink)** [BLOG/CLAUDE-OUT]
> three-panel character sheet of the man, keeping his face, curly auburn hair, and identity exactly consistent across all panels. Dress him in the short-sleeve button-down shirt from Image 2 but recolored to a soft pastel pink, worn open over a white ribbed tank top, paired with the light-wash faded blue jeans and black Converse sneakers from Image 1. Left panel: tight front-facing close-up portrait. Center panel: full-body front view, arms relaxed at sides. Right panel: full-body rear view. Even neutral studio lighting, flat light-grey seamless.

**Location request (stadium)** [CLAUDE-IN]
> Give me a prompt for location. Running track. 3/4 view. Sunny day.

**Stadium (Claude-returned, sectioned)** [SCREEN/BLOG] - full text retained in harvest file P9 (FOREGROUND & ROOF / TRACK / FIELD / BACKDROP / LIGHT & SKY / COLOR GRADE / CAMERA & LENS; footer "Photorealistic, ultra high detail, 16:9, no on-screen text, no visible brand logos or advertising, no crowd").

**Kitchen** [SCREEN/BLOG]
> Modern apartment kitchen, 3/4 angle, bright clean daylight, high-end commercial look.

**Kitchen set edit** [SCREEN, GPT Image 2]
> Clear everything off the kitchen island so the top is empty. On the left counter add a gas stove. On the right wall remove the TV and put a door there instead. Keep everything else the same.

**Office** [SCREEN/BLOG]
> Warm color palette office, 3/4 view

**Street** [BLOG]
> Pedestrian street, 3/4 view

**Prop prompt request** [CLAUDE-IN]
> create the prompts for a moka pot and a mug that match the kitchen.

**Moka pot** [SCREEN/BLOG]
> The moka pot - eight-sided, high-gloss black base, matte cream top chamber, black handle and knob, brass safety valve on the lower half. Studio product shot, soft directional light, neutral background, sharp focus.

**Mug** [SCREEN/BLOG]
> A ceramic mug with a reddish-orange pinstripe around the rim. Clean studio light, neutral background, centered, product photography.

(Full backpack, running-shoe, and additional prop prompts retained verbatim in harvest file P12-P15.)

### Stage 2 - element-naming config (Claude names MUST equal Higgsfield Element names)
> @hero (main character) · @boss (side) · @headphones (product, cream w/ orange ring) · @sneakers · @bag · @skydancer (inflatable tube dancer) · @kitchen · @stadium · @street · @office

### Stage 2 - Global Style Prefix (glued to every prompt) [SCREEN, verbatim]
> **Style:** 8K IMAX commercial, 16:9 widescreen. Photorealistic — no 3D render, no game engine.
> **Lighting:** Natural light only — contre-jour backlight, camera on shadow side, atmospheric haze throughout. Key light from sky and windows only. No artificial lightning.
> **Color:** 60:30:10 — dominant / secondary / accent.
> **Camera:** Physical cine lens. 180° shutter motion blur.
> **Skin:** Pore-level realism — vellus hair, asymmetric moles, capillary flush, pore-shadow matching on-set light.
> **Acting:** Hollywood — micro-pauses before reactions, precise eye-line, living eyes with catch-lights, chest rise from breathing. Characters never standing, always reacting.
> **Physics:** Gravity and inertia respected — mass has real weight, correct contact shadows. No floating props.
> **Composition:** Rule of thirds + golden ratio. Every person moving from frame one.
> **Continuity:** Characters, props, environment identical across every cut. No identity drift.
> **Technical:** 24fps smooth motion. 8K detail. No jitter.
> **Audio:** Diegetic dialogue and environmental SFX only. No music. No subtitles.

### Stage 3 - surgical edit instructions to Claude [CLAUDE-IN, verbatim]
- Global lighting fix: "change the style prefix for the whole shotlist - kill the contre-jour and shadow-side framing, go soft even daylight lit from the camera side, bright and clean. apply to every prompt."
- Edit 1A: "edit prompt 1a - open behind him and ease around to profile as he walks to the stove, no static wide. and cut the coffee down to a quick 3-stage jump-cut tease - set the moka, it gurgles, he pours and sips."
- Add 1B montage: "add intermediate prompt 1b - turn the coffee into a fast-cut montage. high angle close-up straight down on the moka. worm's-eye from burner level looking up as the flame catches. tight on the pour. the sip. cut fast, make him feel the music. lock @moka_cream and @mug_cream as exact references."
- Rewrite 1C exit: "rewrite prompt 1c - the exit. he packs the sneakers into the bag, zips it, then dances to the door. add dance moves: two head nods, shoulders rolling one at a time, a knee-dip, a finger-snap, a quarter-spin at the door. keep it loose, keep it fun. end on a tap of the ear cup."
- Scene-2 lighting override: "for scene 2 only - override the prefix lighting. bright genuinely sunny midday, strong direct sun high and frontal behind the camera, deep blue sky, crisp hard-edged shadows on the track, saturated color."
- Rework 2A->2B: "rework 2a - kill the warm-up. match the opening tap to the closing tap of 1c exactly: same hand, same motion, so it match-cuts clean. Give me broadcast-style wides from the stands, tight tracking shots of his legs driving, and a worm's-eye view right from track level where he sprints straight over the lens. save it as 2b."
- 2C product hero: "add a version - 2c. keep the same opening and closing tap. swap the middle for a single body-rig snorricam locked on the right ear cup: camera bolted to his body, the headphones rock-solid dead center, everything behind him ripping past in motion blur."
- Schematic: "make a schematic - mark the fire hydrant, and lock the skydancer to its right, it should be two times a person's height, located on the same line."
- Street rewrite: "rewrite the street prompt on this schematic. lighting is bright midday, overhead sun, short hard shadows underfoot -- no sunset, it's the same morning as everything else. hero moves left to right, dancing, road on his left and the brick building on his right, camera following, pedestrians and traffic throughout."
- Per-cut choreography + music: "Cut 1: Slow head-bob ... Cut 2: Sharp footwork -- skips, stomps, quick weight shifts. Cut 3: Locking style -- arms snapping into frozen geometric poses. Cuts 4-5: Hip-hop ... add the music track as an input -- @audio_1 and have the hero dance in time with its beat. cut 6 -- drop the camera low and tilt up, so the skydancer towers writhing over his shoulder behind him."
- Edit 4A office: "edit 4a -- open on a tap that matches the last cut of Scene 3 exactly, same pose, so it match-cuts clean. then he pushes through the office door, camera following him in. he's dancing the whole way: two head nods, a shoulder roll, a dipping step, a knee lift, a finger snap, landing on a smirk."
- Scene 5 packshot: "For scene 5 - make wide, eye-level shot. The boss—headphones on, suit rumpled—doing a loose full-body wave dance right next to the skydancer. Passersby smiling. Lock him to the right of skydancer using the scene-3 schematic."

(The complete, multi-cut Stage-3 scene prompts P16-P25, including the full kitchen 1A/1B/1C, stadium 2A/2B/2C, street, office, and packshot CUT-by-CUT blocks, are retained verbatim in the harvest file at `research/analysis/harvest-3rDs6FhFoUQ.md`.)

---

## 5. Pro tips, tricks, and consistency techniques

1. **Product sheet from one photo** prevents mid-scene product hallucination (front + 3/4 multi-view).
2. **Gray background = higher win rate** for character sheets ("zero clutter competing with the character").
3. **Batch wide because it's cheap** (8 images = 1 credit in Soul Cinema); volume-then-curate.
4. **Keep 2+ finalists and motion-test before locking** ("a face that looks great as a still might fall apart the moment it moves").
5. **Triage effort by narrative weight** - hero gets Soul + careful sheet; boss gets a cheap AI Cast batch.
6. **3/4 location angle, never flat head-on** - depth/parallax = higher I2V camera-move win rate (THE most reusable location lever).
7. **Lock one look phrase across all locations** ("bright, clean, high budget commercial vibe").
8. **Controlled A/B - change ONE variable at a time** and judge on the moving clip, not the still.
9. **Erase duplicate faces** so the video model has exactly one face to lock onto (the single biggest still-to-video consistency fix).
10. **Identity-preservation line at the top of every wardrobe prompt** carries the same person across N outfits.
11. **Quality-recovery layer/mask** (Soul on top, GPT-edit underneath, mask only the outfit) defeats the "flat plastic AI slop" softening that every GPT edit introduces.
12. **Props get still sheets only, no motion.**
13. **Never hand-write Seedance prompts** - drive them from a purpose-built Claude skill that encodes "how Seedance wants a shot described, what holds vs breaks consistency."
14. **Feed Claude three inputs: script PDF + uploaded assets (not described in words) + a name per asset.** "The more you can actually see, the better it writes."
15. **One connected shotlist with a Global Style Prefix** = change look once, propagate everywhere.
16. **Name + number every prompt (1A, 1B...)** to edit one shot surgically "like an editor."
17. **@-handle every recurring entity** with a fixed physical description; **name Higgsfield Elements identically** so prompts auto-attach references on paste.
18. **Cut-broken 15s prompts (CUT 1 wide 28mm -> CUT 2 medium 50mm push-in -> CUT 3 tight 85mm insert)** read as cinema, not an AI moving-portrait.
19. **SFX under the prompt as a sound-design map, NOT inside the copied prompt.**
20. **Scene-scoped lighting override** (global prefix + per-scene override) serves both interior calm and harsh midday.
21. **Two-state reference rule** - build a second sheet for a visible state change (dry/wet); never "transform with words." "Images are cheap, videos aren't."
22. **Choreograph move-by-move** - generic "he dances" produces "mushy" flailing; name every move in sequence.
23. **The layout-map / schematic trick** (the headline hack) - a GPT Image 2 top-down map locks position + scale "right take after take"; tag it `@street_schematic` and rewrite the scene around it.
24. **Anchor the subject to a landmark** + **absolute per-cut continuity locks** ("backpack on both shoulders in EVERY cut").
25. **Drop the real music track in as input** and lock dance to its beat (the deliberate exception to "no music").
26. **Match-cut across scene boundaries** - open each scene on the prior scene's closing pose.
27. **Generate coverage, harvest keeper phases, cut on action.** The deliverable is curated best-seconds, not one render.
28. **Dedicated product hero cut** (snorricam locked on the product) = "the shot your eye goes straight to."
29. **Mirror an in-frame physical reference for natural motion** (boss dances like the inflatable tube man) - produces believable, on-theme choreography and the visual joke.
30. **Iterate ONE prompt 3x rather than fighting 3 separate prompts** when a scene needs many cuts.
31. **Cost reframe as the persuasion hook** ("a body rig + operator + a location day = a few thousand; here I just generated it").

---

## 6. Pitfalls / failure modes / credit-burn traps

- **One product image** -> mid-scene product hallucination. Build the multi-view sheet first.
- **Scattered files** -> "waste half your day digging." Organize folders before generating.
- **Cluttered (non-gray) character backgrounds** -> lower usable win rate.
- **Picking one face from stills** -> "falls apart the moment it moves." Motion-test 2+.
- **Flat head-on location plates** -> poor camera-move win rate.
- **Dark / shadow-heavy locations** -> "faces just vanish" once animated even if the still looked fine.
- **Changing multiple variables between comparison renders** -> can't attribute the difference.
- **Animating a location that doesn't support the blocking** -> the animation "fights the set." Pre-edit the set.
- **Multi-face character sheets** -> video face-drift; erase to one face.
- **GPT-edit softening** -> "flat plastic AI slop"; recover detail via the layer/mask composite.
- **THE CREDIT-BLEED TRAP** (explicitly named): opening Seedance and typing from scratch -> overload -> hate it -> tweak -> re-run -> "20 generations later you spend a fortune and your initial idea is a mess." The whole shotlist system exists to prevent this.
- **Describing assets in words instead of uploading them** -> "generic" prompts (the part most people skip).
- **Not naming assets** -> can't auto-attach references, can't address shots individually.
- **Juggling 20 loose chats** -> loses the style<->per-shot connection.
- **Expecting first-try success** - "it rarely does."
- **Static camera** = AI tell; **generic "dance"** = mushy flailing.
- **Prop/wardrobe drift across takes** (moka, mug, sneakers, shorts, backpack) - lock each with a reference + per-cut lock line.
- **Transforming state with words** (dry->wet) -> "the face drips off of him." Build a second sheet.
- **Brute-forcing geometry** (20 generations to fish a few seconds) -> burns credits. Use a map.
- **Subject drift with no spatial anchor** -> pin to a landmark.
- **Self-generated clashing per-clip soundtracks** -> hard-code "No music" in the footer; lay ONE bed in post.
- **Cost reality:** 56 generations / 6,725 credits for a finished 5-scene ad. Expect many discarded takes; do NOT expect one-shot success.

---

## 7. All numbers

| Metric | Value | Source |
|---|---|---|
| Total generations (whole ad) | **56** | w08 recap card |
| Total credits (whole ad) | **6,725** | w08 recap card |
| Avg credits/generation | ~120 (mix of stills + clips + retries) | derived |
| GPT Image 2 single edit (1/4) | **+7 credits** | w02/w03/w07 |
| GPT Image 2 batch of 4 (4/4) | **+28 credits** (= 7 x 4) | w01/w03/w05 |
| Soul Cinema | **8 images = 1 credit** | w01 |
| AI Cast per image | **~0.125 credits** (10/10 = 1.25) | w02 |
| Cinematic Locations batch | **1.25 credits** (batch ~12-16) | w02 |
| Seedance 2.0 per run (1080p/15s/16:9) | **~135 credits**; up to **330**; batch discount **720 -> 540** | w05/w06/w07/w08 |
| Scene 1 | 3 prompts, 9 generations, keeper phases from 9 clips | w05 |
| Scene 1B coffee montage | keeper phases from 4 different videos | w05 |
| Scene 1C exit | keeper phases from 3 takes | w05 |
| Scene 2 | 3 prompts (2A/2B/2C) -> 6 videos into the cut; 2B = 5 cuts | w06 |
| Scene 3 | 6 cuts, iterating ONE prompt 3 times | w07 |
| Brute-force baseline avoided | "20 generations to fish a few good seconds" | w07 |
| Script target | ~60 sec, 16:9, diegetic, no music | w04 |
| Per-prompt shot duration | 15s clip cap (8s directed for held packshot) | w04/w08 |
| Color ratio | 60:30:10 | all |
| Frame rate / shutter | 24fps / 180-degree shutter (1/50s) | all |
| Aspect ratio | 16:9 landscape (NOT our 9:16 default) | all |
| Resolution | stills 2K; video 1080p; detail target "8K IMAX" | all |
| Named asset handles | 10 (@hero @boss @headphones @sneakers @bag @skydancer @kitchen @stadium @street @office) | w04 |
| Reference sheets for Scene 2 hero | 2 (@s_hero dry, @s_hero_wet) | w06 |
| Production-budget slider (cosmetic, in AI Cast modal) | $10M | w02 |
| Claude model | Opus 4.8, effort High | all |

---

## 8. HOW WE REPLICATE AT EQUAL OR HIGHER LEVEL

Mapped to our Higgsfield MCP tools (`mcp__claude_ai_Higgsfield__*`), the `higgsfield` CLI, and our skills. The single biggest gap: we have no `seedance-director-shotlist` skill (confirmed - `ls ~/.claude/skills/` has 19 seedance/higgsfield skills but not this orchestrator). That is the headline build.

1. **Build a `seedance-director-shotlist` skill (the orchestration layer we lack).** It ingests a script + uploaded asset images + @names and emits ONE connected shotlist artifact with a Global Style Prefix + named/numbered, cut-broken 15s prompts. The on-disk `shotlist-builder` (at `research/resources/shotlist-builder-unzipped/`) is the proven source-of-truth architecture (4-phase stateful loop: read script -> request assets and STOP -> spatial blocking via top-down schema -> generate HTML shotlist). Port it to English/16:9/24fps and ship into `~/.claude/skills/` + this repo's `examples/prompts/` + `playbook/`.

2. **Ship the verbatim Global Style Prefix as a reusable template** (8K IMAX, 16:9, no-3D/no-game-engine, 60:30:10, 180-degree shutter, 24fps, pore-level skin, physics/continuity locks, "No music. No subtitles."). One edit re-grades the whole film. Add a `--scene-override` lighting field so a single scene can override while others inherit. Maps to our 7-part still framework + the "NO MUSIC / diegetic only" footer we already mandate.

3. **Asset pipeline via MCP:** product sheet = `media_upload_widget` (local) or `media_import_url` (web) -> `generate_image` with GPT Image 2 ("product sheet, front + 3/4 perspective"), 2K/High/batch 4 (~28 cr). Hero = Soul Cinema family via `generate_image` (or `text2image_soul_v2`/`soul_cinema_studio`) on gray, batch wide. Side characters = AI Cast batch 10 (~1.25 cr). Locations via Cinematic Locations, ALWAYS appending "3/4 angle, bright, clean daylight, high-end commercial look." Use `models_explore(action:'recommend')` to confirm exact model slugs. Closest existing analog skill: `higgsfield-product-photoshoot`.

4. **Element-naming registry.** Save every locked asset as a Higgsfield Element with a stable `@name` (via `show_reference_elements` / `media_upload` + element create) and have the shotlist author embed the same handles so attachment is automatic on paste. Extend our `SOUL_ID.txt` convention to a per-project `ELEMENTS.md` mapping `@name -> media_id`.

5. **Two-model split discipline (build into the skill):** GPT Image 2 (`generate_image`) for all stills/props/edits/schematics (cheap, controllable); Seedance 2.0 (`generate_video`) for motion only (expensive). Establish the look in stills, lock as references, then animate. Mirrors our CLAUDE.md "stills ~15 cr, clips ~150 cr - approve stills before spending clip credits."

6. **Add a quality-recovery composite step we currently lack.** After any GPT Image edit on a Soul Cinema source, automate the layer/mask recovery: `remove_background` on the new-outfit edit -> alpha-composite back onto the original Soul shot (ImageMagick/ffmpeg), or a scripted mask. Higher fidelity than re-prompting; directly fights the "flat plastic" softening.

7. **Two-state reference rule + per-cut continuity locks** as skill defaults: generate dry/wet (or any state-change) as separate Elements, never transform with words; emit "lock @X on ... in EVERY single cut" lines automatically for wardrobe/props the script flags as continuity-critical.

8. **The layout-map / schematic generator (highest-leverage continuity lever).** Add a skill step that, for any scene with 2+ characters or a key prop on a surface, first generates a top-down schematic via `generate_image` (GPT Image 2, 2K, batch 4, ~7 cr) using the pattern "make a schematic - mark [landmark], lock [subject] to its [side], [N] times a person's height, on the same line," registers it as `@<scene>_schematic`, and references it in every cut. 7-credit maps steer 540-credit batches = cost-optimal. The on-disk skill's SPATIAL_BLOCKING.md already specifies the SVG schema approach to port.

9. **Choreography-not-verbs enforcement** in our `seedance-*` motion prompts: never "he dances," always a numbered physical sequence (head nods x2, shoulder roll, knee dip, finger snap, quarter-spin, ear-cup tap). Fold into our existing timestamped micro-beat framework.

10. **Match-cut + beat-sync fields.** Encode a continuity field: open each scene on the prior scene's closing pose. Add the deliberate-music exception to our "NO MUSIC" rule: supplying ONE intentional track as a generation input (via `media_upload`/`media_confirm` type file, referenced `@audio_1`, audio toggle On) for beat-synced dance is allowed; the rule remains for avoiding clashing AUTO-generated scores.

11. **Generate-N-then-harvest + cost budgeting.** Budget ~3x over-generation per prompt; add a `keepers/` subfolder per scene; concat with cut-on-action via our ffmpeg recipe (re-encode if cut points freeze). Gate big batches with `balance` / `show_plans_and_credits`; warn before a batch exceeds balance. Plan ~135-330 cr per Seedance run and ~6-7K credits for a finished 5-scene ad.

12. **Mark extreme-detail shots "re-roll first"** in the shotlist (extreme CUs, odd FOV angles like a 12-degree moka or 18-degree headphone cup are the riskiest to come back soft/warped).

13. **Aspect-ratio guard.** This ad is 16:9; our default workspace is 9:16. The skill must take aspect as an explicit per-deliverable parameter, never assume.

14. **Run the orchestrator on Opus 4.8 at High effort, never downgraded** - matches the creator's setup and our build-quality bar.

---
Source files: 8 window analyses `research/analysis/windows/3rDs6FhFoUQ__w01..w08.md`; harvest `research/analysis/harvest-3rDs6FhFoUQ.md` (full verbatim prompt library); transcript `research/transcripts/3rDs6FhFoUQ-full.txt`; on-disk reference skill `research/resources/shotlist-builder-unzipped/shotlist-builder/`.
