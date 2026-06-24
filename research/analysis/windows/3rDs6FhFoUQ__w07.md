# 3rDs6FhFoUQ__w07 - Layout map trick detail + Scene 4 Office (climax) (26:45-32:43)

> Window density: high. Source: "3-Step Workflow To Make Ultra-Realistic AI Ads" (id 3rDs6FhFoUQ).
> This window covers the finish of Scene 3 (the street "sky dancer" beat) and the entirety of Scene 4 (the office climax). The transcript is fully present; frames confirm every UI value. Where a value is read off a frame it is marked [ON-SCREEN]; where it is only spoken it is marked [SPOKEN].

## What happens (chronological, timestamped)

- **[26:47-27:06]** Narrator introduces the headline trick of Scene 3: instead of brute-forcing geometry by "running 20 generations just to fish out a few good seconds" (slow + credit-burning), he gives the model **a map / schematic** so it gets placement and scale "right take after take." He calls this "the number one hack to steal from this video." [SPOKEN/26:47-27:06]
- **[27:06-27:24]** He builds the map in **GPT Image 2.0** inside Higgsfield's **STREET** asset board. He types a schematic prompt into the generation bar and attaches the location reference image (a street still thumbnail appears clipped to the prompt bar). [ON-SCREEN/27:13-27:24] Frame at 27:24 shows a "Generating" tile spinning in the grid.
- **[27:25-27:33]** He takes the resulting **map** to **Claude** ("I'm going to take it to Claude and have it rewrite the whole prompt around it") and types: "Rewrite the street prompt on the schematic." [SPOKEN/27:25-27:33; ON-SCREEN Claude input building across 27:34-27:58]
- **[27:33-27:58]** He dictates the lighting/blocking constraints into Claude's prompt box: bright midday overhead sun, short hard shadows underfoot, NO sunset, same morning, hero moves left to right, dancing road on his left, brick building on his right, camera following, lively, pedestrians and traffic throughout. "I'm fixing all three problems in one prompt." [ON-SCREEN/27:34-27:58]
- **[27:58-28:05]** He pastes Claude's rewritten prompt into Seedance ("paste it into [Seedance] and run it"). Result: "much better. The dancer is keeping his size and the direction is mostly there." He likes "the top shot here" and will reuse it next iteration. [SPOKEN/27:58-28:12]
- **[28:12-28:24]** Remaining problem: the model "is still losing track of the geography. Our hero keeps drifting around between takes." Fix: **pin the hero to a tree on the left side of the frame** to give the AI "a solid anchor." Back to Claude to describe it "beat by beat." [SPOKEN/28:12-28:30]
- **[28:30-29:17]** He dictates a **six-cut shotlist** to Claude (hero stands under the tree on the left, sunlight through leaves; cut-by-cut 1 through 6) and adds the critical continuity line: "lock the backpack on both shoulders in every single cut." He explains some badges/takes gave him the backpack and some didn't, so he locks it in the prompt. "The problem's gone." [ON-SCREEN Claude shotlist visible 28:23-29:17]
- **[29:17-29:34]** Paste + run again: "the cuts and movement are clean, but the dancing is totally generic, just loose and mushy." Same lesson as the kitchen exit (Scene 1) — "He dances. It's just not a direction." [SPOKEN]
- **[29:34-30:10]** Fix: **choreograph every cut by name** instead of saying "dance." He dictates per-cut moves to Claude (cut 1 slow head bob, cut 2 sharp footwork/skips/stomps/weight shifts, cut 3 locking style arms into frozen geometric poses, cuts 4-5 hip-hop, cut 6 low camera tilt-up). [ON-SCREEN Claude choreography input 29:53-30:19]
- **[30:10-30:24]** **Pro tip:** drop the actual music track into the prompt as an input and tell the model "add the music track as an input and have the hero dance in time with its beat." Now "every move lands on the beat." [ON-SCREEN: prompt text "add the music track as an input ... @audio_1 ..." 30:08-30:19]
- **[30:26-30:41]** Final cut tweak: "I want the dancer to feel huge over him." Cut six: drop the camera low and tilt up so the sky dancer towers/writhes over his shoulder behind him. [SPOKEN]
- **[30:41-30:57]** Back in Higgsfield's **SCENES** board: he copies the prompt AND loads the music track in as an input in **Seedance**, fires the generation. [ON-SCREEN Seedance bar + 6-thumbnail reference strip 30:44-30:57] Result described: "faster shot, confident, loose, and the sky dancer stays perfectly locked in place every single cut."
- **[30:57-31:11]** Recap of the trick: "I actually pulled six videos into this one" and it was "all done by iterating on one single prompt three times, not fighting three separate ones. That's the real trick." Scene 3 locked. [SPOKEN] Frame 30:51 (Project timeline) shows Scene 3 added as a magenta clip alongside Scene 1a/1b/1c (teal/orange) and Scene 2 (green).
- **[31:14-31:27]** **Scene 4 - the office.** "Our hero finally makes it to work and his angry boss is waiting for him. This is the climax. The whole ad has been building up to this exact room." He runs the starting prompt. [SPOKEN] Frames show the hero at the laptop with a floating preview window of the office (boss seated at desk, then office interior with hero walking in). [ON-SCREEN 31:14-31:27]
- **[31:27-31:42]** First result review: "I love that our guy doesn't care at all that the boss is mad. And the boss is great right away. Lots of presence. He's annoyed but he's not overdoing it. He stays. But the entrance is a bit off right now. The guy is just kind of there." [SPOKEN]
- **[31:42-32:00]** Fix: he wants the hero "walking in through the door and the camera following him dancing the whole way." Same problem as the kitchen — "if I just say he dances, I get random flailing." So he does **the Scene 1 trick again: write out the moves one by one.** [SPOKEN]
- **[32:00-32:27]** He dictates **Edit 4a** to Claude: open on a tab that matches the last cut of Scene 3 exactly (same pose, so it match-cuts clean), then he pushes through the office door, camera follows him in, dancing the whole way: two head nods, a shoulder roll, a dipping step, a knee lift, a finger snap, landing on a smirk. [ON-SCREEN Claude input 32:21-32:30]
- **[32:30-32:41]** Result: "that's the one. The camera follows him in. The dance is absolutely killing it. And the boss is perfectly framed right behind him. That's the whole thing right there. I'm keeping all of it. Scene four, locked." [SPOKEN] Frame 32:39 (Project timeline) shows **Scene 4** added as a tan/beige clip after Scene 3. The window cuts at "Scene..." beginning the wrap.

