# 3rDs6FhFoUQ__w03 - Erasing face for consistency + wardrobe/outfit edit + props (07:46-12:16)

Source video: "3-Step Workflow To Make Ultra-Realistic AI Ads" (id 3rDs6FhFoUQ). This window covers asset-finishing: locking the face for video consistency, building remaining locations, dressing the hero with a real outfit, a quality-recovery photo-edit trick, and prop reference sheets. The product being built is a "HEADPHONES AD" (project name visible in the Higgsfield breadcrumb top-left throughout).

## What happens (chronological, timestamped)

- **07:46-07:53** [host on camera] Transition line: "location is locked." Sets up a pro tip "learned the hard way" - after enough generations you start spotting the same problem before it bites you.
- **07:55-08:05** Pulls up the **character sheet** (the split-frame reference sheet built earlier: a facial close-up on the left + full-body front/back on the right). The problem: **multiple faces in one image**. Looks fine as a still, but when you animate later "the video model doesn't know which face to grab, so it drifts." (08:01-08:05)
- **08:07-08:12** The fix: bring the character sheet over to **GPT Image 2.0** and instruct it to erase the duplicate face. On-screen the Higgsfield generation bar shows the prompt being typed against model **GPT Image 2**, settings `Auto / High / 2K`, batch `1/4`, cost `+7` (08:13-08:16). The three-panel hero sheet is shown: face close-up | full-body front (face highlighted/targeted with a green glow) | full-body back.
- **08:16-08:20** Result: the duplicate face on the full-body front panel is erased - "one face to lock onto and he's all set." Now only the left close-up carries the face.
- **08:20-08:26** Repeats the exact same erase for **the boss** character (the older man in suit - left cluster of panels). "Attach the image and do it again. Now both faces are locked." (08:26-08:28) Both hero and boss reference sheets now have a single locked face each.
- **08:29-08:38** Builds the remaining locations the same loop as the kitchen earlier: generate, keep the best onto the canvas. Mentions "the cannabis" (auto-caption mishear; he is naming locations) -> the **stadium**.
- **08:38-08:44** Admits he didn't want to handwrite a cinematic stadium prompt from scratch, so he didn't. He gives **Claude** three things: "**Running track, 3/4 view, sunny day.**" The Claude composer (model **Opus 4.8**) shows the typed instruction "Give me a prompt for location. Running track. 3/4 view. Sunny day." attached above a previously generated full character-sheet prompt (08:42-08:47).
- **08:48-08:53** Calls out the **3/4 view** trick (same as the kitchen): generate the location at an angle for a better hit rate.
- **08:54-09:04** Claude returns a full detailed location prompt (track + field + light description). Reads back on screen as a structured multi-section prompt (FOREGROUND & ROOF, THE TRACK, THE FIELD, THE BACKDROP, THE LIGHT & SKY, COLOR GRADE, CAMERA & LENS). Result: "Perfect green field, red track, clean light."
- **09:04-09:13** Generates the stadium in Higgsfield (the **STADIUM** asset folder fills with ~12 wide track-and-field establishing shots). Brings two favorites to the canvas. The Higgsfield prompt bar shows "A cinematic wide establishing shot of a quiet open-air track-and-field st..." (09:04-09:07).
- **09:13-09:24** Doesn't trust the still - tests it. Uses the same character sheet, both stadium options, one simple I2V line: "**He runs along the track and headphones.**" Two test clips render (curly-haired hero running on track, one with headphones).
- **09:24-09:39** Picks the **first** option - brighter light, better for a "morning scene." Moves winner to the top. Locked.
- **09:39-09:51** Then the **street corner** and the **office** - same process for each: generate a couple options, keep favorites on canvas, test, lock. (OFFICE asset folder + a @STREET board are shown side by side at 09:48; the office prompt bar reads "Warm color palette office, 3/4 view".)
- **09:51-09:58** Pro-tip rationale: testing every location feels slow but is not - it's how you avoid wasting credits later generating full scenes with the wrong assets.
- **09:58-10:09** Wardrobe transition: through every test the hero has been in a plain black outfit (fine for tests). Now everything is locked, time to give him a real look.
- **10:11-10:24** Opens **Claude**, drops in an image of the character, and types: "**Give me 10 casual outfit ideas for this character. Write each as a prompt.**" (visible in Opus 4.8 composer with the hero close-up + black-outfit thumbnail attached, 10:18-10:21).
- **10:24-10:33** Claude returns 10 detailed outfit prompts, each with a face/identity preservation line. He runs all 10 in **GPT Image 2.0** to compare. On-screen: a 4-up batch with "Image" mode, **GPT Image 2**, **2K**, **High**, `4/4`, **GENERATE +28**; the prompt for one outfit is fully readable (10:29-10:31). The **HERO** asset folder fills with ~36 outfit renders (each a face-close + front + back triptych).
- **10:34-10:41** "So many decent looks. Honestly, I probably wear half of these myself." He likes the **top in one** look and the **jeans in another**.
- **10:41-10:55** Refuses to settle. Types to Claude: "**Take the shirt from the second look, make it pink, and keep the jeans from the first. Combine them into one prompt.**" (visible with two outfit thumbnails attached, 10:47-10:52). Claude starts "Analyzing image..." and writes a combined prompt.
- **10:55-11:03** Result: pink shirt, white tee, the jeans. "Now here's the guy." (Final outfit triptych: pink camp-collar shirt over white tee + light-wash baggy jeans, front + back.)
- **11:03-11:28** Last pro-tip (the credit/quality "lifesaver"): every time you edit an asset, **the quality takes a hit.** The character was built in **Soul Cinema** (crisp, skin texture intact). Running it through **GPT Image** for the outfit edits **softened everything** - "exactly how you get that flat plastic AI slop look." Goal is keeping it real.
- **11:28-11:55** The recovery play, shown in a **photo editor** (Photoshop-style left toolbar, layers): take your **original high-detail Soul Cinema shot** and your **newly edited GPT Image version**, pull both into any basic photo editor. Layout: **Soul shot on top, edited version underneath.** **Mask out the old outfit on the top layer** so the new outfit shows through from below. The face, skin, and background all come from the original Soul Cinema layer; only the outfit comes from the edit. On-screen the editor shows two stacked rows labeled **SOUL CINEMA** (black outfit) and **GPT IMAGE 2** (pink outfit); a green mask overlay paints the face+outfit region (11:46-11:50), then the composited result (pink outfit on the high-detail face) is shown (11:50-11:55).
- **11:55-12:09** Last, the **props**: the "sky dancer" (the wacky-inflatable tube-man toy), the sneakers, the backpack - they repeat across scenes, so **each gets a clean reference sheet in [GPT Image] 2.0.** No motion twist on props: "They're objects. They don't perform. The prop sheet's enough." On-screen a **PROPS** board (under @HEADPHONES) holds four prop reference sheets stacked: headphones, the tube-man dancer, sneakers (6-angle sheet), green backpack (front + back).
- **12:09-12:16** Wrap: "That's everything built, tested, and locked. Now we turn it into videos." (Hand-off to the video-generation window.)

