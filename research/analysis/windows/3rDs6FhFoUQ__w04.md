# 3rDs6FhFoUQ__w04 - Stage2 shotlist & Claude skill + style prefix/named prompts + Stage3 start (12:16-15:08)

## What happens (chronological, timestamped)

- **[12:16-12:17]** "STAGE 2 / THE SHOTLIST" title card (green glow, dot-matrix). Transition from Stage 1 (asset locking) to Stage 2. [ON-SCREEN: "STAGE 2", "THE SHOTLIST"]
- **[12:17-12:24]** Narrator frames Stage 2: Stage 1 produced "a pile of locked assets"; Stage 2 "turns them into actual prompts. And this is where most people bleed credits."
- **[12:26-12:40]** The credit-bleed trap, stated explicitly: "You open [Seedance], you start typing a prompt from scratch, you overload it, you hate the result, tweak it, run it again, and 20 generations later, you spend a fortune, and your initial idea is a mess."
- **[12:42-12:45]** Core principle: "First, I never write prompts by hand. I use a skill I built in [Claude]."
- **[12:49-12:58]** Defines a skill: "A skill is a file you load into Claude that teaches it to do one job exactly your way. This one does a single thing. It writes shot lists with prompts tailored for [Seedance] 2.0."
- **[13:02-13:13]** What is baked into the skill file: "Everything we learned making our last film, how [Seedance] wants a shot described, what holds character consistency, what breaks it, all of it is packed into this one file. It's in the description." [ON-SCREEN ~13:13: "LINK IN THE DESCRIPTION" green pill on laptop]
- **[13:16-13:19]** "Follow it once and Claude stops guessing and starts writing prompts like we would. New chat."
- **[13:16]** Claude UI shown: "Higgsfield" workspace pill, "Moonlit chat?" greeting, model selector reads **Opus 4.8 / High**. Input box already has a PDF attached, the skill invoked as `/seedance-director-shotlist`, and text "The PDF is the script." [ON-SCREEN]
- **[13:19-13:24]** "Now I give it three things. First, the script. I wrote the whole ad out beforehand." Script PDF shown full-screen (see verbatim below). [ON-SCREEN]
- **[13:24-13:39]** Reads the ad concept aloud (matches the on-screen Concept block): everything is loud at once (mower, traffic, boss); "one tap on his headphones switches the whole world off... One beat per scene."
- **[13:39-13:53]** "Second, every locked asset. This is the part most people skip, and it's why their prompts come out generic. I don't just describe the assets to Claude. I upload them, all of them, straight from the canvas. The more you can actually see, the better it writes." On-screen the attachment row fills with thumbnails (PDF + man in pink shirt + man in black suit + beige over-ear headphones + tan/orange sneakers).
- **[13:55-13:58]** "And third, I name each one so Claude knows exactly what it's looking at." (This is the @-handle naming convention shown later in the shotlist.)
- **[14:00-14:05]** "Now it cooks every scene broken into prompts, each one written for [Seedance]."
- **[14:08-14:17]** The shotlist is "not a pile of separate prompts. It's a shotlist. One connected document... connected two ways that matter."
- **[14:17-14:28]** Connection #1, the **Style Prefix**: "This block at the top is the style prefix. Lighting, camera, color, the whole look. It's glued to every single prompt in the document. You change it once and it changes everywhere." Style Prefix block shown on screen. [ON-SCREEN]
- **[14:30-14:40]** Connection #2, **named prompts**: "every prompt has a name. So I can talk to Claude like an editor and say 'edit prompt 1a, do this' and only that one changes. Everything else stays locked."
- **[14:41-14:49]** Payoff vs one-at-a-time prompting: "You're not juggling 20 loose chats. You're editing one connected thing. That's the framework."
- **[14:49-14:54]** "Now let's generate and watch it break and watch me fix it." Transition.
- **[14:54-14:57]** "STAGE 3, SCENE GENERATION." (Stage 3 begins.)
- **[14:57-15:06]** Honesty setup for Stage 3: "I'm not going to say that the first try works because it rarely does. So I'm going to run each prompt, tell you exactly what's wrong, and show you what I'm typing back to [Claude] to fix it. So I'm grabbing the first..."

## Tools / models / features used (exact names)