## Tools / models / features used (exact names)

- **GPT Image 2** [ON-SCREEN, model selector in STREET board generation bar, 27:13-27:24] - used to author the schematic/layout MAP from the attached location reference. (Spoken as "GPT Image 2.0".)
- **Claude** with model **Opus 4.8** [ON-SCREEN, model picker at bottom-right of the Claude composer reads "Opus 4.8", 27:34-32:30] - used as the prompt-rewriting / shotlist-authoring brain. Claude produced a downloadable **"Shotlist" artifact (Code · HTML)** with a **Download** button [ON-SCREEN/28:23-30:19]. Footer reads "Claude is AI and can make mistakes. Please double-check responses." [ON-SCREEN]
- **Seedance 2.0** [ON-SCREEN, model selector in SCENES board generation bar reads "Seedance 2.0", 30:44-30:57] - the video model that renders each scene clip (image/refs -> video). (Transcript auto-caption mishears it as "Cance" / "C dance".)
- **Higgsfield asset boards**: **STREET** board (location stills + map) and **SCENES** board (rendered clips). Top tabs on each board: **Elements**, **Canvas**, **Chats**, **AI Direct...** (AI Director, truncated) [ON-SCREEN]. Breadcrumb path: **HEADPHONES AD / All / ASSETS / STREET** [ON-SCREEN/27:13]. Project name is "HEADPHONES AD".
- **Project timeline** [ON-SCREEN] - an editing/assembly strip at the bottom of the SCENES view showing color-coded scene clips each paired with an audio waveform: Scene 1a (teal), Scene 1b (orange), Scene 1c (teal), Scene 2 (green), Scene 3 (magenta), Scene 4 (tan). Transport controls (prev / play / next) below.
- **Multi-reference input strip** in the Seedance bar [ON-SCREEN/30:44] - six thumbnails attached as inputs: two location/street frames, a sky-dancer (teal inflatable) cutout, a hero portrait, and two labeled character/audio refs (one labeled "dbag"/"badge", one a music-track input referenced in-prompt as "@audio_1").