## Tools / models / features used (exact names)

- **GPT Image 2** / "GPT Image 2.0" - the image edit + generation model used for the face-erase, all outfit renders, and prop reference sheets. UI label in the Higgsfield generation bar reads exactly **"GPT Image 2"** (08:13, 10:29, 11:57 spoken "2.0").
- **Soul Cinema** - the model the original high-detail character was built in (named at 11:11-11:14; appears as a layer label **"SOUL CINEMA"** in the photo editor at 11:43).
- **Claude** with model **Opus 4.8** (model selector reads "Opus 4.8" in the composer, footer "Claude is AI and can make mistakes. Please double-check responses.") - used to author the location prompt and the 10 outfit prompts and the combined outfit prompt. (08:42, 10:18, 10:47)
- **Higgsfield** web app - project **"HEADPHONES AD"**; asset folders **HERO**, **STADIUM**, **OFFICE**, **@STREET**, **PROPS** (breadcrumb path e.g. `All / ASSETS / HERO`). Top toolbar: **Filter**, **View**, **Upload**, **Share**. Per-asset tabs: **Elements**, **Canvas**, **Chats**, **AI Direct...** (AI Director).
- **Seedance** (implied) - the I2V video test of the stadium ("He runs along the track and headphones"); model not explicitly labeled in this window but is the video step.
- **A basic photo editor** (Photoshop-like) - used for the mask/layer outfit-swap recovery trick. Host says "any basic editor works just fine."

## Exact settings & parameters

