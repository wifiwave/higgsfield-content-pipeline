# PsQovs2FwqQ__w03 - Fights + Animation + Recap (07:54-11:34)

> Window covers the last two of the video's "five formats going viral": **Format 4 = Fights** and **Format 5 = Animations**, then the closing workflow recap. Both formats are pure text-to-video (or start-frame-to-video) demos of Seedance 2.0's prompt-following and self-direction. Captions auto-transcribe "Seedance" as "Cidence/Cidentist" and "Higgsfield" as "Kickfield"; normalized below.

## What happens (chronological, timestamped)

- **[07:54-07:57]** Title card: large neon-yellow text **"FIGHTS"** with **"FORMAT 4"** subtitle; the gap between "FIG" and "HTS" frames a tiny inline video thumbnail (the format's signature transition device). [ON-SCREEN]
- **[07:57-08:09]** Narrator introduces Format 4. Pitch: Seedance doesn't "just generate the hits, it generates the style, the tension, the choreography. The camera work reads like someone actually shot this." [SPOKEN]
- **[08:09-08:16]** First fight setup. Two characters were generated in **Soul Cinema** (character turnaround sheets float on the right wall: top = pink-haired warrior in black armor, bottom = dark-haired warrior in white armor; both shown FRONT / PROFILE-L / BACK / PROFILE-R / 3/4 reference poses). Goal stated: "a very intense six-shot action sequence" on a train. [SPOKEN + ON-SCREEN character sheets ~08:13-08:16]
- **[08:16-08:22]** The full fight prompt is projected on the wall as a long paragraph. Narrator: "The prompt for this one is ridiculously long so that you can see the level of prompt following that Seedance has." [ON-SCREEN prompt panel, fully legible at high-res, transcribed below]
- **[08:22-08:39]** (Clip plays - rooftop-of-moving-train katana duel between the two female warriors, FPV-style camera, sparks, slow-mo blade clash.)
- **[08:39-08:46]** Reaction: "Oh yeah. All of that happened in 15 seconds in a single generation. This is absolutely next level." [SPOKEN] - confirms duration = 15s, one generation.
- **[08:46-08:52]** Praise for "the choreography, the camera work, the physics... nothing broke." [SPOKEN]
- **[08:52-08:56]** Second fight setup: "no location, just actors. I want her to kick his ass." Minimal prompt approach (contrast to the long one). [SPOKEN]
- **[08:56-09:14]** (Clip plays - "lollipop girl" in schoolgirl outfit + thigh-highs vs. an enormous masked male fighter in a dark warehouse.)
- **[09:14-09:32]** Reaction: the comedic size contrast ("lollipop girl versus this enormous fighter, that's the whole joke"), and "Seedance committed to it completely. The camera treats her as the dominant force from the very first frame." Frame mid-clip shows her mid-air kick driving him into shelving. [SPOKEN]
- **[09:32-09:41]** Transition to last format; teases "the input on the last one is going to absolutely blow your mind." [SPOKEN]
- **[09:41-09:44]** Title card: **"ANIMATION"** / **"FORMAT 5"** (same inline-thumbnail-in-the-gap device). [ON-SCREEN]
- **[09:41-09:47]** First animation setup: "I have a start frame I generated with **Soul Cinema**, and I'm looking for a dynamic action sequence." Start-frame-to-video workflow. The floating panel shows a stylized desert creature/monster scene. [SPOKEN + ON-SCREEN]
- **[09:47-10:10]** (Clip plays - production-grade animated action.) Reaction: "That's production-level animation. And like, what, 5 minutes?" - implies ~5 min generation/turnaround. Asks animators in comments how long this would take by hand. [SPOKEN]
- **[10:10-10:19]** Sets up the "guess the input" reveal for the second animation. Big on-screen text **"WHAT'S THE INPUT?"** [ON-SCREEN ~10:14]
- **[10:19-10:40]** (Clip plays - a sleek blue cyber-mech/armored figure running through a glowing neon-blue tunnel/arena, then a stylized comic-burst impact in pink/yellow/blue.)
- **[10:40-10:47]** THE REVEAL. On-screen text **"FIGHT OF 3D PERSON WITH 2D"** (auto-caption misheard this as "fight over 3D person with a TV person" - the actual on-screen prompt clearly reads **2D**, not "TV"). Narrator: "Nope. Brace yourself. The prompt was [fight of 3D person with 2D]. That's it." [ON-SCREEN + SPOKEN]
- **[10:47-10:58]** Emphasis: "The fight choreography, the style, the characters, the location, even the slow-mo impact. Seedance came up with all of it on its own. Isn't that insane?" - the entire scene self-directed from a ~6-word prompt. [SPOKEN]
- **[10:58-11:08]** RECAP of all five formats: "five formats, all going viral right now for the same reason. They're short, rewatchable, and Seedance took my [vocal] and executed them in a single generation." [SPOKEN]
- **[11:08-11:14]** WORKFLOW recap, on-screen as a vertical flow diagram **"IDEA -> CLAUDE -> HIGGSFIELD"**: "Drop the idea into Claude, refine if necessary, and generate on Higgsfield." [ON-SCREEN ~11:09-11:13 + SPOKEN]
- **[11:14-11:24]** CTA: "the easiest way to go viral right now. The prompts are in the description. Make sure to go test them out yourself." Like/subscribe outro. [SPOKEN]
- **[11:26-11:31]** End card: Higgsfield snake logo on neon-yellow background, **"HIGGSFIELD.AI"** wordmark. [ON-SCREEN]

## Tools / models / features used (exact names)

- **Seedance 2.0** - the video model doing every generation in this window (text-to-video and start-frame-to-video). Single-generation, multi-shot output.
- **Soul Cinema** (Higgsfield) - used to generate the source characters/start-frames. Two uses shown:
  1. The two female fighters for fight #1 (character turnaround sheets visible at 08:13).
  2. The start frame for animation #1 ("I have a start frame I generated with Soul Cinema").
- **Claude** - the prompt-writing/refinement step in the stated workflow (IDEA -> CLAUDE -> HIGGSFIELD).
- **Higgsfield** (platform / "Higgsfield.ai") - the generation surface; CLI/MCP equivalent in our stack.

## Exact settings & parameters

- **Duration: 15 seconds** for fight #1, explicitly stated ("All of that happened in 15 seconds in a single generation," 08:41-08:43). Note: this is LONGER than the 10s clips our CLAUDE.md production loop defaults to - Seedance 2.0 supports a 15s single-shot multi-cut sequence here.
- **Aspect ratio:** all demo clips and floating panels are **landscape / widescreen (~16:9 or wider)**, not 9:16 vertical. (Fight and animation panels render as wide cinema bars on the wall.)
- **Shot count target:** "a very intense **six-shot** action sequence" (08:15) - prompt-level instruction, not a UI toggle.
- **Animation #1 turnaround:** "~5 minutes" generation time implied (10:09).
- No resolution/quality (2k/4k)/seed/reference-count UI was shown on screen in this window - generations are presented as finished clips on a virtual wall, not inside the Higgsfield generation panel. (Re-grabbed at 1024px to confirm: no settings panel appears; do not invent values.)
- Fight #2 input: **"no location, just actors"** + a one-line directive ("I want her to kick his ass") - i.e., a near-empty prompt relying on the model to invent setting and choreography.
- Animation #2 input: a **~6-word text prompt only**, no references, no start frame.

## Verbatim prompts / on-screen text

### Fight #1 - the long prompt [ON-SCREEN, 08:16-08:35; transcribed from 1024px focus pass]
Header reads **"Single continuous shot 15s:"** and the body (best legible reading; a few mid-paragraph words are small but the substance is clear):

> Single continuous shot 15s: The camera begins below the train roof level - an extreme low angle looking up from beneath the rushing steel edge, the grey sky above and the train's metal roof surface filling the upper frame, power line cables visible on both sides, electric sparks already arcing between the cables and the roof surface in irregular white-blue bursts. The FPV arm accelerates upward and crests the rooftop edge just as both female samurai asian girls warriors sprint into frame from opposite ends of the carriage roof - dark armor catching the electric flash light, katanas already drawn and trailing behind them - the camera dropping to roof level and sweeping immediately into a full 360-degree orbit around both fighters as they clash center-roof, blades ringing against each other, feet sliding on the curved metal surface, the passing landscape blurring at speed on both sides and the electric sparks erupting in curtains around them with each power cable they pass beneath. The orbit completes and the camera settles tight behind the first warrior as she draws back her katana in a full overhead swing - the motion ramping into deep slow motion, every detail suspended: the blade arc, the electric spark frozen mid-burst beside her shoulder, the second warrior already reading the strike and arching her entire body backward in a deep spine bend, the katana blade sweeping through the space where her face was a fraction of a second before, the flat of the blade passing directly in front of her eyes at centimeter distance - and a single small lock of dark hair catching the blade edge and separating, the severed strand drifting upward in the slow motion wind. The motion snaps back to full speed as the second warrior completes her dodge and drives her elbow into the first warrior's chest simultaneously, the two fighters exchanging rapid blade-locked strikes across the carriage roof as the electric sparks shower around them with each pass under a cable junction. The camera pulls back to a wide rooftop angle as both warriors lock arms, pivot, and drive each other outward over the edge - both bodies leaving the roof in the same moment, tumbling sideways off the carriage and falling through open air toward the river running parallel to the track below, the camera descending with them in a controlled drop, both fighters still gripping their katanas as they fall, the world going deep blue-green as they plunge beneath the surface with them - the world going deep blue-green, sunlight filtering down in shafts from above, both warriors already moving through the underwater space toward each other, dark armor trailing bubbles, katanas extended, the fight continuing in the silent slow drift of the river current.
>
> **NO MUSIC / NO SFX** [footer, bottom-left of panel]

(Note: the panel text is long and slightly soft in the lower-middle; the bracketed flow above is my faithful best reading. The header "Single continuous shot 15s:" and footer "NO MUSIC / NO SFX" are unambiguous. The overall structure - beat-by-beat camera + slow-mo + environment + underwater finish - is clearly present.)

### Fight #2 - the spoken prompt [SPOKEN, 08:52-08:56]
> "no location, just actors. I want her to kick his ass."

### Animation #1 - the spoken prompt [SPOKEN, 09:44-09:47]
> "I have a start frame I generated with Soul Cinema, and I'm looking for a dynamic action sequence."

### Animation #2 - the reveal prompt [ON-SCREEN, 10:40-10:47]
On-screen neon text (verbatim): **"FIGHT OF 3D PERSON WITH 2D"**
Spoken version of the same: "The prompt was fight of 3D person with 2D. That's it."
(Auto-caption mishear to disregard: "fight over 3D person with a TV person.")

### On-screen title / label cards
- **"FIGHTS" / "FORMAT 4"** [07:54]
- **"ANIMATION" / "FORMAT 5"** [09:41]
- **"WHAT'S THE INPUT?"** [10:14]
- **"FIGHT OF 3D PERSON WITH 2D"** [10:40]
- Workflow diagram: **"IDEA"** -> **"CLAUDE"** -> **"HIGGSFIELD"** (vertical arrows) [11:09]
- **"HIGGSFIELD.AI"** end-card wordmark [11:31]

## Techniques & pro tips (the replicable craft - how AND why)

1. **Two opposite prompting strategies, both shown working:**
   - **Maximalist** (fight #1): a single dense paragraph that hard-directs every beat - camera position, the 360 orbit, the slow-mo freeze, the severed hair strand, the over-the-edge fall, and the underwater finish - to demonstrate Seedance 2.0's high prompt adherence. Use this when you have a specific shot list in your head.
   - **Minimalist** (fight #2 "I want her to kick his ass"; animation #2 "fight of 3D person with 2D"): trust the model to self-direct choreography, style, location, characters, and even the slow-mo impact. Use this for speed and to harvest the model's own creative ideas.
2. **Single continuous shot framing.** Prompt opens with "Single continuous shot 15s:" - you specify the duration in-line and describe the camera as one unbroken move (low-angle crest -> 360 orbit -> tight-behind slow-mo -> pull-back wide -> descending fall -> underwater), so the model returns multiple "cuts" inside one generation rather than a static moving-portrait.
3. **Lead with a non-face/environment beat.** The long prompt opens on cables/sparks/sky and an FPV arm cresting the roof BEFORE the fighters enter frame - matches our CLAUDE.md "cool non-face intro" rule and reads as cinema, not AI portrait.
4. **Bake in a slow-mo hero beat.** The mid-prompt "motion ramping into deep slow motion, every detail suspended... the severed strand drifting upward" is the rewatchable money shot. Seedance honored it. Always script one suspended-time beat.
5. **Comedy through contrast = the hook.** Fight #2's entire value is the size mismatch (small "lollipop girl" dominating a giant). The creative idea ("that's the whole joke") is what makes it rewatchable, not the realism.
6. **Character consistency via Soul Cinema turnaround sheets.** Generating characters with front/profile/back/3-4 reference poses first (visible at 08:13) gives Seedance a consistent identity to animate across the multi-shot fight.
7. **Always end with the sound footer.** The on-screen prompt ends "NO MUSIC / NO SFX" - matching our house rule to suppress the model's auto-score so one music bed can be laid in post.
8. **The whole pipeline is 3 steps:** IDEA -> CLAUDE (write/refine the prompt) -> HIGGSFIELD (generate). Claude is explicitly the prompt-engineering layer. This is exactly our stack.
9. **Format = short + rewatchable + single-generation.** The stated reason all five formats go viral: short, rewatchable, one generation each. Optimize for loopability, not length.

## Pitfalls / failure modes / what NOT to do

- **Don't over-name IP in fight prompts.** The long prompt uses generic descriptors ("female samurai asian girls warriors," "dark armor," "katanas") rather than any franchise/character name - consistent with our IP-filter rule that Seedance blocks franchise pattern-matches. Note it does use "samurai asian girls" archetype language, not a named property.
- **The auto-caption is unreliable for prompts.** "fight of 3D person with 2D" was transcribed as "fight over 3D person with a TV person," and "Seedance" became "Cidence/Cidentist." Never trust YouTube captions for verbatim prompt extraction - read the on-screen text.
- **Minimalist prompts trade control for surprise.** Fight #2 / animation #2 worked, but the creator is explicitly handing direction to the model. If you need a specific look, you must write the long prompt; an empty prompt may invent a setting you didn't want.
- **No settings panel was shown** - so resolution/quality/seed for these clips are unknown. Don't assume 9:16/2k; these were widescreen. If replicating vertical Reels, you must set aspect ratio yourself.

## Numbers (credits, generation counts, durations)

- **15 seconds** - fight #1 clip length, single generation (08:41).
- **"six-shot"** - target shot count inside fight #1 (08:15).
- **~5 minutes** - implied generation time for animation #1 (10:09).
- **1 generation** per clip - every format executed in a single generation (stated twice, 08:43 and 11:06).
- **~6 words** - animation #2 input prompt length ("fight of 3D person with 2D").
- **5 formats total** in the full video; this window holds formats 4 and 5 plus the recap.
- No credit costs shown on screen in this window.

## Replication notes (how WE reproduce this at equal or higher level)

1. **Fight format (maximalist), via CLI/MCP:**
   - First generate the two characters in Soul Cinema (or `text2image_soul_v2` for a trained face) to lock identity. Save the start frame.
   - Write the prompt with Claude as ONE dense "Single continuous shot 15s:" paragraph using our motion-beat framework (non-face intro -> reveal -> rapid cuts -> slow-mo hero beat -> wide pull-back -> finish), end with "NO MUSIC. NO BACKGROUND SCORE. Native diegetic sound only." (the video's "NO MUSIC / NO SFX" footer).
   - Render: `higgsfield generate create seedance_2_0 --prompt "$(cat fight.txt)" --start-image fighter_still.png --duration 15 --aspect_ratio 9:16 --wait` (override aspect to landscape `16:9` to match the video; use `--duration 15` not 10).
   - Via MCP: `generate_video` with model Seedance 2.0, the prompt, and a `media_id` start image; set duration 15.
2. **Fight format (minimalist):** prove Seedance's self-direction with a one-line prompt ("two fighters, she dominates, slow-mo impact, NO MUSIC NO SFX") - cheaper, faster, good for volume/A-B testing hooks.
3. **Animation format:** `generate_video` (Seedance 2.0) with a Soul Cinema start frame + "dynamic action sequence" prompt for #1; for #2, a bare ~6-word text-only prompt ("fight of 3D person with 2D, slow-mo impact") to let the model invent the whole scene.
4. **Match the workflow exactly:** IDEA -> Claude (this is us, writing/refining the prompt) -> Higgsfield generate. Our pipeline already does this; the value-add is the maximalist single-continuous-shot prompt template.
5. **To exceed the source:** run `virality_predictor` (brain_activity) on the generated clip before posting to score hook/retention; iterate the slow-mo hero beat until the score peaks. Generate vertical 9:16 versions for Reels/TikTok (the source stayed landscape), and concat 2-3 formats into one rewatchable montage with a single post music bed.
6. **Aspect/duration caution:** the source clips are landscape and 15s single-shot; our default loop is 10s/9:16. Decide platform first, then set `--duration` and `--aspect_ratio` explicitly - do not inherit the defaults.
