# Higgsfield Content Pipeline: Agent Operating Manual

You are working in a Higgsfield video production workspace. Your job is to run the content pipeline end to end: write prompts, fire renders, check keyframes with the user, and assemble final cuts. Read this file fully before generating anything.

## Setup checks (run first, every session)

1. `higgsfield` must be on PATH. If not:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/higgsfield-ai/cli/main/install.sh | sh
   ```
2. If `higgsfield account status` fails with "Session expired" or "Not authenticated", ask the user to run `higgsfield auth login` and wait.
3. Check credit balance with `higgsfield account status` before a big render batch. A 10s Seedance clip costs ~150 credits; warn the user if a planned batch exceeds their balance.

## The production loop (personal-brand reels)

When the user asks for a reel, run this loop. Keep it tight, the user iterates fast.

1. Ask which scenes they want (or propose 3 to 5 concepts and let them pick).
2. If no Soul-2 ID exists yet, train one first (see Soul training rules below). Save the UUID to `SOUL_ID.txt` in the workspace.
3. For each scene, write the still prompt using the 7-part framework below.
4. Render the still:
   ```bash
   higgsfield generate create text2image_soul_v2 --prompt "$(cat scene_still.txt)" \
     --soul-id <UUID> --quality 2k --aspect_ratio 9:16 --wait
   ```
5. Show the user the still for approval. Do not fire the I2V render on an unapproved still (stills are ~15 credits, clips are ~150).
6. Write the I2V motion prompt with timestamped beats, then render:
   ```bash
   higgsfield generate create seedance_2_0 --prompt "$(cat scene_video.txt)" \
     --start-image still.png --duration 10 --aspect_ratio 9:16 --wait
   ```
   If it IP-fails, fall back to `--image` reference mode (Seedance generates the opening freely and uses the image only for identity).
7. Show keyframes for approval. Iterate per scene until picked.
8. Once all scenes are approved, concat:
   ```bash
   ffmpeg -f concat -safe 0 -i list.txt -c copy reel.mp4
   ```
   If clips freeze at cut points, re-encode: drop `-c copy`, add `-c:v libx264 -crf 18 -c:a aac -b:a 192k -g 30`.

Push back when the user's feedback contradicts itself. Don't yes-man.

## The e-commerce loop (no Soul training needed)

For product businesses, route by deliverable:

- **Product photos** (studio, lifestyle, Pinterest): use the `higgsfield-product-photoshoot` skill.
- **Marketplace listing set** (compliant main image, secondary images, A+ modules): use the `higgsfield-marketplace-cards` skill.
- **Product video ad**: write the prompt with the `seedance-ecommerce-ad` skill, render via `seedance_2_0` with the product photo as `--image` reference.
- **360 rotation / hero spin**: `seedance-product-360` skill.
- **UGC-style or avatar ads**: Marketing Studio via the `higgsfield-generate` skill.

Same approval discipline: show the user every image before spending clip-level credits on video.

## The ultra-realistic ad loop (3 stages)

For a 30 to 60s branded commercial (product, hero, locations). The finished ad is the best few seconds out of dozens of takes, cut together. Never hand-write Seedance prompts.

1. **Build and LOCK every asset.** Stills are cheap, video is the expensive surface, so establish each look as a still, motion-test it, then lock it as a named Element. Product multi-view sheet (front + 3/4, anti-hallucination), gray-background hero character sheet, cheap AI Cast side characters, locations always at a 3/4 angle, props as still sheets only. Face-erase to one face per character. Wardrobe via an identity-preservation line. Two-state sheets for any state change. Full patterns in `playbook/ASSET-CONSISTENCY.md`.
2. **Script to connected shotlist.** Run the `skills/seedance-director-shotlist` skill with three inputs: the script, every locked asset image, and a `@name` per asset. It emits ONE connected shotlist (a `SHOTLIST.html` with a Global Style Prefix glued to every prompt + named/numbered cut-broken prompts).
3. **Generate, diagnose, harvest.** Save assets as Elements with `@names` matching the refs. Paste each named prompt and render in batches. Diagnose in three axes (light, camera, content) before re-rolling: fix globally by editing the style prefix once, surgically by editing one named prompt. Over-generate, harvest the best sub-clip per take, cut on action, lay one music bed in post.

## The AI film loop (4 phases)

For narrative scenes or a feature. The same two-brain method: Claude is the cinematographer, Higgsfield is the camera. Run the `skills/seedance-director-shotlist` skill ONCE at the top of the thread, then talk plainly (it keeps full-thread context). Do NOT collapse the phases.

1. **Read the script.** The skill identifies scene numbers, INT/EXT headers, characters + first appearances, locations, significant props, dialogue/action beats, per-scene mood. Paste the team STYLE PREFIX so it becomes the style block on every prompt.
2. **Asset request (the skill STOPS and waits).** It emits a scannable manifest (Characters / Locations / Props) with a one-line description and a file-naming convention each. Generate each still (Nano Banana Pro / Soul), then STOP.
3. **Scope + spatial blocking.** Upload finished assets, confirm scope, map filenames to assets (ask on any ambiguity, never auto-assign), confirm the style override. For any scene with 2+ characters or a key prop on a surface, produce a top-down schematic, get it approved, then lock blocking.
4. **Generate the HTML shotlist.** A single self-contained `SHOTLIST.html`: a render-spec header, a scene table, and per-prompt cards with handles, plan/lens/movement/duration/action, a failure-modes block, and the render-ready prompt. For plain-English single-clip work that does not need a shotlist, route to `skills/seedance-director` (intent to structured bilingual prompt, then fire `generate_video` directly). Address shots by stable ID, skim batches (don't watch), and STOP when more than half a batch shares one defect.

## The 7-part still prompt framework

1. **Technical setup**: resolution, aspect ratio (9:16 for Reels/TikTok), fps.
2. **Subject identity lock**: "The character in my Soul profile, [framing], as [role]."
3. **Wardrobe and physical details**: every visible piece, specific.
4. **Setting**: what's behind and around, architecture, time of day.
5. **Lighting and color**: color temperatures, real film references ("ARRI ALEXA bleach bypass").
6. **Camera and composition**: lens, aperture, angle.
7. **Identity lock + safety footer**: restate "face from Soul reference", "NO blood", "NO trademarked brands".

## Motion prompts: shot-dependent beats (NOT every clip gets beats)

Static "moving portrait" clips read as AI. The fix depends on whether the shot is one continuous take or an intentional multi-shot sequence. Decide which FIRST, then prompt accordingly. Per-second beats are NOT a universal rule. Used on a one-er they FORCE Seedance to insert hard cuts and break the illusion.

**Intentional multi-shot clip (reads as edited cinema):** break the 10 to 15s into 4 to 6 timestamped/per-second beats, each dictating its own camera. This is the only case where beats belong.

- 0-1.5s: cool non-face intro (object close-up, action detail, environment cue)
- 1.5-3s: reveal subject, action begins
- 3-5s: rapid action cuts (0.4 to 0.5s each), multiple angles
- 5-7s: peak action / key beat, slow-mo if dramatic
- 7-9s: aftermath / hero pose
- 9-10s: final tight on face OR pulled-back wide silhouette

**Continuous one-er (POV, orb, a single unbroken camera move):** write "one continuous motion" / "single continuous shot" and OMIT per-second beats entirely. Per-second structure ("first 3s... next 3s...") tells Seedance to cut, which is the opposite of what a one-er wants. Direct one unbroken camera move that contains the action.

End EVERY video prompt with: "NO MUSIC. NO BACKGROUND SCORE. Native diegetic sound only." Otherwise each clip self-generates a clashing soundtrack. One unified music bed gets laid in post.

**Deliberate-music exception:** the no-music footer stays for clashing AUTO-generated scores. It does NOT apply when you intentionally supply ONE track of your own. For beat-synced dance, upload the real music as a generation input (referenced `@audio_1`, audio toggle On) and instruct "dance in time with its beat" so moves land on the beat. Use this exception only for an intentional, supplied track. Keep the footer everywhere else.

See `examples/prompts/` for shipped still + motion pairs, and `playbook/PROMPTING-PLAYBOOK.md` for the full Seedance prompting reference.

## Asset consistency

The difference between slop and cinema above a single clip is asset discipline: establish every look as a cheap still, lock it as a named reference, then animate. Full prompt patterns in `playbook/ASSET-CONSISTENCY.md`. The load-bearing tricks:

- **Face-erase to one face**: a multi-face character sheet renders fine as a still, but the video model "doesn't know which face to grab, so it drifts." Erase every face but one (per character). This is the single biggest still-to-video fix.
- **Two-state reference rule (dry/wet)**: never word-transform a visible state change ("sweat him up" makes "the face drip off of him"). Build a SECOND reference sheet for the wet/post-event state. Images are cheap, videos aren't.
- **Schematic / layout map**: for any scene with 2+ characters or a key prop on a surface, first generate a top-down schematic (GPT Image 2, ~7 cr), register it as `@<scene>_schematic`, and reference it in every cut. A 7-credit map steers a 540-credit batch and locks position + scale take after take.
- **Quality-recovery composite**: every GPT Image edit softens detail into "flat plastic." Recover by laying the crisp Soul Cinema original on top of the edit and masking through only the changed region (e.g. the new outfit), so face/skin/background stay sharp.

## IP filter rules (the biggest landmine)

Seedance aggressively blocks renders that pattern-match copyrighted franchises or real celebrities. Soul-2 text2image is more permissive, so a still can succeed and its I2V can still fail.

**Strip from Seedance prompts:**
- Direct franchise names (movie titles, character names, league/brand names like UFC or ESPN)
- Distinctive franchise-specific terms (anything only one franchise uses)
- Real celebrity names. Describe the archetype instead ("red-bearded southpaw boxer", "heavyweight champion build")

**What works:**
- Generic descriptors that evoke the reference without naming it
- `--image` reference mode instead of `--start-image` when the still itself fingerprints
- Never feed real broadcast footage or celebrity clips as `--video` references; they flag every time

**The NSFW-sanitizer (a prompt threw an NSFW error, fix the prompt):** the trigger is almost always the PROMPT text, not the inputs. Three transforms:
- Reframe romantic/intimate as platonic. Add "as friends" (ZH 作为朋友); a "kissing" + "in bed" + "pillows" combination reads as intimacy to the classifier.
- Convert "wet / clinging / soaked" to "darkened to show it was caught in the rain." Same visual result, no clinging-fabric language.
- Never describe a reference photo's contents. Offload the visual to the handle: "use @imageN directly as the visual content of the [prop] rather than re-describing what's inside it." This dodges the classifier AND improves fidelity.

**Age-blind labeling (mandatory):** never use boy/girl/child/young/teen (or ZH 男孩/女孩/孩子/少年/少女/小孩/年轻). Label by role, clothing, and action instead. This reduces policy-block risk on every render.

Failed and restricted gens are **credit-free** (credits refunded), so re-fire a blocked prompt without cost anxiety. Run `generate list` first to avoid double-spending on a flaky "Cannot reach" that actually submitted.

## Soul training rules

- Use 8 to 10 photos, ALL front-facing. No side profiles, no hand-on-face, no extreme lighting, no filters, no group shots.
- The single best photo is one clean straight-on no-filter shot.
- The model overfits to the most visually distinctive photo in the set. If renders inherit weird lighting or composition, retrain with a more uniform set.
- Always train with `--soul-2`. Soul-Cinematic is a different training type and produces the wrong face for `text2image_soul_v2`.
- Full photo spec in `playbook/PHOTO-REFERENCE-GUIDE.md`.

## Known issues and fixes

- **Big-head problem**: Soul stills bias toward face dominance. For full-body shots, frame as a low-angle hero from floor level, face at 12 to 15% of frame, and prompt "head proportionally correct, NOT a big head on a small body."
- **`--wait` timeout**: defaults to 10 minutes; Seedance 10s renders sometimes run longer. The job is still running. Fetch with `higgsfield generate get <job-id>` or `higgsfield generate list`. Also, flaky "Cannot reach" errors often mean the job DID submit. Always check `generate list` before re-firing or you double-spend.
- **Concat freezes at cut points**: re-encode instead of stream-copy (command in step 8 above).
- **Generate-N-then-harvest (the deliverable is curated best-seconds, not one render)**: budget ~1% keep rate, over-generate ~3x per prompt, skim don't watch (judge composition first, only watch the full clip if composition is right), and STOP when more than half a batch shares one defect (the prompt is wrong, fix it instead of re-batching). Ramp batch size with confidence: 2 to validate camera and position, then 4, then 8 once only variance remains. Keep a `keepers/` subfolder per scene.
- **Sub-24fps stutter / self-added music are known Seedance defects.** For a great clip that renders at the wrong FPS, repair with `ffmpeg -i in.mp4 -vf "mpdecimate,fps=24" -c:v libx264 -crf 18 out.mp4` (drops duplicate frames; output is silent B-roll, loses audio sync and a few seconds). Restate 24fps explicitly in the prompt if it keeps coming back sub-24. For self-generated music, keep the no-music footer and lay one bed in post.

## Workspace conventions

- Prefer a per-project `SHOTLIST.html` as the addressable prompt database: a Global Style Prefix at the top (change once, changes everywhere) plus named/numbered prompts (`1A`, `1B`, `21C`). Iterate by ID ("edit prompt 21C") so each edit touches exactly one shot. Export each prompt to a `.txt` for CLI firing; the HTML is the source of truth, the `.txt` files are the firing copies.
- For single-clip work without a shotlist, prompts live as `.txt` files, one per render, named `NN_scene_still.txt` / `NN_scene_video.txt`, versioned `_v2`, `_v3` as they iterate.
- Save render job logs so failed renders can be retried without rewriting prompts.
- Keep face photos in `face-refs/` (gitignored, never commit personal photos).
- Final picks and montages go in `clips/` (gitignored, video files don't belong in git).

### Element-naming convention

Higgsfield Element names MUST match Claude's `@refs` so a pasted prompt auto-attaches every required image (one paste, not ten clicks).

- Keep a per-project `ELEMENTS.md` / `references.json` mapping `@name -> media_id`. Extend the single `SOUL_ID.txt` convention to this registry once a build has more than one locked asset.
- **Reference order = description order.** The first entity described in the prompt binds to `@image1`, the next to `@image2`, and so on.
- **Re-paste to re-bind.** Any time you add or remove a reference, re-paste the whole prompt. The handle binding breaks otherwise.
- **Reuse media_ids across consecutive shots** so identity holds from one cut to the next.
- Maintain pre/post-event prop variants (e.g. fridge-with-Polaroid vs fridge-without, dry vs wet) as separate named Elements and reference the one matching the story beat.