- **GPT Image 2 generation bar (face erase, 08:13-08:16 + 08:25 confirm):** mode **Image**, model **GPT Image 2**, **Auto**, **High**, **2K**, batch count **1/4**, credit cost **+7**.
- **GPT Image 2 generation bar (10 outfits batch, 10:29-10:31):** mode **Image**, model **GPT Image 2**, **Auto**, **High**, **2K**, batch count **4/4**, credit cost **+28** (= 7 credits x 4 images).
- **Claude model:** Opus 4.8 (selector visible in composer).
- **Aspect ratio of generated stills:** stadium/location prompt explicitly specifies **16:9**; outfit/character sheets are studio triptych (face close + full-body front + back) on plain solid grey background.
- **Photo-editor layer order:** Soul Cinema shot = TOP layer (mask out old outfit), edited GPT Image version = BOTTOM layer (new outfit shows through).
- **Props:** generated as still **reference sheets only** in GPT Image 2 - **no I2V / no motion** applied.

## Verbatim prompts / on-screen text

**[ON-SCREEN] GPT Image 2 face-erase prompt (08:13-08:16):**
> Erase the face from the full-body shot on the right panel.

**[ON-SCREEN] Host's instruction typed to Claude for the location (08:42-08:47):**
> Give me a prompt for location. Running track. 3/4 view. Sunny day.

**[ON-SCREEN] Claude's returned location prompt (stadium), read across 08:54-09:24 (full transcribed):**
> A cinematic wide establishing shot of a quiet open-air track-and-field stadium on a city riverfront, early morning around 8-9 AM. The view is taken from the shaded upper grandstand, looking out across the track and field toward the water and a distant skyline. Almost empty and still.
>
> THE FOREGROUND & ROOF: in the top of the frame, the underside of a large dark cantilever grandstand roof with an exposed steel lattice truss structure cuts across the shot, framing the scene and casting the near seating in cool shadow. Below it, long curving rows of empty grandstand seats (muted gray and dark tones) sweep down toward the track, catching warm light at the edges.
>
> THE TRACK: a classic warm terracotta / brick-red all-weather running track with crisp white lane lines, curving around the field. Faint painted lane numbers. A couple of tiny distant figures stand on the track for scale. Clean and well-kept.
>
> THE FIELD: a large lush green natural-grass field inside the track, freshly mowed with subtle mowing patterns and white markings, with tall white rugby/football goalposts standing on the grass. A low dark electronic scoreboard sits at the far end.
>
> THE BACKDROP: beyond the far side, a calm wide river separates the stadium from a distant urban skyline - a long row of tall high-rise apartment towers and low-rise buildings along the far bank, softened by morning haze. A tall stadium floodlight tower rises near the center against the sky. Green trees line the waterfront.
>
> THE LIGHT & SKY: soft, bright, hazy morning light, warm and diffused, with gentle low-angle sun creating soft long shadows and a luminous bright sky near the horizon. A high pale-blue sky with thin wispy clouds. Fresh, calm, peaceful early-morning atmosphere.
>
> COLOR GRADE: a neutral, naturalistic cinematic grade - warm sunlight with balanced, slightly muted color, gentle low contrast, soft lifted blacks, subtle film-like halation in the bright hazy areas, restrained saturation, and a calm warm-neutral white balance. Real photochemical film-stock feel, understated and true-to-life, lived-in and documentary-realistic - not a glossy ad look.
>
> CAMERA & LENS: shot on a high-end cinema camera (ARRI / large-format look) with a clean spherical prime, wide establishing framing, slightly elevated angle from the stands, deep focus, subtle natural lens character and mild vignetting, no distortion.
>
> Photorealistic, ultra high detail, 16:9, no on-screen text, no visible brand logos or advertising, no crowd.

**[ON-SCREEN] Higgsfield stadium generation prompt (truncated in UI, 09:04):**
> A cinematic wide establishing shot of a quiet open-air track-and-field st...

**[ON-SCREEN] Office generation prompt (09:48):**
> Warm color palette office, 3/4 view

**[SPOKEN] Stadium I2V test line (09:20-09:22):**
> He runs along the track and headphones.

**[ON-SCREEN] Host's instruction typed to Claude for outfits (10:18-10:21):**
> Give me 10 casual outfit ideas for this character. Write each as a prompt.

