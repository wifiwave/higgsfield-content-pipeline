---
name: asset-consistency-playbook
description: The craft that separates cinema from slop, locking products, faces, locations, props, and spatial layout as reusable Higgsfield Elements before a single video credit is spent.
---

# Asset Consistency: The Cinema-vs-Slop Playbook

This is the core of the ad and film workflows: the discipline that keeps a product, a face, a room, and a prop identical across every cut. Slop drifts (the headphones change shape mid-scene, the hero's face morphs, the room rearranges itself, two characters swap positions take to take). Cinema holds. The entire difference is whether you locked your assets as reusable references BEFORE you started spending clip credits.

The governing economics: stills are ~15 credits, clips are ~150. Every consistency problem solved in a still (a few credits) is a problem you do not pay to discover and re-roll in video (hundreds of credits, and a ~1% keep rate in the worst case). The single most expensive mistake is animating an asset you have not locked.

This file documents the locks in the order you apply them. It assumes you are driving Claude (Opus 4.8, High effort) as the prompt-writer and Higgsfield as the camera, per `CLAUDE.md`. The shotlist skill at `skills/seedance-director-shotlist/` consumes the locked, named assets this playbook produces; the @-names you assign here MUST match the Element names that skill references (see CLAUDE.md, Element-naming).

---

## 1. Product multi-view sheet (stop product hallucination)

One product photo is not enough. The reason, verbatim from the tutorial: "the model needs to see them from every angle or it'll hallucinate halfway through a scene." A single front shot gives the video model nothing to reconstruct the back or the three-quarter profile from, so when the camera moves around the product mid-clip it invents geometry.

The fix is a multi-view product sheet (front + 3/4 perspective) generated from your one photo.

**Steps:**
1. Upload the single product photo and reference it as `@Image 1`.
2. Generate the sheet in **GPT Image 2** (the best model for product editing). Settings: Auto / High / 2K / batch 4 (= +28 credits).
3. Save the resulting sheet as a Higgsfield Element with a stable @-name.

**Verbatim prompt:**
> Make a product sheet with front and 3/4 perspective views of the headphones from @Image 1.

Substitute your product for "the headphones." Front + 3/4 is the minimum; for a complex product add a back view in the same request.

---

## 2. Gray-background character sheets (triage effort by narrative weight)

Character sheets lock identity. Two rules govern them.

**Gray background.** A plain solid gray background empirically produces a higher usable win rate, because there is "zero clutter competing with the character." Always request a plain gray studio background for any reference sheet.

**Triage by narrative weight.** Do not spend equal effort on every character. A hero who carries emotional weight and appears in close-up across many cuts gets a careful, photoreal sheet. A side character who appears once in the background gets a cheap batch. Match the tool to the role:

| Role | Tool | Settings | Why |
|---|---|---|---|
| **Hero** (close-ups, emotional beats) | **Soul Cinema** (best for photorealistic looks) | gray background; batch wide (8 images = 1 credit) | Photoreal identity; "scroll until the face stops me" |
| **Side character** (boss, background) | **AI Cast** (one prompt to many styled persona contact sheets) | 2K; batch 10/10 = 1.25 cr (~0.125 cr/image) | Cheap volume; cast for the emotional read, reject "too friendly" |

For the hero, ask Claude to write the sheet prompt. The request (verbatim):
> create a prompt for a character sheet of a young man with an expressive face — two panels, close-up and full body - front and back, on a grey background.

The structure Claude returns and that you should clone: split-frame layout, left panel a facial close-up shot on an 85mm lens, right panel full-body front + back on a 35mm lens, with a footer reading "clean studio character sheet, plain solid grey background, consistent character across all views." Batch wide because it is cheap, then curate; keep 2+ finalist faces and motion-test before locking (a face that looks great as a still "might fall apart the moment it moves").

For a side character, type a plain prompt into AI Cast and cast for the read:
> An office boss in his 50s with a pot belly, wearing a suit.

---

## 3. Face-erase to one face (the single biggest still-to-video fix)

This is the highest-leverage consistency operation in the entire pipeline. A character sheet with the close-up face on the left panel AND a full-body figure (with a second, smaller face) on the right panel renders fine as a still. But when you feed that sheet into image-to-video, the model "doesn't know which face to grab, so it drifts." Two faces equals identity drift.

The fix: erase every duplicate face from the sheet so exactly ONE face remains. Send the sheet to GPT Image 2 as an edit.

**Verbatim prompt:**
> Erase the face from the full-body shot on the right panel.

Run this per character: the hero AND the boss AND anyone whose sheet shows more than one face. Leave exactly one face on every locked character Element. This is the cheapest fix that prevents the most expensive failure (a face that morphs across a 150-credit clip, discovered only after you watch it).

---

## 4. Locations: 3/4 angle, a location bible, props as stills only

**3/4 angle, never flat head-on.** Generate every location at a three-quarter angle, not a flat head-on plate. The angle gives the room depth and parallax that the video model "can hold onto" when the camera moves, which means a much higher image-to-video win rate. A flat head-on plate gives the camera nothing to move through. This is the most reusable single location lever.

Use **Cinematic Locations** (2K, batch ~12, 1.25 credits). Lock one look phrase across every location so they read as one film: `bright, clean, high budget commercial vibe`. Keep at least 2 winners per location.

**Verbatim location prompts:**
> Modern apartment kitchen, 3/4 angle, bright clean daylight, high-end commercial look.

> Warm color palette office, 3/4 view

> Pedestrian street, 3/4 view

For a complex location, give Claude a three-word brief and let it expand into a sectioned prompt:
> Give me a prompt for location. Running track. 3/4 view. Sunny day.

Claude returns a sectioned plate (FOREGROUND/ROOF, TRACK, FIELD, BACKDROP, LIGHT & SKY, COLOR GRADE, CAMERA & LENS) with a hard footer ("Photorealistic, ultra high detail, 16:9, no on-screen text, no visible brand logos or advertising, no crowd").

**Location bible (multi-angle).** For a location that the camera will see from more than one direction, build a bible: generate a second camera angle of the same set (for example a reverse hallway view), then combine the two views into ONE composite plate. Every downstream generation then gets both angles in a single attachment, so the geography stays consistent no matter which way the camera faces. For locked, demanding looks, drop a reference plate into Claude (the TEXT model), have it describe the location in words, and author a long sectioned still prompt from that description. Do not drop a location image into a spatially-weak image model as a reference; it composites the location literally ("a room outdoors").

**Props get still reference sheets only, no motion.** "They're objects. They don't perform. The prop sheet's enough." Generate one clean GPT Image 2 reference sheet per prop (headphones, sneakers, backpack, moka pot, mug). Never spend video credits animating a prop in isolation.

**Verbatim prop prompts:**
> The moka pot - eight-sided, high-gloss black base, matte cream top chamber, black handle and knob, brass safety valve on the lower half. Studio product shot, soft directional light, neutral background, sharp focus.

> A ceramic mug with a reddish-orange pinstripe around the rim. Clean studio light, neutral background, centered, product photography.

---

## 5. Two-state dry/wet reference rule + identity-preservation line

**Never transform a visible state with words.** If the script needs a character to change state (dry to sweat-soaked, clean to bloodied-substitute, calm to drenched-in-rain), do NOT ask the model to "sweat him up" in the motion prompt. Word-transforming a state mid-clip makes "the face drip off of him." Instead, pre-build a SECOND reference sheet for the second state and switch references at the exact cut where the state changes. "Images are cheap, videos aren't."

Build both states as separate, identically-framed Elements:
- `@s_hero` (the dry state)
- `@s_hero_wet` (the wet state, a second sheet, post-run, sweaty)

The request for the second sheet (verbatim):
> same character sheet, post-run, sweaty chest, sweat stains on the shirt.

Then tell Claude exactly which cut uses which (verbatim):
> for 2a use the dry @s_hero for the warm-up and run cuts, switch to @s_hero_wet for the final decel-and-stop. that's the only cut where he's soaked.

**Identity-preservation line atop every wardrobe prompt.** Whenever you change a character's outfit via an image edit, lead the prompt with an explicit identity-lock line naming the unchanging features. This carries the same person across N outfits. Ask Claude for the outfit set first:
> Give me 10 casual outfit ideas for this character. Write each as a prompt.

Every returned outfit prompt MUST begin with the identity line (verbatim example):
> Image 1: reference for the young man's face and build - preserve his identity exactly: curly auburn hair, green eyes, freckles, small hoop earring, 20s. Look: lightweight dusty-pink washed cotton T-shirt, relaxed straight-leg faded light-wash denim jeans, black classic canvas high-top sneakers. Dark green washed canvas backpack with patches on both shoulders. No visible brand logos anywhere. Lighting: soft diffused studio light from above-right, subtle shadow on the ground.

To mix looks, combine in one prompt (verbatim):
> Take the shirt from the second look, make it pink, and keep the jeans from the first. Combine them into one prompt.

---

## 6. Quality-recovery composite (kill GPT-edit softening)

Every GPT Image edit softens detail. The result reads as "flat plastic AI slop": the edit pass smooths skin, flattens texture, and washes out the crisp pore-level realism your Soul Cinema source had. Re-prompting does not recover it. A composite does.

The trick (the "credit lifesaver"): after any GPT Image edit on a Soul Cinema source, composite the changed region back onto the crisp original. The face, skin, and background come from the sharp Soul layer; only the changed region (the new outfit) comes from the edit.

**Manual route (photo editor):** open the crisp Soul Cinema original AND the GPT-edited version. Soul Cinema original on TOP, the GPT-edited version UNDERNEATH. Mask out only the old region (the old outfit) on the top layer so the new region shows through from the edit underneath. Everything else stays crisp.

**Our automated route (MCP / CLI):** run `remove_background` on the edited new-region asset to isolate it, then alpha-composite that cutout back onto the crisp original Soul shot, masking only the changed region (ImageMagick or ffmpeg). This is higher fidelity than re-prompting and directly fights the softening.

Apply this any time an edit pass touched a Soul Cinema source you care about at close-up scale.

---

## 7. The LAYOUT-MAP / schematic trick (a 7-credit map steers a 540-credit batch)

This is the number-one hack to steal. For any scene with 2+ characters or a key prop on a surface, text alone cannot pin geography: the hero walks a different direction each take, the prop drifts left or right, a background element changes size and position roll to roll. You can brute-force it ("20 generations to fish a few good seconds") and burn a fortune, or you can spend ~7 credits on a map that makes the geometry deterministic.

**The method:**
1. BEFORE writing any cut for the scene, generate a top-down schematic in GPT Image 2 (2K, batch 4, ~7 credits) that marks the fixed landmarks and locks each subject's position, side, and scale relative to them.
2. Register the schematic as a Higgsfield Element named `@<scene>_schematic` (for example `@street_schematic`).
3. Reference that schematic in EVERY cut of the scene. Have Claude rewrite the scene around it.

This converts a stochastic lottery into a deterministic constraint: the schematic locks position and scale "right take after take."

**Verbatim schematic instruction:**
> make a schematic - mark [landmark], lock [subject] to its [side], [N]x a person's height, on the same line.

The live example from the headphones ad (verbatim):
> make a schematic - mark the fire hydrant, and lock the skydancer to its right, it should be two times a person's height, located on the same line.

Then have Claude rewrite the scene on the schematic (verbatim):
> rewrite the street prompt on this schematic. lighting is bright midday, overhead sun, short hard shadows underfoot -- no sunset, it's the same morning as everything else. hero moves left to right, dancing, road on his left and the brick building on his right, camera following, pedestrians and traffic throughout.

**The economics, stated plainly:** a 7-credit schematic steers a 540-credit batch. Spending a few credits up front to lock geometry is far cheaper than re-rolling whole video batches hoping the layout lands. Maps before brute force.

This is the still-image, ad-workflow form of the same idea the film pipeline runs as a top-down SVG blocking schema. The schematic Element here is the cheap, paste-ready version; for narrative scenes with precise distances, eyelines, and occlusion, use the full top-down schema and the `⚠️空间布局` prompt block (see `skills/seedance-director-shotlist/` and SPATIAL_BLOCKING). Both do the same job: declare spatial relationships in absolute terms so the model cannot hallucinate them.

**Anchor + per-cut continuity locks.** Pair the schematic with two more locks. Anchor the subject to a fixed landmark ("under the tree on the left"), and add absolute per-cut continuity locks for any prop or wardrobe the script flags as critical ("lock the backpack on both shoulders in EVERY single cut"). The schematic fixes where things are; the per-cut locks keep them from drifting once the camera moves.

---

## The lock order (run top to bottom)

| # | Lock | Tool | Cost class | Prevents |
|---|---|---|---|---|
| 1 | Product multi-view sheet (front + 3/4) | GPT Image 2 | ~28 cr | Mid-scene product hallucination |
| 2 | Hero character sheet, gray background | Soul Cinema | ~1 cr/batch | Weak / cluttered identity |
| 2 | Side-character sheet, gray background | AI Cast | ~1.25 cr/batch | Overspending on minor roles |
| 3 | Face-erase to one face | GPT Image 2 edit | ~7 cr | Face drift in video (the biggest fix) |
| 4 | Location at 3/4 angle + bible | Cinematic Locations | ~1.25 cr | Poor camera-move win rate |
| 4 | Prop reference sheets (stills only) | GPT Image 2 | ~7 cr each | Prop drift |
| 5 | Two-state dry/wet sheets | Soul Cinema / GPT Image 2 | ~7 cr | "Face drips off" on word-transform |
| 5 | Identity line atop wardrobe prompts | GPT Image 2 | ~28 cr/batch | Same person, N outfits |
| 6 | Quality-recovery composite | remove_background + composite | ~0 cr | "Flat plastic AI slop" softening |
| 7 | Top-down schematic per multi-subject scene | GPT Image 2 | ~7 cr | Geometry lottery (steers a 540-cr batch) |

After every lock, save the asset as a Higgsfield Element with a stable @-name, and use the SAME name in the shotlist so a pasted prompt auto-attaches its references. The names you assign here are the contract between this playbook and `skills/seedance-director-shotlist/`.