## Exact settings & parameters

GPT Image 2 generation bar (STREET board) [ON-SCREEN/27:13-27:24], left to right:
- `+` (add) | `@` (mention/reference) | **GPT Image 2** (model) | **Auto** | **High** (quality) | **2K** (resolution) | **1/4** (count = 4 variations) | **GENERATE +7** (credit cost = 7).
- A location still is clipped to the prompt as the reference for the schematic.

Seedance 2.0 generation bar (SCENES board) [ON-SCREEN/30:44], left to right:
- `+` (add) | `@` (mention) | **Seedance 2.0** (model) | **16:9** (aspect ratio) | **1080p** (resolution) | **15s** (duration) | **4/4** (count = 4 clips) | speaker icon **On** (audio on) | **GENERATE** with credit cost shown as **720 -> 540** (struck-through 720, discounted to 540).
- Six reference thumbnails attached above the prompt (see strip above), including the music track loaded as an input.

Claude composer [ON-SCREEN]:
- Model: **Opus 4.8**. Output: a **Shotlist** artifact (Code · HTML) with **Download**. Standard composer actions visible: copy, play(read-aloud), thumbs up/down, retry.

Note on aspect ratio: this ad is rendered **16:9** (landscape), NOT the 9:16 vertical default in our workspace CLAUDE.md. The map/schematic step is GPT Image 2 at 2K, High, 4 variations; the video step is Seedance 2.0 at 1080p, 15s, 4 clips, audio on.

## Verbatim prompts / on-screen text

**[ON-SCREEN] GPT Image 2 schematic prompt (STREET board, 27:13-27:24):**
> "make a schematic - mark the fire hydrant, and lock the skydancer to its right, it should be two times a person's height, located on the same line."

**[SPOKEN, narration of the same as he attaches the location, 27:11-27:25]:**
> "make a schematic. Mark the fire hydrant and lock the sky dancer to its right. It should be two times a person's height located on the same line. And I'm attaching the location."

**[SPOKEN] Claude rewrite instruction (27:30-27:58):**
> "Rewrite the street prompt on the schematic. Lighting is bright midday overhead sun, short hard shadows underfoot, no sunset. It's the same morning as everything else. Hero moves left to right, dancing road on his left and the brick building on the right. Camera following. And let's make it lively. Pedestrians and traffic throughout."

**[ON-SCREEN] Claude composer input box, same prompt being typed (built up across frames 27:34-27:58):**
> "rewrite the street prompt on this schematic. lighting is bright midday, overhead sun, short hard shadows underfoot -- no sunset, it's the same morning as everything else. hero moves left to right, dancing, road on his left and the brick building on his right, camera following, pedestrians and traffic throughout."

**[ON-SCREEN] Claude's rewritten output (Scene 3 prompt), shown in the response above the Shotlist artifact (28:23-30:19):**
> "Rewrote the street scene as a six-cut sequence. He starts under the tree on the left, sunlight breaking through the leaves. CUT 1 matches the closing tap from Scene 2 exactly -- same framing, same motion, same pose -- then he breaks into the dance off that tap. CUT 2 goes tight on his legs and footwork, CUT 3 is a medium tracking with him, CUT 4 a top-down wide as he approaches the skydancer's spot, CUT 5 a wide frontal dancing beside it until the phone buzzes and he stops, and CUT 6 closes on his face as he taps the ear cup to answer, the dancer writhing behind him. Locked the green backpack on both shoulders in every single cut for continuity."
> (An earlier visible version of this same output also reads: "Rewrote the street prompt (Scene 3) on the attached schematic. Pulled the blocking straight from the map: hero travels left to right, dancing the whole way, road on his left and the brick building on his right, camera tracking alongside him. Lighting is bright midday -- overhead sun, short hard shadows underfoot, no sunset, same morning as every other scene. Pedestrians and passing traffic run throughout, and I tagged the map as @street_schematic so the prompt locks to the layout.") [ON-SCREEN/28:01]