**[ON-SCREEN] One of Claude's outfit prompts as run in GPT Image 2 (10:29-10:31):**
> Image 1: reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s.
> Look: lightweight dusty-pink washed cotton T-shirt, relaxed straight-leg faded light-wash denim jeans, black classic canvas high-top sneakers (kedy). Dark green washed canvas backpack with patches on both shoulders. No visible brand logos anywhere.
> Lighting: soft diffused studio light from above-right, subtle shadow on the ground.

**[ON-SCREEN] Claude's "Outfit 10" prompt (10:50, fully readable):**
> Outfit 10 - sage linen camp shirt
> Image 1: reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s.
> Look: sage-green washed linen short-sleeve camp-collar shirt worn open over a white cotton tank, ecru off-white straight-leg denim jeans, tan leather fisherman sandals. No visible brand logos anywhere.
> Lighting: soft diffused studio light from above-right, subtle shadow on the ground

**[ON-SCREEN] Host's combine-outfit instruction to Claude (10:47-10:52):**
> Take the shirt from the second look, make it pink, and keep the jeans from the first. Combine them into one prompt.

**[ON-SCREEN] Claude's combine reply opening (10:52):**
> Here's the prompt:
> Three-panel character sheet of the man, keeping his face, curly auburn hair, and identity exactly consistent [animal panels]

**[ON-SCREEN] Photo-editor layer labels (11:43-11:55):**
> SOUL CINEMA
> GPT IMAGE 2

**[ON-SCREEN] Props board (11:57-12:09):**
> PROPS  (under project tag @HEADPHONES) - four reference sheets: over-ear headphones; inflatable tube-man "sky dancer"; running sneakers (6-angle sheet); green backpack (front + back).

## Techniques & pro tips (the replicable craft - how AND why)

1. **Erase duplicate faces before animating (the single biggest tip here).** A multi-face character sheet (close-up + full-body) renders fine as a still, but a video model "doesn't know which face to grab, so it drifts." Fix: send the sheet to GPT Image 2 and prompt "Erase the face from the full-body shot on the right panel," leaving exactly **one face** for the I2V model to lock onto. Do it per character (hero AND boss). (07:55-08:28)
2. **Outsource prompt-writing to Claude with a 3-word seed.** Instead of handwriting a cinematic location prompt, give Claude minimal direction ("Running track, 3/4 view, sunny day") and let it expand into a fully-structured prompt with named sections (FOREGROUND/ROOF, TRACK, FIELD, BACKDROP, LIGHT & SKY, COLOR GRADE, CAMERA & LENS) and a hard footer (16:9, no text, no logos, no crowd). (08:38-09:04)
3. **Generate locations at a 3/4 (angled) view, not flat-on, for a better hit rate.** Repeated trick across kitchen, stadium, and office. (08:48-08:52, 09:48)
4. **Test-clip every locked still before committing to full scenes.** "I don't trust the still. I test them." One simple I2V line on the character + candidate background reveals which still actually animates well, so you don't waste clip-level credits later on the wrong asset. Feels slow, saves credits. (09:13-09:58)
5. **Pick the winner by light/time-of-day fit, not just looks.** Chose the brighter stadium because the scene is a morning scene "so it has to feel like morning." (09:24-09:31)
6. **Use Claude to mix-and-match outfit elements.** Generate 10 outfit prompts -> run all in GPT Image 2 -> then refine combinatorially ("shirt from the second look, make it pink, keep the jeans from the first, combine into one prompt") instead of settling for any single full look. (10:11-10:55)
7. **Always carry an identity-preservation line in every outfit prompt.** Each outfit prompt begins with "reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s." This is what keeps the same person across 10 wardrobe variants. (10:29, 10:50)
8. **The quality-recovery layer trick (the "lifesaver for your credits").** Editing an asset through GPT Image softens detail (the flat-plastic AI-slop look). Recovery: open both the original **Soul Cinema** shot and the **GPT Image** edit in any photo editor, put Soul Cinema on top, mask out only the old outfit so the new outfit shows through from the bottom layer. Result keeps the crisp original face/skin/background, takes only the outfit from the edit. (11:03-11:55)
9. **Props get still reference sheets only - no motion.** Recurring objects (headphones, tube-man, sneakers, backpack) each get a clean GPT Image 2 reference sheet. "They're objects. They don't perform. The prop sheet's enough." Saves credits and avoids needless motion artifacts. (11:55-12:09)

## Pitfalls / failure modes / what NOT to do