- **Claude** (Anthropic) running inside the **Higgsfield** Apps/workspace surface (top pill reads "Higgsfield", greeting "Moonlit chat?"). [13:16 ON-SCREEN]
- **Model: Opus 4.8**, effort/quality setting **High** (model selector bottom-right of the Claude input box). [13:16, 13:30, 13:52 ON-SCREEN]
- **Custom Claude Skill: `/seedance-director-shotlist`** - a user-built skill file loaded into Claude that writes Seedance-2.0-ready shotlists. Linked in the video description. [13:16-13:13]
- **Seedance 2.0** - the target video model the shotlist prompts are tailored for. [12:58-13:00, 14:05]
- The shotlist itself is the output artifact: a single connected document with a **Global Style Prefix**, **Asset references** (@-handles), and **named, numbered prompts** (Prompt 1A, 1B, ...) each with a **COPY** button and a **checkbox** to tick scenes off. [14:22-14:50 ON-SCREEN]
- Input modality: PDF (the script) + uploaded reference images pulled "straight from the canvas" (Stage-1 locked assets). [13:19-13:53]

## Exact settings & parameters

- **Claude model:** Opus 4.8, effort = High. [13:16 ON-SCREEN]
- **Script spec (PDF header):** "~60 sec . 16:9 . diegetic sound, no music". [13:20 ON-SCREEN]
- **Per-prompt duration label:** each shotlist prompt is tagged "**15S**" (e.g. "PROMPT 1A . 15S", "PROMPT 1B . 15S"). So each shot = 15 seconds. [14:09, 14:37 ON-SCREEN]
- **Style Prefix technical values (applied to EVERY prompt):** 8K IMAX commercial; aspect **16:9** widescreen; Photorealistic, "no 3D render, no game engine"; **Color ratio 60:30:10** (dominant / secondary / accent); Camera = physical cine lens, **180 degree shutter** motion blur; **24fps** smooth motion, 8K detail, no jitter. [14:22 ON-SCREEN]
- **# of uploaded reference images:** at least 5 visible in the attachment row (script PDF + 4-5 image thumbnails); the shotlist references **10 named assets** (@hero, @boss, @headphones, @sneakers, @bag, @skydancer, @kitchen, @stadium, @street, @office). [13:52, 14:33 ON-SCREEN]
- No resolution/seed/credit selector for video is shown in THIS window (that is Stage 3, after 15:08).

## Verbatim prompts / on-screen text

### [ON-SCREEN, 13:20] The Script PDF (full readable text)

> **Script**
> _~60 sec . 16:9 . diegetic sound, no music_
>
> **Concept.** One tap on the headphones and the noise of the world switches off. Our hero moves through an irritatingly loud day inside his own calm bubble of silence — and in the end gives that calm even to his shouting boss.
>
> **SCENE 1 — INT. KITCHEN — MORNING**
> Outside the window, a neighbour roars back and forth with a lawnmower. Hero walks in, glances at the source of the noise, and one corner of his mouth pulls into a knowing smirk.
> He picks up the headphones and slips them on in one motion. The instant they seal, the roar is gone — shoulders drop, a calm exhale, his head starting to nod to an inner beat.
> In the quiet he calmly makes coffee: scoops ground coffee into the moka, screws it shut, sets it on the stove and lights the burner. The moka gurgles — he pours espresso into a cup and takes a slow, savouring sip.
> Then, still grooving, he drops his sneakers into the backpack, zips it shut, swings it onto one shoulder and dances his way to the door. At the door he holds a beat, taps a finger on the [headphone cup, and steps out.]

### [ON-SCREEN, ~13:46] Script PDF (Scene 2/3 fragments, scrolled)

> [warm-up: a lunge, jumps in place, a roll of the neck, a swing of the arms — then explodes into a] sprint.
> He runs flat out. Tight close on the headphones at his ear — rock-solid, not a millimetre of bounce, a bead of sweat tracing past the chrome cup.
> He decelerates and stops, fully sweat-soaked, hands on knees, chest heaving. A beat — then he lifts his head into a wide, breathless grin.
> **SFX** — a small tactile "tik" on the headphone tap -> breath, footfalls on the track, wind — all under the muffled ANC hum.
>
> **SCENE 3 — EXT. STREET — DAY**
> On the sidewalk, Hero taps a finger on the headphone cup and his head drops into the bea[t]; [he] sets off down the street, grooving. He spots an inflatable tube dancer (skydancer) flailing in [the] wind — and dances his way right up beside it.
> Side by side with the skydancer he dances in loose sync. Mid-move a call comes in — with[...]

### [ON-SCREEN, 13:16] Claude input box

> [Higgsfield]  ✳ Moonlit chat?
> [attached: PDF thumbnail (+ later: pink-shirt man, black-suit man, beige headphones, orange sneakers)]
> `/seedance-director-shotlist`
> The PDF is the script.
> [model] Opus 4.8  High

### [ON-SCREEN, 14:22] Shotlist instructional banner (top of generated doc)

