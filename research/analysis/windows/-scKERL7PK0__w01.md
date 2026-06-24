# -scKERL7PK0__w01 - Intro + Plot + Building the Shot List in Claude (00:00-05:27)

## What happens (chronological, timestamped)

- **[00:00-00:18]** Cold-open hype. Host (Adil) at a desk with a closed MacBook Pro, dramatic side-window lighting. He states the mission: present a full **80-minute, fully AI-generated feature film at Cannes in less than a month**. Stakes are listed on screen via VO: **10 million credits, a team of 15 people, 14 days, and "no clip will make it"** (i.e. every clip is being judged). "Welcome to episode 2."
- **[00:22-00:40]** Recap. "Hi, I'm Adil." Re-states the premise: first fully AI-generated feature film, premieres at Cannes in under a month, 14 days to finish. Started with 10M credits and 15 people. Points viewers to episode 1.
- **[00:41-00:56]** Framing of THIS episode. "Today is day four." Says today is different: normally his YouTube videos show only first-try success "with the magic of editing" to keep it tight; today he shows the **entire process start to finish, no cuts, including failures**. "I'm going to fail like a lot. But most importantly, I'm going to teach you the exact frameworks I use to turn those failures into cinematic shots."
- **[01:11-01:23]** Today's task: he is **generating scenes 21 and 23**; a co-worker handles **scene 22**. End-of-episode deliverable must get the **director's approval or it doesn't make the film.** Learning objectives stated: create **locations, props**, and bring them to life with **Seedance 2.0** ("Cedus 2.0" mistranscribed); plus **"how to tell slop from cinema."** Promises a credits + usable-footage status report at the end.
- **[01:44-02:00]** Opens the **script** for scenes 21-23 (he cut the rest to avoid spoilers). [ON-SCREEN] a screenwriting app (looks like a Final Draft / Highland-style editor, dark theme, title "HELL GRIND - Scenes 21-23", page nav "1 / 3", 100% zoom).
- **[02:00-02:55]** Plot setup VO over the script. After episode 1, Lulu gets taken away. Scene = **Roko back in their old apartment reminiscing**: he walks in, looks around, there's a wall of photos of the crew goofing around in the past; flashback scenes; closing shot of Roko upset in the same room, breaking down crying. Emotional beat. Goal: convey "they aren't just friends, they're family."
- **[02:55-03:13]** Switches to **Claude (claude.ai)**. Account shown bottom-left: **"Adil - Higgsfield"** [ON-SCREEN]. Greeting "Adil returns!". Walks through uploading a custom skill: **click Customize -> Create new skill -> click the plus (+) button -> Upload a skill -> drag and drop a .zip** (linked in the video caption). Says this is a custom skill the directors built holding "pretty much all the knowledge they've acquired throughout the series."
- **[03:13-03:20]** [ON-SCREEN] Skill settings page for **shotlist-builder** (left rail lists the team's full skill suite). Then in a new chat he types `/shot` and the autocomplete menu appears; he **invokes the skill by typing `/shotlist-builder`** ("short list builder" mistranscribed).
- **[03:18-03:33]** Uploads the **scenes 21-23 script PDF** as context (`Hell_Grind_Scenes_HG_21-23.pdf` from a `temp 2` folder; sidebar shows folders YT, Hell Grind, Adil Images, Claude Sk...). Types the request: **"/shotlist-builder I want a shotlist for scenes 21 and 23 (skip 22)."** Model selector reads **Opus 4.7**.
- **[03:38-04:30]** Goes to the team **canvas** ("Hell Grind Full Canvas") that holds all assets: locations, characters, and a **STYLE PREFIX** block (and a CHARACTERS PREFIX block). Explains the style prefix defines style, lighting, color, composition, audio - critical for consistency when 15 people generate the same film. Calls out two most-important parts: **lighting** ("natural light only, key light from sky and windows only") and **audio** (Seedance 2.0 gives only one audio track; in emotional moments it tends to self-add music, which is hard to separate in post, so the prefix forces **environmental SFX only, no music, no subtitles** - music is added later in the edit). [ON-SCREEN: full Style Prefix block, transcribed below.]
- **[04:30-04:48]** Copies the style prefix, pastes it back into Claude ("here's my style prefix") and **runs** the skill.
- **[04:48-04:56]** Explains what the skill does: takes the scenes and **splits them into 15-second shots**, with prompts **tailored for the video model being used**. "Uploading the script was phase one."
- **[04:56-05:16]** **Phase two**: the skill asks for the **assets** it needs (characters, locations, props). [ON-SCREEN: the skill's asset-list output, transcribed below.] It requests a **character sheet of Roko**, the **Old Apartment** location, and props: the **photo wall arrangement**, a **little note that says "Food in the fridge <3"**, and a **Polaroid of Roko and Lulu**.
- **[05:16-05:27]** They already have the Roko character sheet from previous scenes (he points to it). Now they need the **location**: the old apartment, which "has to be in the same city as where the..." (continues into the next window).

## Tools / models / features used (exact names)

- **Claude (claude.ai)** desktop app, account **"Adil - Higgsfield"**, model **Opus 4.7** (selector visible in the composer).
- **Claude Custom Skills** - uploaded as a `.zip` via Customize -> Create new skill -> + -> Upload a skill. The skill is named **shotlist-builder** (invoked as `/shotlist-builder`). Trigger field reads **"Slash command + auto."**
- The team's full skill library (left rail of the skill settings page, [ON-SCREEN]):
  - **shotlist-builder** (contains `SKILL.md`, a `reference` folder, a `templates` folder)
  - **screenwriter**
  - **seedance-2-pro-director**
  - **marketing-studio-director**
  - **youtube-scriptwriter**
  - **reels-scriptwriter**
  - **youtube-seo**
  - **youtube-idea-generator**
  - **humanizer**
  - **skill-creator**
- **Seedance 2.0** - the target video model the shotlist prompts are tailored for (transcribed "Cedus 2.0"/"Cance 2.0").
- **Nano Banana / Soul** - named in the skill's asset-list output as the image tools to build the asset reference files ("Generate in Nano Banana / Soul").
- A **screenwriting editor** (dark UI) for the script "HELL GRIND."
- A **team canvas** ("Hell Grind Full Canvas") holding CHARACTERS PREFIX, STYLE PREFIX, and image asset boards (REIN, LULU, GENDELPHINA characters visible as reference grids on the right).

## Exact settings & parameters

- **Episode budget framing:** 10,000,000 credits total, 15 people, 14 days, 80-minute target runtime.
- **Shot length:** skill splits scenes into **15-second shots** ([04:49] spoken).
- **Claude model:** **Opus 4.7** (composer selector).
- **Skill trigger:** "Slash command + auto."
- **Skill last updated:** **May 2, 2026**; Added by: **You**.
- **Style Prefix technical values** (from the canvas, [ON-SCREEN]):
  - Resolution / look: **8K IMAX**, photorealistic.
  - **Color ratio: 60:30:10 = dominant / secondary / accent.**
  - **Camera: physical cine lens, 180-degree shutter motion blur.**
  - **Technical: 24fps smooth motion. 8K detail. No jitter.**
  - **Composition: rule of thirds + golden ratio.**
- **Script app:** page nav "1 / 3", **100% zoom**.
- **Polaroid prop dimensions** (asset list): **~11cm x 8.5cm**, horizontal.

## Verbatim prompts / on-screen text

### [ON-SCREEN] Claude skill description for shotlist-builder (skill settings page, ~03:15)
> Build production-ready cinematic shotlists with Seedance 2.0 prompts from a screenplay. Use whenever the user uploads a script (PDF, .docx, .txt, .md, fountain) and asks to turn scenes into shot breakdowns, prompt sheets, or production HTML - including phrasings like "build the shotlist", "make prompts for these scenes", "shot breakdown for scene X", "turn this script into Seedance prompts", or "I need the production HTML for scenes Y-Z". The skill runs a 4-phase loop (read script -> list required assets -> wait for image uploads -> generate HTML shotlist with Chinese prompts).

### [ON-SCREEN] Shotlist Builder skill body (rendered SKILL.md, ~03:10-03:20)
> **Shotlist Builder**
> You are a professional cinematographer + AD building production-grade shotlists for AI video generation. Output is always a single self-contained HTML file matching the team's house template, with English UI/script text and Chinese Seedance 2.0 prompts.
>
> **When to use**
> Trigger the moment the user uploads a screenplay and references shotlists, prompts, breakdowns, or scene production. Do NOT trigger for general script feedback, screenwriting help, or single-prompt requests - for those use `screenwriter` or `seedance-2-pro-director` instead.
>
> **The 4-phase loop**
> This skill is **stateful across turns**. Do not skip phases. Do not collapse phase 2 and phase 4 into one response.
>
> **Phase 1 - Read the script**
> Read the entire uploaded script. If multiple files are uploaded and one is clearly a style reference (a previous shotlist HTML, a director's notes doc), treat that as the **style override** and continue.
> Identify:
> - Scene numbers and INT/EXT/time-of-day headers
> - Characters appearing in each scene (with first appearances)
> - Locations
> - Significant props (anything that becomes a visual focus - photos, weapons, artifacts, vehicles, screens with content, written notes)
> - Dialogue and action beats per scene

### [ON-SCREEN] User prompt to invoke the skill (~03:18-03:33)
> `/shotlist-builder I want a shotlist for scenes 21 and 23 (skip 22).`

### [ON-SCREEN] STYLE PREFIX block (team canvas, ~03:42-03:52)
> **STYLE PREFIX**
> Style: 8K IMAX. Photorealistic - no 3D render, no game engine, no game-cutscene aesthetic.
> Cinematography: Emmanuel Lubezki x Roger Deakins.
> Lighting: Natural light only - contre-jour backlight, camera on shadow side, atmospheric haze throughout. Key light from sky and windows only.
> Color: 60:30:10 - dominant / secondary / accent.
> Camera: Physical cine lens. 180-degree shutter motion blur.
> Skin: Pore-level realism - vellus hair, asymmetric moles, capillary flush, pore-shadow matching on-set light.
> Acting: Hollywood - micro-pauses before reactions, precise eye-line, wet living eyes with catch-lights, visible breath and chest rise.
> Physics: Gravity and inertia respected - mass has real weight, correct contact shadows. No floating props.
> Composition: Rule of thirds + golden ratio. Every person moving from frame one.
> Continuity: Characters, props, environment identical across every cut. No identity drift.
> Technical: 24fps smooth motion. 8K detail. No jitter.
> Audio: Environmental SFX only. No music. No subtitles.

### [ON-SCREEN] CHARACTERS PREFIX block (partial, left side of canvas, ~03:47)
> ...hair, small mustache, red bandage across nose.
> ...gist - calm, decisive, power type, one...
> ...ached yellow hair, spiked sunglasses on... crew's vibe guy and demolitions expert - always... eaks with street slang, treats everything like a...
> ...b, single scar on left eye only. The crew's tech... sarcastic, uses words nobody understands... ression.

### [ON-SCREEN] Skill's asset-list output, Phase 2 (Claude response, ~04:58-05:11)
> Two characters appear in the scope, but only **Roko** is on camera in 21 and 23 (Lulu, Rein, Jax only show up in the 22 flashback we're skipping). The apartment is the same location for both scenes - present-day "dark / empty" version, not the flashback "sunny / full of life" version.
>
> Here's the asset list:
>
> **Characters**
> - **Roko**: lead, late 20s, present-day "after-loss" state - heavier under the eyes, exhausted, dark wardrobe. Single character sheet (front + 3/4 + profile).
>
> **Locations**
> - **Old Apartment - present-day night state**: 4-view reference sheet of the same apartment. Lived-in but emptied: couch, kitchen with fridge, hallway with photos on the wall, bedroom door visible. Cold city light through windows is the only light source. No flashback warmth.
>
> **Props (visible on camera)**
> - **Wall photo arrangement**: 3-4 framed photos of the four of them (Roko, Lulu, Rein, Jax) on a section of wall - group shots, candid moments. Reference layout sheet showing approximate frame sizes and positions.
> - **"Food in the fridge <3" note**: handwritten on a small piece of paper or sticky note, Lulu's handwriting. Single isolated reference. Verbatim text: `Food in the fridge <3`
> - **Polaroid of Roko + Lulu**: horizontal selfie polaroid (~11cm x 8.5cm), the two of them close together - affectionate, unposed. Stuck to the fridge alongside the note.
>
> **Style block**: Custom style block uploaded - Lubezki x Deakins, contre-jour natural light only, 60:30:10, 24fps, no music, no subtitles. I'll translate it into the Chinese style block verbatim per your spec (24fps not 60fps, etc.).
>
> Generate in Nano Banana / Soul [using] your tool of choice and upload them back. Name files so I can map them - e.g., `roko_present.png`, `apartment_night.png`, `wall_photos.png`, `note_food.png`, `polaroid_rokolulu.png`. Then confirm "built 21 and 23" and I'll assemble [...].

### [ON-SCREEN] Script "HELL GRIND - Scenes 21-23" (screenwriting app, ~02:11-02:35)
> **HELL GRIND** / Scenes 21-23
>
> **21. INT. OLD APARTMENT - NIGHT**
> Roko UNLOCKS the door. ENTERS. Stands by the door, looking around their apartment. Total silence and emptiness.
> He finds a note on the fridge that Lulu once wrote: "Food in the fridge <3". A photo of the two of them hangs above Jax's door. He takes it. Looks at it.
> DISSOLVE TO:
>
> **22. INT. OLD APARTMENT - DAY - FLASHBACK**
> Same apartment, but sunny and full of life. Lulu, in Roko's stretched-out T-shirt, barefoot, smears peanut butter on Rein's bedroom doorknob and shuts the door. Roko rigs a bucket of water above Jax's door.
> LULU: She's up! Hurry, hurry!
> Cheerful music drifts out of Jax's room. Their prank set, they dive behind the couch and wait, giggling and glancing at each other.
> Lulu opens her door - her hand hits the peanut butter. SCREAMS.
> Jax opens his door and the bucket of water dumps on him. The joint in his mouth goes out.
> Roko and Lulu burst out laughing. The room fills with their friends' indignation. Rein runs at Lulu with a peanut-butter hand, trying to smear her. Lulu shrieks and bolts.
> Jax peels off his soaked T-shirt. Roko watches them with a smile while Rein and Lulu circle around him. Roko grabs Lulu, scoops her into his arms, and carries her into the bedroom, escaping them. They shut the door. She kisses him.
> DISSOLVE TO:
>
> **23. INT. OLD APARTMENT - NIGHT**
> Roko in the same apartment. Dark atmosphere. A tear runs down his cheek.
> Silence. He CLOSES his eyes and breaks into sobs.
> CUT TO:

### [ON-SCREEN] Skill autocomplete menu (typing `/shot`, ~03:16)
Visible entries: `shotlist-builder`, `seedance-2-pro-director`, `reels-scriptwriter`, `youtube-idea-generator`, `marketing-studio-director`, `youtube-scriptwriter`, `screenwriter`. (Same library as the settings rail.)

### [SPOKEN] Key VO lines
- [00:10] "what we do have is 10 million credits, a team of 15 people, 14 days, and no clip will make it."
- [00:54] "today, you're going to see the entire process start to finish. No cuts to finish shot."
- [01:03] "I'm going to fail like a lot. But most importantly, I'm going to teach you the exact frameworks I use to turn those failures into cinematic shots."
- [01:27] "You'll also learn how to tell slop from cinema."
- [04:08] "When generating with [Seedance] 2.0, you only get one audio track... it's important that we tell it to only add environmental sound effects, no music, no subtitles. We'll be adding our own music when we edit the full film."

## Techniques & pro tips (the replicable craft - how AND why)

1. **Codify the whole production into a reusable Claude Skill.** A `.zip` skill (`shotlist-builder`) carries the directors' accumulated knowledge so any of the 15 team members produces consistent output. The skill is a **stateful, 4-phase loop**: (1) read script -> (2) list required assets -> (3) wait for image uploads -> (4) generate the final HTML shotlist. It explicitly forbids skipping or collapsing phases (e.g. never merge "ask for assets" with "produce the shotlist"). [03:00, 03:10]
2. **One shared "Style Prefix" enforces look across a large team.** Every shot inherits the same style/lighting/color/composition/audio block, killing "identity drift" when 15 people render the same film. This is the consistency backbone. [03:53]
3. **Name your cinematography references after real DPs.** "Cinematography: Emmanuel Lubezki x Roger Deakins" is a compact way to load a photoreal, natural-light, contre-jour aesthetic into the model. [03:44]
4. **Anti-AI-look lighting rule:** "Natural light only - contre-jour backlight, camera on shadow side, atmospheric haze, key light from sky and windows only." Backlight + shadow-side camera + haze is the look the host equates with "cinema, not slop." [04:04]
5. **Pore-level realism + Hollywood micro-acting in the prefix** ("vellus hair, asymmetric moles, capillary flush"; "micro-pauses before reactions, precise eye-line, wet living eyes with catch-lights, visible breath and chest rise") are the exact tokens that push generated humans out of the uncanny/AI zone. [03:50]
6. **Force the model to NOT generate music.** Seedance 2.0 gives only one audio track and self-adds music in emotional scenes; that is near-impossible to separate from SFX in post. The prefix mandates "Environmental SFX only. No music. No subtitles," and music is laid in during the edit. This matches the pipeline's own "NO MUSIC. NO BACKGROUND SCORE." footer rule. [04:08]
7. **Explicit color-grade ratio** "60:30:10 - dominant / secondary / accent" gives the grade a deterministic target instead of letting the model pick palette. [03:42]
8. **Cinema-accurate motion params:** "180-degree shutter motion blur" + "24fps smooth motion, no jitter" reproduces film cadence (the host even notes the Chinese prompt must keep 24fps, NOT 60fps). [03:44, 05:09]
9. **Split scenes into fixed 15-second shots** before prompting, and tailor each prompt to the specific video model. The skill does this automatically. [04:49]
10. **Separate the present-day vs flashback "state" of the same location.** The asset list deliberately distinguishes the apartment's "dark / empty present-day night" version from the "sunny / full-of-life flashback" version - same set, two lighting/dressing states - to preserve emotional contrast and continuity. [04:58]
11. **Asset request includes exact file-naming convention** (`roko_present.png`, `apartment_night.png`, `wall_photos.png`, `note_food.png`, `polaroid_rokolulu.png`) so the skill can map uploads deterministically in phase 4. [05:11]
12. **Multi-view reference sheets:** characters get a "front + 3/4 + profile" sheet; locations get a "4-view reference sheet." This locks identity/geometry before any video render. [05:02]
13. **Verbatim-text props are flagged for the image model** (the note's exact text "Food in the fridge <3") so on-screen writing renders correctly. [05:09]
14. **Output is a single self-contained HTML file** with English UI text and **Chinese Seedance 2.0 prompts** (the skill's house template) - the team standardizes on Chinese-language prompts for Seedance. [skill body, 05:09]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Letting Seedance self-add music** is the named landmine: one audio track, music bleeds into emotional scenes, and SFX cannot be cleanly separated in post. Always force "no music, no subtitles." [04:11-04:25]
- **Identity / continuity drift** across cuts when many people generate shots - prevented only by the shared style + character prefixes. [03:57]
- **Skipping or collapsing skill phases** - the skill explicitly warns "Do not skip phases. Do not collapse phase 2 and phase 4 into one response," implying the failure mode is the model trying to produce the shotlist before assets exist. [skill body, 03:10]
- **"AI slop" look** generally - the entire style prefix exists to avoid it; "no 3D render, no game engine, no game-cutscene aesthetic" is an explicit negative. The host frames the whole episode around learning "slop from cinema." [01:29, 03:42]
- **Honest expectation-setting:** the host warns he will "fail a lot" in this unedited walkthrough - the normal first-try success in his videos is editing magic, not reality. [00:46-01:03]

## Numbers

- **10,000,000 credits** total episode budget. [00:10]
- **15 people** on the team. [00:12]
- **14 days** to finish the film. [00:15]
- **80 minutes** target runtime, fully AI-generated. [00:04]
- **Day 4** of the build. [00:41]
- **Scenes 21, 22, 23** in scope; host does **21 and 23**, co-worker does **22** (which is being skipped here, it's the flashback). [01:12, 02:04]
- **15-second** shot length. [04:49]
- **Color ratio 60:30:10.** [Style Prefix]
- **180-degree** shutter; **24fps**; **8K** IMAX detail. [Style Prefix]
- **Polaroid ~11cm x 8.5cm.** [asset list]
- Skill last updated **May 2, 2026.** [skill page]
- Model **Opus 4.7.** [Claude composer]
- No credit-cost-per-render disclosed in this window (promised "at the very end").

## Replication notes (how WE reproduce this at equal or higher level)

- **Mirror the skill stack as Claude Custom Skills.** This repo already has the analogous skills (`seedance-cinematic`, `seedance-*` family, `higgsfield-generate`). Build a `shotlist-builder` equivalent that runs the same stateful 4-phase loop: (1) ingest screenplay -> (2) emit a required-asset manifest with a fixed file-naming scheme -> (3) wait for uploaded reference images -> (4) emit one self-contained shotlist (per-shot 15s prompts). Our pipeline's per-render `.txt` convention (`NN_scene_still.txt` / `NN_scene_video.txt`) is the natural phase-4 output.
- **Adopt the Style Prefix verbatim as a reusable preset.** Save the block above as a project-level `STYLE-PREFIX.md` and prepend it to every still/video prompt to guarantee cross-scene consistency. Its components map cleanly onto our 7-part still framework (technical / lighting / color / camera / composition) and onto the motion-prompt "NO MUSIC" footer (already a hard rule in this repo's CLAUDE.md).
- **The "no music / environmental SFX only / no subtitles" rule is already in our playbook** - this video independently validates it. Keep it as a non-negotiable footer for all Seedance renders.
- **Multi-view reference sheets first.** Before any `seedance_2_0` I2V, generate character sheets (front + 3/4 + profile) and 4-view location sheets via `text2image_soul_v2` / Nano Banana, exactly as the asset list demands. This is the identity-lock step that prevents drift. Use `higgsfield-soul-id` for the lead's face and `generate_image` (Nano Banana / GPT Image 2) for locations and props.
- **Render via the Higgsfield MCP** (`generate_image` for the asset sheets, `generate_video` with `seedance_2_0` for shots, `models_explore` to confirm model fit). Use `--quality 2k/4k` for the reference sheets so the props (note text, polaroid) are legible before they enter the video model.
- **Chinese-language Seedance prompts:** the team standardizes prompts in Chinese with English UI text in the HTML. If we adopt this, build the translation into the shotlist-builder skill's phase 4 (English thinking, Chinese final prompt), preserving exact numeric params (24fps not 60fps).
- **Color ratio 60:30:10 and 180-degree-shutter/24fps** should be added as default cinematic params in our `seedance-cinematic` skill so every clip inherits film cadence.