- **Multi-face character sheets cause video face-drift.** Leaving more than one face in a reference image makes the I2V model pick inconsistently. Erase down to one. (08:01-08:05)
- **Editing degrades quality - the "flat plastic AI slop" trap.** Each GPT Image edit pass softens skin texture and detail. Don't ship the GPT-edited image directly when the source was a high-detail Soul Cinema render; recover detail via the mask/layer composite. (11:08-11:27)
- **Don't handwrite complex cinematic prompts from scratch** when an LLM (Claude) can expand a short brief into a far more detailed, structured prompt. (08:38-08:41)
- **Don't trust a still that hasn't been motion-tested** - generating full scenes on an un-tested background wastes a "ton of credits later." (09:51-09:58)
- **Don't waste motion/video credits on props** - static objects only need a reference sheet. (12:04-12:09)
- **Generating locations flat-on (vs 3/4)** lowers the hit rate. (08:48-08:52)

## Numbers

- **GPT Image 2 single edit (face erase): +7 credits** (1 of 4 batch). (08:13)
- **GPT Image 2 batch of outfits: +28 credits for 4 images** (= 7 credits/image x 4). (10:29-10:31)
- **10 outfit prompts** generated, run all 10 in GPT Image 2. (10:24-10:33)
- **2 stadium options** brought to canvas; **1** I2V test winner picked (the first/brighter). (09:09-09:31)
- **Quality/resolution setting: 2K**, quality **High**, mode **Auto** on every GPT Image 2 render in this window. (08:13, 10:29)
- Stadium prompt aspect: **16:9**. (Claude prompt, 09:24)
- Characters face-locked: **2** (hero + boss). (08:26)
- Props reference sheets: **4** (headphones, tube-man/sky dancer, sneakers, backpack). (11:57-12:09)
- Time of day for the morning scene: **~8-9 AM** (specified in Claude's stadium prompt). (09:04)

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

- **Face-erase for consistency:** after building a character reference sheet, run an edit on the sheet with the image-edit model to remove the duplicate face. With the Higgsfield MCP, call `generate_image` using GPT Image 2 (`gpt_image_2`) with the sheet as a `medias[]` input and prompt "Erase the face from the full-body shot on the right panel." Target keeping exactly one face. Cost ~7 credits/edit. CLI equivalent: `higgsfield generate create <gpt-image-2-model> --image sheet.png --prompt "Erase the face from the full-body shot on the right panel." --quality 2k`.
- **LLM-authored prompts:** in our pipeline, route location and outfit prompt-writing through Claude (we already run Opus). Seed format that works: a 3-word brief ("Running track, 3/4 view, sunny day") -> ask for a sectioned prompt (FOREGROUND/ROOF, TRACK, FIELD, BACKDROP, LIGHT & SKY, COLOR GRADE, CAMERA & LENS) with a fixed footer ("Photorealistic, ultra high detail, 16:9, no on-screen text, no visible brand logos or advertising, no crowd"). For outfits, ask for "N casual outfit ideas, each as a prompt" and require every prompt to lead with an identity-preservation line.
- **Test-before-commit gate:** add a cheap I2V test pass on each locked still before scene-level renders. With MCP, `generate_video` (Seedance) using the candidate still as start image + one-line action. Bake this into our approval discipline (CLAUDE.md already says don't fire I2V on an unapproved still - extend it to "don't lock a location still until its I2V test passes").
- **Outfit combinatorics:** generate the full outfit batch (e.g. 4-up at +28 credits), then have Claude synthesize a combined outfit prompt ("shirt from look 2 made pink + jeans from look 1") and re-run. The MCP `generate_image` accepts the two source outfit images as references to anchor the combine.
- **Quality recovery (highest-leverage to match their realism):** our pipeline currently lacks a layer-composite step. Add a post-edit recovery: keep the original Soul Cinema render, take the GPT-edited outfit render, and composite (Soul on top, mask only the outfit region) so face/skin/background detail survives. Could be automated with `remove_background` on the new outfit + alpha-composite back onto the Soul shot, or a scripted mask in ffmpeg/ImageMagick - higher fidelity than re-prompting. This directly fights the "flat plastic AI slop" softening the host warns about.
- **Props:** generate each recurring object as a still reference sheet in GPT Image 2 only - never spend video credits on inert props.
- **Naming/asset hygiene:** mirror their folder structure (HERO, STADIUM, OFFICE, STREET, PROPS) so reference elements are reusable across scenes; matches our workspace convention of per-render `.txt` prompts + reusable refs.