> Tick scenes as you finish them — your progress saves automatically. Click the Copy button on any prompt to grab the full text (Style Prefix + Characters + Scene + Cuts). SFX notes sit under each prompt as a sound-design reference — they are not part of the copied prompt. Want changes? Tell Claude what to revise and the file updates.

### [ON-SCREEN, 14:22] Global Style Prefix (applied to every prompt) — VERBATIM

> ▾ **Global Style Prefix** (applied to every prompt)
>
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

### [ON-SCREEN, 14:24-14:33] Asset references — described to match the source images (carry identity across every cut) — VERBATIM

> **Asset references** — described to match the source images (carry identity across every cut)
> **@hero** — lean man, late 20s, reddish-brown curly hair, fair freckled skin, small gold hoop earrings, dusty-rose short-sleeve shirt open over a white tee, light-wash baggy jeans, black-and-white low-top Converse.
> **@boss** — heavy-set man, 50s, grey slicked-back hair, thin rimless glasses, dark navy suit, white shirt, dark maroon tie, jowly and stern.
> **@headphones** — white over-ear ANC headphones, chrome circular ear cups, white padded headband.
> **@sneakers** — cream knit running shoes, coral-to-orange gradient wave on the midsole, black laces, black outsole.
> **@bag** — washed dark-green canvas backpack, round embroidered patch + tan "ADVENTURE" woven label, front zip pocket.
> **@skydancer** — teal inflatable tube dancer with orange zigzag chevron pattern, big smiling face, mounted on a black blower base.
> **@kitchen** — spacious sage-green country kitchen, white cabinets, stainless gas range under a window stage-left, white marble island centre, hanging copper pot rack, French glass garden doors stage-right, hardwood floor.
> **@stadium** — red running track with white lane lines, empty grey concrete bleachers stage-left, bright blue sky, leafy trees, a white event tent on the infield, sunny haze.
> **@street** — sunny Brooklyn corner, red-brick building with a green-awning "BROOKLYN DELI & GROCERY", red fire hydrant, parked white box truck, hazy Manhattan skyline behind, wide crosswalk, leafy tree stage-left.
> **@office** — warm corporate office, wide windows along the back wall with strong low-sun backlight over a city/hills view, dark wood desks, a metal wire shelving rack with file boxes stage-left, beige carpet, office chair.

### [ON-SCREEN, 14:09-14:45] PROMPT 1A . 15S (Scene 1) — VERBATIM (header + scene + cuts)

> ☐ **1.** INT. KITCHEN — MORNING. The lawnmower roar dies the instant the headphones go on; he brews a moka, dances to the door, and clicks the cup as he leaves.
>
> **PROMPT 1A . 15S**   [COPY]
>
> [Style Prefix block repeated verbatim — Style / Lighting / Color / Camera / Skin / Acting / Physics / Composition / Continuity / Technical / Audio]
>
> **Characters:**
> HERO (@hero) — lean man, late 20s, reddish-brown curly hair, fair freckled skin, small gold hoop earrings, dusty-rose short-sleeve shirt open over a white tee, light-wash baggy jeans, black-and-white low-top Converse. White over-ear ANC headphones (@headphones, chrome ear cups) rest on the marble island; the dark-green canvas backpack (@bag) sits beside them.
>
> **Scene:**
> A sage-green country kitchen (@kitchen), early morning. A stainless gas range sits under a window on the left wall; a white marble island fills the centre; French glass garden doors stand stage-right, opening onto a sunlit green garden where a NEIGHBOUR pushes a lawnmower across the lawn. An open aluminium moka pot, its funnel basket, a glass jar of ground coffee and a small white ceramic cup sit on the island. Hero enters from a hallway doorway centre-back.
>
> **CUT 1** — Wide static, 28mm, eye-level, contre-jour from the garden doors:
> Hero walks in from centre-back, morning light raking the marble island, dust motes in the haze. A harsh mechanical drone bleeds in — his head turns to the French doors stage-right; focus racks through the glass to the neighbour dragging a roaring lawnmower across the garden, grass spraying. A slow, knowing smirk pulls one corner of his mouth.
>
> **CUT 2** — Medium close, 50mm, push-in to chest:
> Hero's hand closes around the white headphones (@headphones) on the island and lifts them over his ears in one smooth motion; the chrome cups seal. The instant they do, his whole body softens — shoulders drop a full inch, eyes half-close, a calm exhale. The roar is gone, replaced by a low private hum. His head begins a faint nod on an inner beat.
>
> **CUT 3** — Tight insert into medium, 85mm, slight top-down over the island, easing back:
> Hands working in the calm: he scoops dark ground coffee from the glass jar and taps it level into the moka's funnel basket, a fine dusting drifting in the backlight. He seats the basket into the base and screws the top half on, wrists turning until it cinches tight. He sets the assembled moka onto the gas range stage-left and clicks the burner — a soft blue ring of flame catches under it. A beat later the moka gurgles; he lifts it and pours dark espresso into a small white ceramic cup, steam curling in the backlight. He raises the cup, takes a slow, savouring sip, eyes half-closing, and lets out a satisfied breath — head still nodding to his unheard beat.
>
> **SFX:** _quiet kitchen -> loud lawnmower roar swelling -> sharp headphone "click" -> hard drop into low muffled ANC hum, the coffee scoop, the metallic screw of the moka, the burner click, the soft moka gurgle, the pour and a quiet sip all soft and close underneath._