**[ON-SCREEN] Claude shotlist input, beat-by-beat blocking (28:23-29:17):**
> "Hero stands under the tree on the left, sunlight coming through the leaves. cut 1: match the framing and motion of the closing tap from scene 2 exactly -- same pose -- then after the tap he starts dancing. cut 2: tight on his legs, footwork. cut 3: medium, camera tracking him. cut 4: top-down wide, he approaches the skydancer's spot. cut 5: wide frontal, dancing beside it -- phone buzzes, he stops. cut 6: close on his face, he taps the ear cup to answer, dancer writhing behind him. and lock the backpack on both shoulders in every single cut."

**[ON-SCREEN] Claude choreography input, per-cut dance moves (29:53-30:19):**
> "Cut 1: Slow head-bob, left and right, catching the rhythm. Cut 2: Sharp footwork -- skips, stomps, and quick weight shifts. Cut 3: Locking style -- arms snapping into frozen, geometric poses. Cuts 4-5: Hip-hop dance. He spots the skydancer, grooves, then goes full-out -- wide arms, shoulder isolations, stopping on the beat. add the music track as an input -- @audio_1 and have the hero dance in time with its beat. cut 6 -- drop the camera low and tilt up, so the skydancer towers writhing over his shoulder behind him."

**[ON-SCREEN] Claude's refined choreography output (30:08):**
> "Refined the street scene's choreography cut by cut. CUT 1 is a slow head-bob, left and right, catching the rhythm; CUT 2 sharpens into footwork -- skips, stomps, quick weight shifts; CUT 3 goes locking-style, arms snapping into frozen geometric poses; CUTS 4-5 move into hip-hop, where he spots the skydancer, grooves, then goes full-out with wide arms, shoulder isolations, hitting stops on the beat. Added @audio_1 as a music-track input and set him dancing in time with its beat across the scene. CUT 6 now drops the camera low and tilts up, so the skydancer towers writhing over his shoulder behind him."

**[ON-SCREEN] Earlier (prior-scene) prompt block still visible at top of Claude thread (carryover context, 28:01):**
> "add a version -- 2c. keep the same opening and closing tap. swap the middle for a single body-rig snorricam locked on the right ear cup. camera bolted to his body, the headphones rock-solid dead center, everything behind him ripping past in motion blur."
> Claude reply: "Added Prompt 2c. It keeps the same opening double-ear-cup tap with the smile held and the same closing decel-and-stop with the single firm tap (@hero_wet), and swaps the middle for one snorricam -- a body-rig bolted to his torso, the orange-tinged right ear cup rock-solid dead center, the whole stadium ripping past behind him in hard horizontal motion blur. Carries the sunny-midday front-lit lighting."

**[ON-SCREEN] Scene 4 (office) Claude input, Edit 4a (32:21-32:30):**
> "edit 4a -- open on a tab that matches the last cut of Scene 3 exactly, same pose, so it match-cuts clean. then he pushes through the office door, camera following him in. he's dancing the whole way: two head nods, a shoulder roll, a dip[ping step]..."

**[SPOKEN] Scene 4 dance beats (32:20-32:30):**
> "He's dancing the whole way. Two head nods, a shoulder roll, a dipping step, a knee lift, a finger snap, landing on a smirk."

**[ON-SCREEN] SCENES board SFX/prompt text strip (30:44):**
> "expression stays easy, the giant inflatable still writhing above and behind him. SFX: two firm taps, vibration cuts clean. ANC hum resumes."

