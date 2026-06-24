# DEFINITIVE TECHNIQUE REPORT — "Seedance 2.0 Complete Breakdown: Every Format Going Viral Right Now"

- **Video ID:** PsQovs2FwqQ
- **Channel:** Higgsfield · **Uploaded:** 2026-04-03 · **Runtime:** ~11:34
- **Sources synthesized:** window analyses `__w01`, `__w02`, `__w03`; `harvest-PsQovs2FwqQ.md` (description + the official "Full Prompts" share page + the `seedance-director` Claude skill); full transcript.

---

## 1. Overview + headline result

This is a format-teardown tutorial, not a single build. The host (Higgsfield's creator-marketer) demonstrates **five viral short-form video formats**, all produced with **Seedance 2.0**, Higgsfield's then-newest video model, pitched as **Higgsfield-exclusive**. The thesis: every clip shown got "millions of views with no cameras and no crews," and each was generated in **a single Seedance 2.0 generation** from one carefully structured text prompt (sometimes plus reference images). The five formats: **(1) Transformations, (2) Orbs / first-person power, (3) POVs, (4) Fights, (5) Animation.**

The headline craft result: Seedance 2.0 will execute a **15-second, multi-shot, fully choreographed sequence inside one generation** (e.g., a rooftop train katana duel that includes a 360 orbit, a slow-motion hair-severing dodge, an over-the-edge fall, and an underwater continuation), and will also **self-direct an entire scene from a ~6-word prompt** ("Fight of a 3D person with 2D"). The promoted workflow is three steps: **IDEA → CLAUDE → HIGGSFIELD**. Higgsfield gives away two grab-assets to drive adoption: a free `seedance-director` Claude skill (plain English → cinematic prompt) and the full verbatim prompt library used in the video. The commercial hook in the description: **"UP TO 70% OFF. 7 days of UNLIMITED for new users."** No per-clip credit cost or balance is shown anywhere on screen.

---

## 2. The complete end-to-end workflow (numbered, reproducible)

The tutorial's stated production loop, generalized across all five formats:

1. **Pick a format whose engine is rewatchability.** All five win for the same reason: short + rewatchable + one generation. Choose Transformation, Orb, POV, Fight, or Animation based on the idea.
2. **Decide the input mode for this clip** by reuse need and complexity:
   - **Text-to-video (T2V):** no references; fastest; good for one-offs and for harvesting the model's own ideas.
   - **Image-to-video, location-only reference:** feed exactly ONE reference image (the environment) and let the prompt invent everything else. Used for the Orb format.
   - **Image-to-video, multi-asset references:** generate each element separately in **Soul Cinema** (character, location, secondary character, monster), then feed 2–4 labeled references. Required for a **recurring character** with consistent identity.
   - **Start-frame-to-video:** generate one establishing frame in Soul Cinema, animate it (POV gladiator, Animation #1).
3. **Generate the still assets in Soul Cinema** (only for I2V / start-frame modes). For characters, generate turnaround sheets (front / profile-L / back / profile-R / 3-4) so identity holds across the multi-shot sequence.
4. **Write the prompt with Claude** (the IDEA → CLAUDE step). Type plain-English intent; Claude returns a structured cinematic prompt. The video promotes a **free `seedance-director` Claude skill** for exactly this. The prompt must follow the format-specific template (Section 5) and the **global rule: state shot count + total duration + aspect ratio at the top.**
5. **Generate in Higgsfield with Seedance 2.0** (the HIGGSFIELD step). Pass the prompt and any reference / start images. Output is a single multi-shot clip.
6. **Apply format-specific craft levers** inside the prompt (realism negatives, inline `[VFX:]` brackets, `RAMPS TO SLOW MOTION / SNAPS BACK`, negative-camera lock for POV, dedicated SFX block, sound footer).
7. **Refine if necessary** (the workflow diagram explicitly says "refine if necessary") and regenerate.
8. **Publish.** The CTA: prompts are in the description, go test them. (Our pipeline adds: run `virality_predictor` and assemble before posting — Section 8.)

---

## 3. Tools / models / features with exact settings

| Tool / feature | Role in the video | Exact settings / notes |
|---|---|---|
| **Seedance 2.0** | The only video model. Does T2V, I2V, and start-frame-to-video. Single generation = full multi-shot clip. | Every published prompt closes `Total: 15s / N shots / 16:9`. 15s is the model's effective ceiling here (the Claude skill states a **hard cap of 15s, default 10s**). |
| **Higgsfield** ("Higgsfield.ai") | The platform / generation surface hosting Seedance 2.0. | Seedance 2.0 pitched as Higgsfield-exclusive, live for all plans worldwide. |
| **Soul Cinema** | Generates the source stills: characters, locations, secondary characters, monsters, start frames. | Character turnaround sheets (front/profile/back/3-4) for identity. Feeds I2V references and start frames. |
| **Claude + free `seedance-director` skill** | The prompt-engineering layer (IDEA → CLAUDE). Plain English → structured cinematic prompt. | Anthropic orange starburst spinner shown on screen confirming the skill runs. Skill outputs **bilingual EN+ZH JSON**, age-blind, JSON-only. (Full skill anatomy in Section 5.4.) |
| **Image-to-video reference modes** | Two distinct flavors shown. | "Input 1..N" labeled refs. Burger = 4 refs; Bus = 3 refs; Orbs = 1 (location only); Fights = 2 (the two actors); Animation #1 = 1 start frame. |
| **Aspect ratio** | Every demo clip and the whole published library. | **16:9 landscape** (NOT 9:16 vertical). The share-page intro text says set 9:16 for Reels/TikTok, but every shipped example is 16:9. |
| **Frame rate / format cues (in-prompt)** | Style directives, not UI toggles. | Animation #1 specifies `2.35:1, 24fps` inline (while still closing `Total: ... 16:9`). |
| **Generation time** | Implied once. | Animation #1: "~5 minutes" turnaround mentioned. No other timings shown. |

**Settings the video does NOT show (do not invent):** no on-screen resolution (2k/4k) toggle, no seed, no quality slider, no credit cost, no balance. All clips are presented as finished assets on a virtual wall, never inside the live generation panel.

---

## 4. The full verbatim prompt library

Two prompt schemas coexist. **(A)** The hand-authored library used IN the video (numbered `Shot N:` or timed `0–3s` segments, closing with a `Total:` line) — from the official share page, cross-verified against on-screen panels. **(B)** The `seedance-director` Claude skill output schema (bilingual JSON, Style/Dynamic/Static) — the generator the video promotes. Below is library (A) verbatim. The 16 input reference images live on the Contentful CDN `images.ctfassets.net/91663d1w6kgm/...` (full URLs in `harvest-PsQovs2FwqQ.md` §2).

> **Global rule (share page, verbatim):** "always specify your shot structure upfront. State the number of shots, the total duration, and the aspect ratio at the top of the prompt. Everything else follows from there."

### FORMAT 1 — TRANSFORMATIONS

**Prompt 1 — Burger** · 4 image refs (girl, truck, location, zombie) · `15s / 6 shots / 16:9` · [LIBRARY + ON-SCREEN panel "Prologue", both agree]
> Montage, multi-shot action Hollywood movie, don't use one camera angle or single cut, cinematic lighting, photorealistic, 35mm film quality, professional color grading, sharp focus, high detail texture, film grain, depth of field mastery, ARRI ALEXA aesthetic
> A pink-haired girl with glasses, cream top and jeans sits on the hood of a white pickup truck under a concrete overpass at dusk, casually eating a burger. A shallow river channel stretches behind her, power lines and distant bridges framing the golden sky. A pale zombie with wet dark hair, bruised eyes and a blood-stained white shirt sprints toward her from the shadows of the channel. The girl calmly sets down the burger, her body erupts into a massive pale tusked creature with elongated limbs and clawed hands, devours the zombie whole, then shrinks back to human form and picks up the burger. Handheld shake throughout, dark comedy pacing with horror undertones.
> Shot 1: Medium shot of the girl sitting cross-legged on the truck hood, chewing the burger lazily, golden dusk light catching her glasses and pink hair. Camera sways gently, ambient and calm.
> Shot 2: Wide shot of the concrete channel as the zombie bursts from the shadows under the bridge, sprinting with jerky unnatural strides across the dry riverbed toward the truck. Camera shakes tracking the approaching threat.
> Shot 3: Close-up on the girl's face as she notices the zombie, chewing slows, eyebrows rise with mild annoyance rather than fear. She sets the burger down on the hood beside her.
> Shot 4: Medium shot as the girl drops off the hood and her body violently expands and twists upward into the massive pale tusked creature, spine cracking, limbs stretching, jaws splitting open wide, towering over the truck. Camera jolts with each bone-snap of the transformation.
> Shot 5: Wide low-angle as the creature lunges forward and catches the charging zombie in its enormous clawed hand, lifts it off the ground and swallows it whole in one grotesque bite, jaw unhinging. Camera shudders with the impact.
> Shot 6: Medium shot as the creature rapidly shrinks back into the girl, standing calmly beside the truck. She hops back onto the hood, picks up the burger, takes another bite and keeps chewing as if nothing happened.
> Total: 15s / 6 shots / 16:9

- **Message the host typed to Claude [ON-SCREEN, t=02:13]:** "Enhance this prompt: The pink haired girl turns into a monster, eats the girl running by, turns back into herself and continues eating her burger."
- **Pro tip (verbatim):** "For monsters and anything that's supposed to feel real — if the skin looks too smooth or plasticky — add 'no 3D, no cartoon, no VFX' to the prompt. This forces Seedance into ultra-realism."

**Prompt 2 — Bus** · 3 image refs · `15s / 6 shots / 16:9` · [LIBRARY]
> Montage, multi-shot action Hollywood movie, don't use one camera angle or single cut, cinematic lighting, photorealistic, 35mm film quality, professional color grading, sharp focus, high detail texture, film grain, depth of field mastery, ARRI ALEXA aesthetic
> Inside a suburban bus packed with passengers, a red-haired girl in white tank top, cat-eye sunglasses, cross necklace and headphones sits unbothered while outside a colossal dark-blue rocky creature with sharp shoulder horns and wide jagged teeth rampages through the street, smashing buildings. All passengers press against the left windows in terror. The girl calmly opens the right window, climbs onto the roof, transforms into a green-armored robo-girl, destroys the creature with one massive blast, then drops back inside as a human. Handheld shake throughout, escalation arc from calm to explosive to calm.
> Shot 1: Wide shot inside the bus, passengers screaming and pressing against left windows, the massive creature visible through glass crushing a building. The red-haired girl sits on the right side, headphones on, bobbing her head. Camera shakes from the creature's footsteps.
> Shot 2: Close-up on the girl as she glances left, lowers her sunglasses slightly, then calmly slides open the window beside her. Wind catches her red hair. Camera trembles with the bus vibration.
> Shot 3: Medium shot from outside as she pulls herself through the window and onto the bus roof, hair whipping in the wind, the creature towering in the background demolishing a storefront.
> Shot 4: Medium close-up on the roof as green energy ribbons spiral up her body, armor plates snapping onto her limbs and torso piece by piece, visor locking over her eyes, cannon assembling on her arm. Camera circles tight, jolting with each plate impact.
> Shot 5: Wide low-angle as the green robo-girl stands on the bus roof, plants her feet, and fires a devastating energy beam at the creature in slow motion, the blast punching through its chest, chunks of rocky hide exploding outward against the cloudy sky. Camera shudders with the recoil.
> Shot 6: Medium shot inside the bus as she drops through the window, green armor dissolving into particles mid-fall, landing in her seat as a human, putting her headphones back on. Passengers stare at her. She looks out the window.
> Total: 15s / 6 shots / 16:9

- **Pro tip (verbatim):** "For comedy scenes — write 'add a visual gag in the background' and Seedance will invent one without you describing it."

### FORMAT 2 — ORBS (first-person power)
> Page note: "Orbs are single continuous POV shots — the camera is the character's eyes. The formula is always the same: one shot, first-person perspective, hyper-chaotic handheld motion, 15 seconds. What changes is the power, the environment, and the enemy."
> Pro tip (verbatim): "Specify the VFX inline inside the action description using brackets — [VFX: branching electric circuits pulsing with white-blue current]. This tells Seedance exactly what the power looks like on the character's body without breaking the shot description."

**Prompt 3 — Orb Electro** · 1 image ref (location only) · `15s / 1 shot / 16:9` · [LIBRARY + ON-SCREEN panel, fully legible, both agree]
> Single continuous shot, first-person POV perspective, the camera IS her eyes, hyper-chaotic handheld motion, completely unstabilized, violent raw human movement, constant micro-jitters, aggressive head swings, abrupt jerks, frequent over-rotation and harsh correction, moments of near motion blur loss, no smoothness at all, no stabilization, wide-angle lens (strong distortion), subtle chromatic aberration near frame edges, 15 seconds, her hands always visible in frame, no music only raw SFX, cinematic lighting, photorealistic, grounded realism, strong 35mm film look, heavy film grain, sharp but imperfect focus, noticeable focus breathing, motion blur on fast actions, halation on highlights, soft highlight rolloff, slightly desaturated tones, ARRI ALEXA aesthetic, practical VFX feel, minimal CGI look, natural imperfections
> In a storm-soaked industrial ruin, her hand snaps forward catching a crackling violet lightning sphere suspended between broken metal beams, electricity arcing violently between surfaces, she crushes it instantly — blinding energy surges through her fingers as fractal lightning veins explode across both forearms [VFX: branching electric circuits pulsing with white-blue current, sparks jumping between fingers], the ground trembles as enemies emerge — dozens of jagged obsidian creatures crawl rapidly across walls and ground, their glowing red cores flickering, while a colossal iron titan rises behind them, towering above ruined towers, its chest a massive rotating electromagnetic core crackling with energy, she lunges forward — first strike, she grabs a creature mid-leap and overloads it, its body bursting into a spray of glowing shards, second attack, she slams both hands down releasing a radial lightning surge that chains between multiple enemies, frying them mid-motion, the titan retaliates firing a massive beam of compressed energy, she sidesteps violently, catching the beam with one hand, redirecting it upward while sprinting straight at the titan, she runs up its collapsing body using magnetic pulls, reaches the core and drives both hands inside, unleashing a catastrophic surge, RAMPS TO SLOW MOTION as the core fractures, energy tearing outward in layered shockwaves, metal plates peeling away — SNAPS BACK, she rockets skyward, both lightning-glowing hands at frame edges, looking down as the titan collapses in a chain reaction explosion, electrical storms spreading across the battlefield below
> SFX: electric crackle, sphere hum surge, energy burst, crawling creature skitter, deep metallic titan rise, sharp discharge pop, lightning chain blast, slow-motion electric hum stretch, snap impact, beam charge roar, energy deflection crack, metal tearing, core overload rumble, slow-motion energy rupture, explosive collapse, upward blast whoosh, distant thunder roll, debris falling
> Total: 15s / 1 shot / 16:9

**Prompt 4 — Orb Ice** · 1 image ref (location only) · `15s / 1 shot / 16:9` · [LIBRARY; on-screen partial confirms]
> [Same technical header block as Orb Electro, verbatim.]
> Location: A massive frozen ship graveyard trapped inside a collapsed glacial canyon. Dozens of enormous rusted cargo ships are embedded at impossible angles within thick blue ice walls, as if the ocean itself flash-froze mid-collapse. The ground is a chaotic mix of cracked ice sheets, frozen ropes, broken hull fragments, and deep narrow crevasses emitting cold vapor. Snow blows violently through the canyon in sharp horizontal gusts, reducing visibility and constantly interacting with the lens. Ice surfaces are semi-transparent, revealing trapped air bubbles, dark silhouettes, and faint movement deep below.
> Action: Her hand slams down onto the ice — it fractures unnaturally, not from impact but from resonance — she pulls upward and a dense, translucent mass of vibrating crystal forms around her forearms [VFX: glass-like structures rapidly growing, refracting light, emitting low-frequency distortion ripples in the air]. The ground responds — something is moving beneath the ice.
> Enemies emerge — tall, emaciated humanoid forms made of layered frost and shattered ice plates, their bodies semi-transparent with dark hollow cores, moving in sharp, unnatural jerks like broken stop-motion. She engages instantly — first strike, she grabs one mid-lunge and compresses it, its body collapsing inward into a dense shard cluster before exploding outward in razor fragments. Second attack — she punches the ground, sending a directional shockwave through the ice, causing spikes to erupt upward beneath multiple enemies, impaling and freezing them mid-motion.
> The entire canyon suddenly shifts — a colossal serpentine glacier leviathan bursts through the surface, its body composed of layered ice slabs and frozen debris, with a massive hollow skull-like head and a deep glowing core buried within its throat. It lunges — she dodges violently, slipping across ice, nearly losing balance (camera over-rotates, harsh correction). She slams both hands into the surface — crystal structures spread rapidly, forming jagged paths — she sprints along them, gaining height toward the creature.
> It roars, releasing a freezing shockwave — visible distortion freezing moisture mid-air. She leaps directly toward its head, grabs onto its surface, fingers embedding into ice, climbs rapidly as the creature thrashes, reaches the exposed throat core — RAMPS TO SLOW MOTION as she pulls both hands back, crystal structures intensifying, then drives them forward into the core — the entire body begins to fracture from within, cracks spreading in glowing lines — SNAPS BACK — catastrophic rupture, the leviathan collapses into a cascading avalanche of ice and ship debris. She is thrown upward by the force — camera violently shakes — both hands visible, still covered in cracking crystal energy — looking down as the entire frozen graveyard collapses and shifts beneath her.
> SFX: howling wind, ice creak stress, deep glacier cracking, low frequency hum, crystal growth resonance, sharp ice fracture snaps, enemy twitch crack sounds, shard explosion, ice spike eruption, rapid crawling skitter, deep sub-surface rumble, massive breach explosion, leviathan roar (low, hollow, pressure-heavy), freezing shockwave boom, sliding metal hull collapse, slow-motion ice stress groan, core fracture resonance, avalanche roar, debris cascade, heavy impact wind rush
> Total: 15s / 1 shot / 16:9

### FORMAT 3 — POVs
> Page note: "POV is all about locking the perspective and never breaking it... tell Seedance what the camera is NOT doing."
> Pro tip (verbatim): "Be explicit about what the camera is NOT doing. 'No cuts, no zoom, natural head movement' — that instruction alone is what keeps the perspective locked. Without it Seedance will default to cutting between angles and the whole illusion breaks."

**Prompt 5 — POV Gladiator** · 1 image ref (Soul Cinema start frame) · `15s / 1 shot / 16:9` · [LIBRARY; in video, method described only]
> One continuous shot, POV gladiator perspective in the Colosseum arena, no cuts, no zoom, natural head movement, a furious enemy warrior sprints straight toward the camera through thick dust and sunlight, heavy footsteps shaking the ground, as he reaches close the POV character reacts instantly — grabs him mid-charge and slams him violently onto the sand, powerful impact, dust explosion, no pause, immediate chaos erupts all around, multiple gladiators fighting simultaneously, intense close combat everywhere, swords clashing, shields smashing, bodies colliding, archers releasing arrows overhead, a chariot bursts through the scene, fighters falling and getting back up, constant aggressive motion, POV character fights barehanded with raw force — blocking strikes, grabbing opponents, throwing them aside, fast reactions, heavy hits, kinetic movement, camera shaking from impacts, breath sounds, dust in the air, dramatic sunlight beams cutting through shadows, epic scale, high intensity battlefield, cinematic, photorealistic, ultra detailed, motion blur on hits
> Total: 15s / 1 shot / 16:9

- **Spoken method for the gladiator [t=06:57]:** "I described the scene and asked it to give me what the camera physically feels like at each beat." (Per-beat camera-feel prompting; start frame came from Soul Cinema.)

**Prompt 6 — POV Horses (medieval knight)** · 1 image ref · no `Total:` line (intentionally minimal) · [LIBRARY + ON-SCREEN, both agree]
> A single-frame POV video of a medieval knight riding a horse with a sledgehammer in his hands, riding and fighting epically, smashing his opponents with a sledgehammer while riding a horse, to make it look realistic with blood.

- Host: "I kept this prompt intentionally short, single frame POV, and it worked fantastic." Share page note: "Sometimes the shortest prompts hit hardest."
- **SAFETY FLAG:** "to make it look realistic with blood" violates our pipeline's "NO blood" footer rule. Strip before any client repost.

### FORMAT 4 — FIGHTS
> Page note: "Fight scenes need three things: a clear location, a clear power mismatch, and a defined escalation arc. The best fight prompts describe the exact choreography beat by beat — Seedance executes what you write."

**Prompt 7 — Fight Train** · 2 image refs (the two fighters) · `15s / 1 shot / 16:9` + body footer `NO MUSIC / NO SFX` · [LIBRARY + ON-SCREEN, both agree; header "Single continuous shot 15s:"]
> Single continuous shot 15s: The camera begins below the train roof level — an extreme low angle looking up from beneath the rushing steel edge, the grey sky above and the train's metal roof surface filling the upper frame, power line cables visible on both sides, electric sparks already arcing between the cables and the roof surface in irregular white-blue bursts. The FPV arm accelerates upward and crests the rooftop edge just as both female samurai asian girls warriors sprint into frame from opposite ends of the carriage roof — dark armor catching the electric flash light, katanas already drawn and trailing behind them — the camera dropping to roof level and sweeping immediately into a full 360-degree orbit around both fighters as they clash center-roof, blades ringing against each other, feet sliding on the curved metal surface, the passing landscape blurring at speed on both sides and the electric sparks erupting in curtains around them with each power cable they pass beneath.
> The orbit completes and the camera settles tight behind the first warrior as she draws back her katana in a full overhead swing — the motion ramping into deep slow motion, every detail suspended: the blade arc, the electric spark frozen mid-burst beside her shoulder, the second warrior already reading the strike and arching her entire body backward in a deep spine bend, the katana blade sweeping through the space where her face was a fraction of a second before, the flat of the blade passing directly in front of her eyes at centimeter distance — and a single small lock of dark hair catching the blade edge and separating, the severed strand drifting upward in the slow motion wind.
> The motion snaps back to full speed as the second warrior completes her dodge and drives her elbow into the first warrior's chest simultaneously, the two fighters exchanging rapid blade-locked strikes across the carriage roof as the electric sparks shower around them. The camera pulls back to a wide rooftop angle as both warriors simultaneously lock arms, pivot, and drive each other outward over the edge — both bodies leaving the roof in the same moment, tumbling sideways off the carriage and falling through open air toward the river running parallel to the track below, the camera descending with them in a controlled drop, both fighters still gripping their katanas with arms extended toward each other during the two-second fall. Both bodies hit the river surface simultaneously in twin white explosions, and the camera plunges beneath the surface with them — the world going deep blue-green, sunlight filtering down in shafts from above, both warriors already moving through the underwater space toward each other, dark armor trailing bubbles, katanas extended, the fight continuing in the silent slow drift of the river current.
> NO MUSIC / NO SFX
> Total: 15s / 1 shot / 16:9

**Prompt 8 — Fight Lollipop** · 2 image refs · `15s / 1 shot / 16:9` · [LIBRARY; in video, spoken minimal version "no location, just actors. I want her to kick his ass."]
> Medium wide shot in a dark industrial warehouse, muscular bald man with black tribal face paint and open camouflage tactical vest over bare chest, leather arm bracers, cargo pants with belt buckle — squares off against a petite young woman half his size with messy dark hair and bangs, oversized gray sweatshirt slipping off one shoulder revealing a white strap, dark pleated mini skirt, knee-high black socks, lollipop stick hanging from her lips, the big man swings a massive haymaker — she ducks under it effortlessly and delivers a rapid three-punch combo to the big man's gut, the painted fighter doubles over in shock, she springboards off a metal crate and leaps onto his back wrapping both arms around his neck in a chokehold, the big man spins wildly trying to shake her off, crashing into steel shelving units that collapse in a domino chain, she rides him like a rodeo bull, the big man finally grabs her by the back of her sweatshirt and hurls her across the room — she flips mid-air and lands on her feet sliding backward on the concrete floor, pulls the lollipop from her mouth, grins, charges back in low to the ground weaving between the big man's legs and delivers a devastating uppercut to the groin, the painted fighter's eyes go wide, mouth frozen open, slow-motion knees buckling, she winds up a running punch and leaps into a flying right hook that connects with the jaw sending the big man toppling backward like a felled tree crashing through a stack of wooden pallets, dust cloud erupting on impact, harsh single-source overhead industrial light casting deep dramatic shadows, warm amber tone on skin with cool steel-blue environment, anamorphic 35mm, shallow depth of field, Guy Ritchie speed-ramping with Snyder impact slow-motion
> Total: 15s / 1 shot / 16:9

### FORMAT 5 — ANIMATION
> Page note: "Animation prompts work best when you break the 15 seconds into timed segments and describe each one explicitly. Use a keyframe image as the style reference, specify the animation aesthetic in the opening line, and describe the physics — particle simulation, dust, energy VFX — as precisely as you describe the character actions."

**Prompt 9 — Animation 1: Desert Hero** · 1 image ref (`@image` keyframe + style) · `15s / 1 shot / 16:9` (body cue `2.35:1, 24fps`) · [LIBRARY; in video, spoken setup only]
> @image is the first keyframe and style reference. Cinematic stylized 3D animation — photorealistic desert environment, stylized characters. Hero: young woman, white braided hair, blue sleeves and leggings, brown leather vest and belt pouch, light build — uses speed and agility. Monster: colossal cosmic entity — massive glowing spherical body radiating neon rainbow energy (green, pink, red, blue, orange), multiple long dark blue tentacles, small vicious face with green glowing eyes and wide mouth, surrounded by swirling dust storm. Setting: vast arid desert — red-brown rocky terrain, massive dust storm wall, dramatic split sky blue and storm grey. High FPS, realistic particle physics.
> 0–3s: WIDE SHOT from @image. Hero sprints directly at the monster — tiny against its colossal scale. Monster fires a tentacle down like a whip — hero slides under it, the impact craters the desert floor, shockwave of dust and debris. She bounces up, runs along the tentacle as it retracts, reaches the main body. Drives her fist into the glowing surface — rainbow energy repels her, blasts her backward 10 meters skidding across desert sand. She lands, digs in. Looks at her hand — it's glowing faintly. Realizes something.
> 3–6s: Hero charges again — this time ABSORBING the energy on contact instead of fighting it. Her blue sleeves begin pulsing with absorbed rainbow light. Monster fires two tentacles simultaneously — she grabs one with both hands, swings on it, uses momentum to launch herself at the second, grabs it mid-air. Now holding two tentacles — she pulls them together, ties them in a knot using her whole body as leverage. Monster confused — tentacles tangled. She runs up the knotted tentacles toward the face. Half-second slo-mo — her mid-air between tentacles, rainbow light streaming off her arms, the monster's glowing face filling the sky behind her — SMASH full speed.
> 6–9s: She reaches the monster's face — drives both glowing hands directly into its eyes. Massive rainbow energy discharge explodes outward — the monster screams, the sound sending visible ripples through the dust storm. It convulses — tentacles flailing wildly, smashing into the desert floor creating craters. She holds on as the face bucks and writhes. The absorbed energy in her arms surges — she releases it all at once directly into the monster's core. Explosion of pure white light from the impact point, rainbow colors fragmenting outward like shattered glass.
> 9–12s: The monster's rainbow energy begins flickering — unstable. It rears back, swelling larger — about to explode or unleash everything. Hero drops to desert floor, sprints away full speed. The monster's energy builds — visible pressure distorting the air around it, colors strobing. It RELEASES — massive omnidirectional energy shockwave tears across the desert, flattening everything, the dust storm wall blasting apart. Hero dives behind a rocky outcropping — the shockwave passes over, sand and light washing across the entire landscape. Silence.
> 12–15s: Hero emerges from behind the rock. The monster still floats — but smaller, dimmer, energy depleted. Its tentacles hang limp. It looks at her — green eyes flickering. She walks toward it slowly. Raises one glowing hand — still holding its energy. Holds it out toward the monster. The energy flows back — she returns it. The monster's colors restore softly, gently. It slowly descends toward the desert floor, tentacles settling. They face each other. A moment. Monster turns, drifts away across the desert into the remaining dust. She watches it go. Wind catches her white braid.
> Cinematic stylized 3D animation matching @image, photorealistic desert particle simulation, volumetric dust storm, rainbow neon energy VFX, absorbed energy glow on character, realistic sand physics, fast dynamic cuts. 2.35:1, 24fps.
> Total: 15s / 1 shot / 16:9

**Prompt 10 — Animation 2: 3D vs 2D** · no image input · no `Total:` line · [LIBRARY + ON-SCREEN reveal "FIGHT OF 3D PERSON WITH 2D"]
> Fight of a 3D person with 2D

- Share page: "Sometimes the shortest prompt is the best experiment. No image input, no setup — just a concept. This one is worth trying exactly as written."

### 4.B — The promoted generator: `seedance-director` Claude skill (output schema)
The video's "free Claude skill that turns plain English into cinematic prompts" is `seedance-director`. It outputs a **JSON array of exactly two objects** (`{"lang":"en",...}` then `{"lang":"zh",...}`), no markdown/explanation. Internal pipeline: INPUT parse → INVENTORY EXTRACTION → SCENE ARCHETYPE ROUTER (Action: Pursuit/Duel/Impact; General: Journey/Atmosphere/Reveal; Dialogue: Confrontation/Interrogation/Negotiation) → ENGINE RULES → CUT RULES → JSON OUTPUT. Prompt sections (inline labels in a continuous string): **Style & Mood · Narrative Summary · Dynamic Description (shot-by-shot, present tense) · Static Description · Audio (dialogue only)**. NOTE: this is a *different schema* from library (A) — the library is hand-authored `Shot N:` / timed-segment prose; the skill produces bilingual Style/Dynamic/Static JSON. Full anatomy in Section 5.4.

---

## 5. Pro tips, tricks, consistency techniques

**5.1 Structural levers (apply to every format)**
1. **State shot count + duration + aspect ratio at the top.** The single global rule. Everything else follows.
2. **Three-act rewatch arc for Transformations:** Normal → Chaos → Back to normal (the "unbothered" payoff: keeps eating the burger / puts headphones back on). Short + funny + weird = rewatches = algorithm lift.
3. **Number your shots and dictate camera motion per shot** (`Shot 1: Medium shot... camera sways gently`). This is what reads as edited cinema, not a moving portrait. The header line "don't use one camera angle or single cut" enforces it.
4. **Single-continuous-shot framing for Orbs/POVs/Fights:** open with `Single continuous shot Ns:` and describe one unbroken camera move that *contains* multiple beats (crest → 360 orbit → tight slow-mo → wide pull-back → fall → underwater) — the model returns internal "cuts" inside one generation.
5. **Lead with a non-face / environment beat** (cables, sparks, sky before the fighters enter). Matches our "cool non-face intro" rule; reads as cinema.
6. **Bake in one slow-mo hero beat.** `RAMPS TO SLOW MOTION ... SNAPS BACK` capitalized cues. The suspended-time beat (frozen spark, severed hair strand) is the rewatchable money shot.

**5.2 Realism / anti-CGI levers**
7. **`no 3D, no cartoon, no VFX`** — append for any creature/monster when skin looks too smooth/plasticky. Forces ultra-realism.
8. **The photoreal grounding footer** (the Orb technical block): `35mm film look, heavy film grain, ARRI ALEXA aesthetic, practical VFX feel, minimal CGI look, natural imperfections, halation on highlights, focus breathing, chromatic aberration, slightly desaturated tones`. This is what keeps superpowers from reading as cartoon CGI.
9. **Inline `[VFX: ...]` brackets** inside the action line — precise effect cues without breaking narrative flow.

**5.3 Format-specific consistency**
10. **POV negative-camera lock (highest-value POV tip):** explicitly state what the camera is NOT doing — `no cuts, no zoom, natural head movement`. Without it Seedance auto-cuts and the illusion breaks.
11. **Engineer deliberate handheld instability** for first-person: `hyper-chaotic, completely unstabilized, micro-jitters, aggressive head swings, over-rotation, no stabilization, hands always visible in frame`.
12. **Per-beat camera-feel prompting** (gladiator): treat the camera as a body that experiences each impact ("what the camera physically feels like at each beat").
13. **Location-only reference for Orbs:** feed ONE environment image, let the prompt invent powers/enemies/choreography. Grounds the world without over-constraining action.
14. **Recurring-character consistency:** generate the character in Soul Cinema as a turnaround sheet (front/profile/back/3-4) and feed as labeled refs. I2V holds identity across the multi-shot sequence; T2V will not.
15. **Fights need three things:** clear location, clear power mismatch, defined escalation arc. Comedy = size mismatch ("lollipop girl" vs giant — that's the whole joke).
16. **Let Seedance self-direct genre details:** for comedy, write "add a visual gag in the background" and it invents one. Background passenger reactions made the bus hero look "nonchalant and badass" without being prompted.
17. **Two opposite strategies both work:** maximalist (dense beat-by-beat paragraph, hard control) vs minimalist (~6 words, harvest the model's own direction). Choose by whether you have a specific shot in mind.

**5.4 The `seedance-director` skill's encoded craft (steal these rules)**
18. **Age-blind labeling (CRITICAL safety + policy):** never use age markers (boy/girl/child/young/teen + ZH equivalents). Label by role/clothing/action. Reduces policy-block risk.
19. **Action beats = intent + named technique, not biomechanics**; describe force and direction, not the destruction sequence.
20. **Spatial continuity: re-anchor positions/facing after any cut; track ≤ 3 characters; exit-frame = implicit cut (never choreograph exit + re-entry in one continuous shot); off-screen = nonexistent (show state changes on camera first).**
21. **Avoid reflection shots** (blades, puddles, mirrors) — Seedance breaks geography on reflections.
22. **Micro-expressions as physics** ("jaw clenches, nostrils flare," not "looks angry").
23. **Double-contrast cut rule:** every cut changes BOTH shot size AND camera mode (Handheld | Static | Stabilized tracking | Crane | Aerial — never repeat across a cut).
24. **No per-shot timing in the skill's output** (rhythm implied by description density) — note this *contradicts* the published library, which DOES use `Shot N:` / `0–3s`. Both ship; pick per use.
25. **Antislop banned-word list** baked into the skill (breathtaking, stunning, mesmerizing, seamlessly, cutting-edge, elevate, unleash, harness, a testament to...). Mirrors Christian's no-AI-slop rule.

**5.5 Sound**
26. **Dedicated SFX block, no music:** `no music only raw SFX` + a comma list of every diegetic sound, OR `NO MUSIC / NO SFX` footer (Fight Train). Matches our house rule: suppress the model's auto-score so one music bed is laid in post.

---

## 6. Pitfalls / failure modes / credit-burn traps

1. **POV drift = the #1 failure.** Most models break perspective under chaos; Seedance is pitched as the exception, but ONLY if you add the negative-camera lock. Omit `no cuts, no zoom` and Seedance auto-cuts between angles → illusion breaks → wasted generation.
2. **Plasticky / too-smooth creature skin.** Fix with `no 3D, no cartoon, no VFX`. Without it, monsters read as cheap CGI.
3. **Static "moving portrait" look.** Caused by single-angle prompts. Fix: "don't use one camera angle or single cut" + numbered shots.
4. **Skipping references when you need a recurring character.** Pure T2V will NOT hold the same character across videos — you must use Soul Cinema refs (I2V). A still can succeed while its identity won't carry.
5. **Minimalist prompts trade control for surprise.** "Fight of a 3D person with 2D" worked, but you're handing direction to the model — it may invent a setting you didn't want. Use long prompts when the look is non-negotiable.
6. **Blood / IP content-policy risk.** The knight prompt's "realistic with blood" and the Fight Train's "samurai asian girls" archetype language are the boundary. Our pipeline rule: Seedance aggressively blocks franchise/celebrity pattern-matches and our footer bans blood. **Strip blood clauses and franchise terms before reproduction.** (Stills via Soul-2 are more permissive than I2V — a still can pass and its I2V fail.)
7. **Auto-captions are unreliable for prompts.** "Seedance" → "Cidence", "Higgsfield" → "Kickfield", "fight of 3D person with 2D" → "fight over 3D person with a TV person". Never trust YouTube captions for verbatim prompts — read on-screen text / use the share page.
8. **Aspect/duration default mismatch (credit + rework trap).** The whole library is **16:9 / 15s single-shot**, but our pipeline defaults to **9:16 / 10s**. Decide platform FIRST, set `--aspect_ratio` and `--duration` explicitly, or you generate the wrong format and re-spend.
9. **Fisheye/wide-angle distortion is a "close call."** Can sell the POV but can also distort badly — vet per clip, don't default to it.
10. **Credit-burn discipline (from our workspace, not shown on screen):** a 10s Seedance clip ≈ 150 credits; a 15s multi-shot is more. Stills ≈ 15 credits. NEVER fire a clip render on an unapproved still. Always `generate list` before re-firing a "failed" job — flaky "Cannot reach" errors often mean it DID submit (double-spend trap).

---

## 7. All numbers

| Metric | Value | Source |
|---|---|---|
| Viral formats covered | 5 (Transformations, Orbs, POVs, Fights, Animation) | full video |
| Clip duration (every published prompt) | **15 seconds** | every `Total:` line + "all of that happened in 15 seconds" |
| Shots — Transformations (Burger, Bus) | **6 shots** each | `Total: 15s / 6 shots / 16:9` |
| Shots — Orbs, POVs, Fights, Animation | **1 shot** (single continuous) | `Total: 15s / 1 shot / 16:9` |
| Aspect ratio (entire library + all demos) | **16:9** (NOT 9:16) | every `Total:` line; Desert Hero body also `2.35:1, 24fps` |
| Reference images — Burger | 4 | share page |
| Reference images — Bus | 3 | share page |
| Reference images — Orb Electro / Orb Ice / Gladiator / Horses / Desert Hero | 1 each | share page |
| Reference images — Fight Train / Fight Lollipop | 2 each | share page |
| Reference images — Animation 2 | 0 (text only) | share page |
| Animation 2 prompt length | ~6 words | "Fight of a 3D person with 2D" |
| Total prompts in library | 10 | share page |
| Total input reference images on CDN | 16 | harvest §4 |
| Generations per clip | 1 (single generation) | stated twice (08:43, 11:06) |
| Animation #1 generation time | ~5 minutes (implied) | 10:09 |
| Claude skill duration default / hard cap | 10s default / 15s cap | `seedance-director` skill |
| Skill ZH char cap | ≤ 1,800 chars | skill hard constraints |
| Offer | **Up to 70% OFF + 7 days UNLIMITED** (new users) | description / offer share link |
| On-screen credit cost / balance | **None shown** | — |

---

## 8. HOW WE REPLICATE AT EQUAL OR HIGHER LEVEL (mapped to our MCP / CLI / skills)

For each technique, the concrete action in our stack. Our workspace already has `seedance-cinematic`, `seedance-fight-scenes`, `seedance-social-hook`, etc. skills, a 7-part still framework, and the Higgsfield MCP/CLI. The gaps below are what to ADD.

**A. Stand up the five formats as first-class skill templates.**
- We have `seedance-cinematic` and `seedance-fight-scenes`. **ADD prompt-skeleton skills/templates for the missing three: Transformations (3-act + numbered shots), Orbs (first-person power), POVs (negative-camera lock).** Each ships the exact captured header block + footer as a reusable scaffold in `examples/prompts/`.
- Save all 10 verbatim prompts to `examples/prompts/seedance-2.0-library/` as named `.txt` files (burger, bus, orb_electro, orb_ice, pov_gladiator, pov_horses, fight_train, fight_lollipop, anim_desert_hero, anim_3d_vs_2d) so the executor clones-and-adapts.

**B. Wire IDEA → CLAUDE → HIGGSFIELD as an auto-chain (our edge over the video).**
- The video makes the human paste into Claude then into Higgsfield. **We run Claude (Opus) ourselves**: plain-English intent → structured prompt (our own enhanced version of `seedance-director`) → directly call `mcp__claude_ai_Higgsfield__generate_video`. No human middleware. This is the auto-chain rule from our global CLAUDE.md applied to content.
- Pull the `seedance-director` rules (age-blind, double-contrast cut rule, re-anchor-after-cut, ≤3 characters, exit-frame=cut, off-screen=nonexistent, no-reflections, micro-expression-as-physics, antislop list) **into our `playbook/PROMPTING-PLAYBOOK.md`** as Seedance engine constraints. These are higher-fidelity than what we currently encode.

**C. Render with exact captured settings.**
- I2V multi-asset (recurring character): generate each still via `mcp__claude_ai_Higgsfield__generate_image` (Nano Banana / Soul Cinema for character + reference work) or CLI `text2image_soul_v2 --soul-id <UUID>` for a trained face → save `media_id`s → `generate_video` (model `seedance_2_0`) passing the refs as `medias[]`. CLI: `higgsfield generate create seedance_2_0 --prompt "$(cat fight.txt)" --start-image fighter.png --duration 15 --aspect_ratio 16:9 --wait`.
- Orbs (location-only ref): pass ONE location image as the reference, let the prompt drive everything. Use `--image` reference mode, not `--start-image`.
- **Set duration/aspect EXPLICITLY every time.** The library is 15s/16:9; our default loop is 10s/9:16. Add a hard pre-render checklist gate: "platform decided? aspect + duration set?" Generate a 9:16 variant for Reels/TikTok and a 16:9 for YouTube from the same skeleton (swap aspect, keep prompt).

**D. Encode the craft levers as prompt-builder defaults.**
- Realism: auto-append `no 3D, no cartoon, no VFX` for any creature/monster shot, and ship the photoreal grounding footer (`35mm, heavy film grain, ARRI ALEXA, practical VFX feel, minimal CGI look, natural imperfections, halation, focus breathing, chromatic aberration`) as a reusable snippet.
- POV: ALWAYS append the negative-camera lock snippet `No cuts. No zoom. Natural head movement only. Single continuous first-person perspective. Hands always visible in frame.`
- Inline `[VFX: ...]` brackets for powers; capitalized `RAMPS TO SLOW MOTION ... SNAPS BACK` for the hero beat; dedicated `SFX:` block; end every prompt with our existing `NO MUSIC. NO BACKGROUND SCORE. Native diegetic sound only.` footer (the library's `no music only raw SFX` / `NO MUSIC / NO SFX`).

**E. Quality gate beyond the video (our higher-level edge).**
- Run `mcp__claude_ai_Higgsfield__virality_predictor` (brain_activity) on every generated clip BEFORE publishing — score hook strength / retention / distraction; iterate the slow-mo hero beat until it peaks. The video never validates virality; we do.
- Use `mcp__claude_ai_Higgsfield__upscale_video` to 2K/4K for the hero clip, and `reframe` to produce the 9:16 vertical from a 16:9 master without re-generating.
- Concat 2–3 formats into one rewatchable montage with a single post music bed (ffmpeg, re-encode at cut points per our known-issues fix).

**F. Safety / policy hardening (mandatory before any client repost).**
- Strip blood clauses (knight prompt) and franchise/celebrity terms; apply the skill's age-blind rule globally (label by role/clothing/action). Keep our IP-filter: archetype descriptors, `--image` reference mode if a still fingerprints, never feed real footage as `--video`.

**G. Credit discipline.**
- `higgsfield account status` before any batch; warn if planned 15s renders (>150 credits each) exceed balance. Approve stills (~15cr) before clips (~150cr+). Always `generate list` before re-firing a flaky job (double-spend guard).