### [ON-SCREEN, 14:37] PROMPT 1B . 15S (Scene 1, continued) — header + opening

> **PROMPT 1B . 15S**   [COPY]
> [Style Prefix block repeated verbatim]
> **Characters:** HERO (@hero) — [same identity line]... headphones (@headphones, chrome ear cups) **on**, fully relaxed, head and shoulders moving to an unheard beat. The cream [knit running shoes/@sneakers...]

### [ON-SCREEN, various] Other text
- [12:16] "STAGE 2" / "THE SHOTLIST"
- [13:13] "LINK IN THE DESCRIPTION" (green pill)
- [14:54] "STAGE 3, SCENE GENERATION" (spoken; transition)

## Techniques & pro tips (the replicable craft - how AND why)

1. **Never hand-write Seedance prompts; drive them from a purpose-built Claude skill.** [12:42] A "skill" = a single file loaded into Claude that encodes everything learned from prior films: how Seedance wants a shot described, what holds vs. breaks character consistency. WHY: stops Claude from guessing and stops the creator from improvising prompts they will hate and re-run 20 times.
2. **Feed Claude exactly three inputs:** (1) the full pre-written script as a PDF, (2) every locked asset image uploaded directly ("straight from the canvas," not described in words), (3) a name for each asset. [13:19-13:58] WHY for #2: "The more you can actually see, the better it writes" — generic prompts come from describing assets instead of showing them. WHY for #3: naming lets Claude know exactly what each image is and lets the creator address shots like an editor.
3. **The Global Style Prefix is the single source of truth for look.** [14:17] One block (lighting, camera, color, physics, continuity, audio) is glued to the top of every prompt. Change it once, it propagates everywhere. WHY: guarantees visual continuity across cuts and lets you re-grade the whole film with one edit.
4. **Name and number every prompt (1A, 1B, 2A...).** [14:30] Lets you talk to Claude like a film editor: "edit prompt 1a, do this" changes only that shot, everything else stays locked. WHY: surgical iteration on one connected document beats juggling 20 loose chats.
5. **@-handle every recurring entity (characters, props, locations) with a fixed physical description.** [14:24] Each @handle (@hero, @boss, @headphones, @sneakers, @bag, @skydancer, @kitchen, @stadium, @street, @office) carries an explicit identity line "described to match the source images" so identity carries across every cut. WHY: prevents identity drift between shots.
6. **Pack each 15s prompt with explicit CUTS, not one continuous description.** [14:09] Prompt 1A breaks a single 15s shot into CUT 1 (wide 28mm), CUT 2 (medium-close 50mm push-in), CUT 3 (tight insert 85mm) — each with lens, framing, and beat. WHY: multi-shot internal cutting reads as cinema, not as an AI "moving portrait" (mirrors the pipeline's own motion-beat doctrine).
7. **SFX lives UNDER each prompt as a sound-design reference, deliberately excluded from the copied prompt.** [14:22 banner] WHY: the SFX arrow-map (e.g. "quiet kitchen -> loud lawnmower roar -> sharp headphone click -> ANC hum") guides post audio without polluting the video model's text.
8. **Bake hard negative/look constraints into the prefix:** "no 3D render, no game engine," "no artificial lightning," "no floating props," "no identity drift," "no jitter," "No music. No subtitles." [14:22] WHY: these are the recurring AI failure tells; pre-empting them in the always-applied prefix removes them everywhere at once.
9. **Photoreal craft vocabulary that sells realism:** pore-level realism, vellus hair, asymmetric moles, capillary flush, catch-lights, micro-pauses before reactions, "characters never standing, always reacting," 180° shutter motion blur, 24fps, 60:30:10 color ratio, rule-of-thirds + golden ratio. [14:22]
10. **Built-in workflow ergonomics:** checkboxes to tick finished scenes (auto-saves progress) and a per-prompt COPY button that grabs "Style Prefix + Characters + Scene + Cuts" as one paste-ready block. [14:22 banner]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **The credit-bleed trap [12:26-12:40]:** opening Seedance and typing a prompt from scratch -> overloading it -> hating the result -> tweaking and re-running -> "20 generations later you spend a fortune and your initial idea is a mess." The whole shotlist system exists to avoid this.
- **Describing assets in words instead of uploading them [13:44]:** "This is the part most people skip, and it's why their prompts come out generic." Upload all locked assets directly from the canvas.
- **Not naming the assets [13:55]:** without names Claude doesn't know what each image is; addressing/editing individual shots becomes impossible.
- **Juggling many separate prompts/chats [14:45]:** loses the connection between style and per-shot edits; the connected, named shotlist replaces "20 loose chats."
- **Expecting first-try success [14:57]:** "I'm not going to say that the first try works because it rarely does." The honest Stage-3 loop assumes breakage and shows the fix typed back to Claude.

## Numbers

- Stage 2 of a 3-stage workflow (this window: end of Stage 2 -> start of Stage 3). [12:16, 14:54]
- Script target length: **~60 seconds**, **16:9**. [13:20]
- Per-prompt shot duration label: **15S** (15 seconds each). [14:09, 14:37]
- Color ratio: **60:30:10**. [14:22]
- Frame rate: **24fps**; shutter **180°**; detail target **8K IMAX**. [14:22]
- Named asset handles in the shotlist: **10** (@hero, @boss, @headphones, @sneakers, @bag, @skydancer, @kitchen, @stadium, @street, @office). [14:24-14:33]
- Reference images uploaded in the attachment row: **~5 visible** (PDF + 4 image tiles). [13:52]
- "20 generations" = the wasted-credit horror number when prompting from scratch. [12:35]
- No explicit credit cost / balance shown in this window.

## Replication notes (how WE reproduce this at equal or higher level)

- **This is the highest-leverage technique in the whole video for us.** Our pipeline already prescribes a 7-part still framework and timestamped motion beats; this window adds the missing **orchestration layer**: a single Claude skill that ingests (script PDF + uploaded reference images + @-names) and emits ONE connected shotlist with a Global Style Prefix + named, numbered, cut-broken 15s prompts. We should build/ship an equivalent skill (call it `seedance-director-shotlist`) in this repo's `examples/prompts/` + `playbook/`.
- **Style Prefix as a reusable header:** store the verbatim prefix above as a template (8K IMAX, 16:9, no-3D/no-game-engine, natural contre-jour only, 60:30:10 color, 180° shutter, 24fps, pore-level skin, physics/continuity locks, "No music. No subtitles."). One edit re-grades the whole film. This maps directly to our framework's parts 1, 5, 6, and the "NO MUSIC / diegetic only" footer we already mandate.
- **@-handle identity registry:** for any multi-shot reel, define an Asset references block at the top with one fixed physical-description line per recurring character/prop/location, each "described to match the source images." This is a stronger, image-anchored version of our "Subject identity lock" — and it generalizes our Soul-ID approach to props and sets, not just faces.
- **Cut-broken prompts inside one 15s shot:** encode CUT 1/2/3 with explicit lens (28mm wide -> 50mm medium push-in -> 85mm tight insert) and per-cut beats. This is the on-screen confirmation of our "multi-shot reads as cinema" doctrine; adopt the lens-progression as a default shot-grammar template.
- **SFX-under-prompt convention:** keep a sound-design arrow map per prompt that is NOT pasted into the video model (it guides post audio). Add this as a field in our prompt `.txt` files (commented or in a sibling `_sfx.txt`).
- **Via Higgsfield MCP/CLI:** Generate stills/locked assets with `generate_image` (GPT Image 2 default), name + store each, then run the named prompts (CUT-broken, prefix-prepended) through `generate_video` / `seedance_2_0` with the matching reference image per shot (`--image` or `medias[]`). Iterate per-shot the way the creator iterates per-named-prompt: regenerate ONLY the failed shot, never the whole batch — this is the credit-discipline payoff (avoid the "20 generations" bleed). Use `balance` / `show_plans_and_credits` to gate big batches.
- **Model setting to mirror:** the shotlist is authored by **Claude Opus 4.8 at High effort** inside the Higgsfield Claude surface; we replicate by running our skill on Opus-class at max effort, never downgraded.
- Note: every readable on-screen surface in this window was captured verbatim at 1024px; the only fragments not 100% legible were sentence-end words clipped by the picture-in-picture overlay (reconstructed in brackets above from context).