**[ON-SCREEN] UI labels:** STREET, SCENES, Elements, Canvas, Chats, AI Direct..., Filter, View, Upload, Share, Image, Video, GENERATE, Project timeline, Shotlist, Created a file, Download. Tab title "Give me a prompt for location. Runni..." (the Claude browser tab).

## Techniques & pro tips (the replicable craft - how AND why)

1. **The layout-map / schematic trick (the headline of this window).** Rather than running 20 video generations to fish for correct placement, first generate a top-down/diagrammatic SCHEMATIC in GPT Image 2 that explicitly marks the key landmarks and locks relative position + scale ("lock the skydancer to its right, two times a person's height, on the same line"). Feed that map back into the prompt as a reference so the video model gets geometry "right take after take." Why: it converts a stochastic lottery into a deterministic constraint, saving credits and time. [26:47-27:24]
2. **Map -> Claude -> Seedance pipeline.** GPT Image 2 makes the map; Claude (Opus 4.8) rewrites the full scene prompt AROUND the map (tagging it, e.g. @street_schematic, so the prompt "locks to the layout"); the rewritten prompt is pasted into Seedance to render. Claude is the prompt-engineering layer, not the renderer. [27:25-28:05]
3. **Fix all problems in one rewrite.** He folds lighting continuity (bright midday, hard shadows, no sunset, same morning), motion direction (left to right), set geography (road left / brick building right), and liveliness (pedestrians + traffic) into a single rewritten prompt instead of patching one issue per generation. [27:33-28:00]
4. **Anchor the subject to a fixed object to stop drift.** When the hero "drifts around between takes," pin him to a concrete landmark ("under the tree on the left") to give the AI a stable spatial anchor. [28:12-28:24]
5. **Continuity lock lines.** Add explicit "lock the backpack on both shoulders in EVERY single cut" style lines. Wardrobe/props otherwise flicker between takes; an absolute, per-cut lock removes it. [29:12-29:23]
6. **Choreograph, never just "dance."** Saying "he dances" yields "generic, loose and mushy" flailing. Naming each cut's exact moves (slow head-bob; skips/stomps/weight shifts; locking arms into frozen geometric poses; hip-hop wide arms + shoulder isolations) produces directed, on-beat movement. This is reused identically in Scene 1 and Scene 4. [29:34-30:10, 31:55-32:00]
7. **Drop the real music track in as an input** and instruct the model to dance "in time with its beat" so moves land on the beat. (Seedance bar shows audio "On" and the track loaded as a reference; the prompt tags it @audio_1.) [30:10-30:24, 30:44]
8. **Match-cut between scenes.** Open each new scene's first cut on a frame that matches the LAST cut of the previous scene exactly (same framing, motion, pose) so the edit cuts clean. Used at both the Scene 2->3 boundary ("match the closing tap from scene 2 exactly") and Scene 3->4 ("a tab that matches the last cut of Scene 3 exactly"). [28:38-28:43, 32:06-32:14]
9. **Iterate one prompt, not three.** The whole street scene ("six videos into this one") came from "iterating on one single prompt three times, not fighting three separate ones." The mental model: sometimes build in pieces, sometimes tweak one shot until perfect. [30:57-31:11]
10. **Camera language to create scale/power.** For the climax beat, "drop the camera low and tilt up so the [subject] towers over his shoulder behind him" - low-angle + tilt-up = dominance. [30:28-30:38]
11. **Treat scenes as colored clips on a timeline as you lock them** - the Project timeline visually accrues Scene 1a/1b/1c, 2, 3, 4 with paired waveforms, so progress and audio sync are legible at a glance. [30:51, 32:39]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Brute-forcing geometry** (20 generations to fish a few good seconds) is slow and "burns through credits." Use a map instead. [26:51-27:00]
- **Subject drift between takes** when no spatial anchor is given. [28:14-28:19]
- **Wardrobe/prop inconsistency** ("some badges gave me the backpack, some didn't") unless you lock it explicitly per cut. [29:19-29:23]
- **Generic "mushy" dancing** when you ask for "dance" instead of choreographing named moves. Same failure recurs in the kitchen (Scene 1) and the office (Scene 4). [29:29-29:38, 31:51-32:00]
- **Weak/static entrance** ("the guy is just kind of there") if you do not direct the entrance motion + camera follow. [31:40-31:45]
- Implied: clashing self-generated audio - solved here by loading one real music track and locking moves to its beat (note our CLAUDE.md's "NO MUSIC" footer rule is the inverse default; this creator deliberately feeds a track because he wants beat-synced dance).

## Numbers (credits, generation counts, costs, durations)

- GPT Image 2 schematic render: **GENERATE +7** credits, **4 variations** (count "1/4"), **2K**, **High** quality. [ON-SCREEN/27:13]
- Seedance 2.0 scene render: cost **720 -> 540** credits (discounted), **4 clips** (count "4/4"), **15s** each, **1080p**, **16:9**, audio **On**. [ON-SCREEN/30:44]
- Scene 3 = "**six videos** [cuts] into this one," achieved by "**iterating on one single prompt three times**." [SPOKEN/30:57-31:06]
- Brute-force baseline he avoided: "**20 generations** just to fish out a few good seconds." [SPOKEN/26:53]
- Claude model in use: **Opus 4.8**. [ON-SCREEN]
- Scenes locked by end of window: Scene 1 (1a/1b/1c), Scene 2, Scene 3, Scene 4 (the office climax). [ON-SCREEN timeline/32:39]

## Replication notes (how WE reproduce this at equal or higher level)

1. **Author a schematic map first.** Use `mcp__claude_ai_Higgsfield__generate_image` (or `higgsfield generate create gpt_image_2`) with a top-down/diagram prompt that marks landmarks and locks scale + relative position, attaching the location still as a reference (import via `media_import_url` -> pass returned media_id; or `media_upload_widget` for a local file). Match his settings: 2K, High, 4 variations (~7 credits). Pattern: "make a schematic - mark [landmark], lock [subject] to its [side], it should be [N] times a person's height, on the same line."
2. **Rewrite the scene prompt with Claude (Opus 4.8) around the map.** Tag the map asset (e.g. @street_schematic) so the rewrite references the layout. Fold lighting continuity, motion direction, set geography, and liveliness into ONE rewrite. Have Claude emit a structured shotlist artifact.
3. **Render with Seedance 2.0** via `mcp__claude_ai_Higgsfield__generate_video` (or `higgsfield generate create seedance_2_0`). Attach multiple references (location frames, subject cutout, character ref, AND the music track) as inputs - the MCP supports a `medias[]` array; upload the audio via `media_upload`/`media_confirm` (type file) and reference it. His settings: 16:9, 1080p, 15s, 4 clips. NOTE: our default workspace is 9:16 vertical; this ad is 16:9 landscape, so set aspect explicitly per deliverable.
4. **Encode the six craft locks in our prompt templates:** (a) anchor subject to a named landmark, (b) per-cut continuity lock for wardrobe/props ("backpack on both shoulders in every single cut"), (c) choreograph each cut by named moves rather than "dance," (d) load the real music track and instruct beat-sync, (e) match-cut open each scene on the prior scene's closing pose, (f) low-angle + tilt-up for power beats.
5. **Diverge from our CLAUDE.md "NO MUSIC" footer when beat-synced dance is the goal** - this creator deliberately supplies one unified track as a generation input so moves land on the beat. Add a workspace note: the "NO MUSIC" rule is for avoiding clashing AUTO-generated scores; supplying ONE intentional track as a reference is the exception for dance/rhythm scenes.
6. **Track assembly on a timeline** - mirror his Project-timeline discipline: name clips Scene 1a/1b/1c/2/3/4 and pair each with its audio waveform, concat with ffmpeg per our step-8 recipe (re-encode if cut points freeze).
7. **Cost-control posture:** the map trick is the cheap-per-outcome move - 7-credit schematics steer 540-credit video batches, so spending a few credits on a map before each expensive Seedance batch is the cost-optimal pattern.
