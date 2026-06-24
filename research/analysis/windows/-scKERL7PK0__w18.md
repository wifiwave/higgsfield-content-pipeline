# -scKERL7PK0__w18 - Scene 21 Complete + Final Status: 4.4M Credits (2:55:00-3:05:51)

> Window is mistitled in the slate ("Scene 21"). The on-screen and spoken content here is the END of **Scene 23** (shots 23A and 23B), an emotional breakdown scene where the character "Roko" looks at a Polaroid and cries. It closes Day 4 of a 4-day AI-film production and ends the episode (Episode 2) with the final cost/usage tally. Narrator/creator is working in Higgsfield, orchestrating Seedance 2 video generations through a **Claude (Opus 4.7)** agent, and assembling in **DaVinci Resolve Studio 20**.

## What happens (chronological, timestamped)

- **[2:55:02-2:55:12]** Reviewing a generated clip of Scene 23. Likes a camera move that pulls back away from the character ("pulling back away from these memories... letting them settle and land"). Decides to keep the camera move.
- **[2:55:16-2:55:26]** Decides to "tweak the prompt." Adds an explicit instruction that the camera is on the **left side of the fridge** (correcting a spatial/location error from a prior generation).
- **[2:55:40-2:56:02]** Plans an additional cut from a different angle: character "leans his head down and then at that moment we cut to a different shot." Decides NOT to cram both into one prompt; will write a **separate prompt for the second shot (23B)**.
- **[2:56:04-2:56:22]** Re-runs the generation: "let's try that one more time" and chooses **four batches this time** (4 variations per submit).
- **[2:56:35-2:57:18]** Reviews the batch. "The location was wrong again." Comments on quality variance: "close but not quite," "the image is broken," "Wrong side."
- **[2:57:43-2:58:02]** Finds a take he likes ("Oh, I like that"). Notes: **"it added music in the background even though the prompt specifically asked not to,"** but decides he can work with it since he only needs the sound of the character here.
- **[2:58:18-2:58:25]** Selects a take: "this is a great shot. I think I'm taking this. Uh, this is **23A**."
- **[2:58:39-2:58:48]** Emotional-impact remark: "And you're going to tell me AI emotions aren't real? I mean, how could you not feel that?"
- **[2:58:48-2:59:00]** Brings 23A to the DaVinci Resolve timeline; **leaves a gap on the timeline for scene 22** (placeholder workflow - scenes assembled out of order).
- **[2:59:12-2:59:22]** Reviews 23A on the timeline. "We might cut it like before the camera moves back, but the beginning is great. So, let's keep it for now."
- **[2:59:22-3:00:42]** Writes shot **23B** as a Claude prompt (typed live in the Claude desktop app, Opus 4.7). See verbatim below. Camera on the **other (right) side of the room**; gives the character a "beat" to break down: looks at picture, sobs, curls up, then camera pulls back. Calls this "a pretty common technique in cinematography where it's like you're leaving the character alone, giving them some space to really feel their emotions."
- **[3:00:49-3:01:03]** "Let's copy it over" (copies the prompt) and submits, "see what we get."
- **[3:01:20-3:01:46]** Reviews 23B batch. "Not quite it. Don't we need him to be sitting already? The image is broken."
- **[3:01:51-3:02:11]** Identifies the best take "in terms of the acting" but "the womb itself broke" (mis-transcription of "the room itself broke" - the environment/location was wrong). "The motion is good, the actions are good. We just need to nail the location itself. So, I'm going to do **four more batches**."
- **[3:02:14-3:02:48]** Reviews next batch: "Nope. Nope. **Why can't it handle the Polaroid properly?** ... this is nice, but wrong angle... There should be a hallway here." (Recurring failure: the **Polaroid photo** prop and the room **location/hallway** keep generating wrong.)
- **[3:02:55-3:03:29]** Finds a usable take: "This is kind of what we're looking for, except the Polaroid needs to be fixed." Then "I like this one." Plans to cut "when he's about to put his head down... somewhere here." Takes it ("23 beat" = 23B).
- **[3:03:35-3:04:24]** Brings 23B to the timeline in DaVinci Resolve. Sets the cut point "as he brings his head down like hereish."
- **[3:04:24-3:05:00]** Reviews the assembled cut. "I think it kind of works... it's pretty nice. I think I'm quite happy with that. Yeah, nothing bothers me. I think we can work with this. Okay, so that's scene 23 complete."
- **[3:05:02-3:05:19]** Day 4 wrap. **On-screen "DAY 4:" status card** appears: **4,441,352 credits**, **48,336 images and videos generated**, **$266,000 / $260,000 in real money** over the 4 days. A Higgsfield "Buy Credits" modal flashes on screen.
- **[3:05:19-3:05:29]** "I'm beginning to think that 10 millions might not be enough." Notes that during the shooting he **generated nearly 800 assets and only eight made the final cut**.
- **[3:05:29-3:05:44]** Outro/CTA: asks for a follow, comment feedback; teases that by **Episode 3** they will have finished the first draft of the full film. "Stay tuned."

## Tools / models / features used (exact names)

- **Higgsfield** web app - the generation surface. Detail/preview panel on the right with: **Details** / **Comments** tabs, **PROMPT** (collapsed, Chinese-language prompt text visible), **INFORMATION** block, and action buttons **Recreate**, **Publish**, **Video edit**, **Download**. [2:55:00, frame 0001/0003/0033]
- **Seedance 2** - the video model. Shown explicitly in the INFORMATION panel as **Feature: Seedance 2**. [frame 0001/0003, 2:55:00] (Transcript "C dance"/"Cance" = Seedance per the mishear note.)
- **Claude desktop app, model "Opus 4.7"** - used as an agentic orchestrator that writes/updates Seedance prompts and edits prompt files. The composer shows the model selector reading **"Opus 4.7"**. [frames 0021/0027, focus1 frames 0013/0014, ~2:59:20-3:00:40]
  - A **HANDLES** reference panel is pinned in the Claude UI mapping **@image1 -> @rok... , @image2 -> @apa..., @image3 -> @po...** (named reference handles for Roko / an apartment / a Polaroid - truncated in frame). [frames 0021/0027/0025]
  - Claude messages show it "**Edited a file, ran a command, read a file**" - i.e. Claude is editing prompt files on disk and running the CLI. [focus1 frame 0013]
- **DaVinci Resolve Studio 20** - the NLE for assembly. Status bar reads "DaVinci Resolve Studio 20". Media bin labeled **"Seedance 2.0"**; Edit page with Video 1 / Video 2 tracks + Audio 1-4, Inspector open on the right (Transform, Cropping, Dynamic Zoom, Composite, Speed Change, Lens Correction, Retime and Scaling). [frames 0019/0041/0042, 2:58:54 & 3:03:41]
- **Batching feature** in Higgsfield: generations are submitted as **4-batch** runs (4 variations per submit), used repeatedly here. [2:56:18, 3:02:11]

## Exact settings & parameters

From the Higgsfield INFORMATION panel (right rail), repeated across frames 0001, 0003, 0009, 0033, 0035:
- **Feature: Seedance 2**
- **Quality: 1080p**
- **Size: 2016x864** (a ~2.33:1 / 21:9 cinematic widescreen / letterbox aspect, NOT 16:9 or 9:16 - this is a horizontal film, not a vertical reel)
- Clip duration on the player scrubber reads ~**0:15** total (clips appear to be up to ~15s long; player shows times like 0:06/0:15, 0:01/0:15). [frames 0001, 0009, 0033]
- PROMPT shown is **Chinese-language** text (the working prompts were written/stored in Chinese; only an English summary is spoken). [frame 0003, 0033]
- **Batch count = 4** (chosen manually: "four batches this time", "four more batches"). [2:56:18, 3:02:11]
- DaVinci timeline timecodes visible: **00:01:06:13**, **00:01:27:16**, **00:01:13:23** (HH:MM:SS:FF) - i.e. the assembled film is past the 1-minute mark by Scene 23. [frames 0019, 0041, 0042]

## Verbatim prompts / on-screen text (FULL text)

**[ON-SCREEN, Claude desktop app, Opus 4.7]** Claude's prior assistant turn (visible above the composer), focus1 frame 0013/0014, ~3:00:13-3:00:40:
> "Now update the failure-mode block to lock the camera-on-the-left-of-the-fridge constraint:"
> *(then, after "Edited a file, ran a command, read a file")*
> "Camera position corrected. The difference:"
> "**Before** - camera at the left of *Roko* (so Roko's left side faces camera, fridge is the wall behi[nd] him at frame right)"
> "**Now** - camera at the left of *the fridge* (positioned along the [...]"

**[ON-SCREEN, Claude composer input box being typed]** focus1 frame 0014, t=3:00:40 (the 23B prompt the creator dictates and types):
> "I also want shot 23B. The camera is now on right side, it starts with a close up on him. Roko sobs and then completely breaks down and curls up. As he does so, the cam[era pulls back]"

**[ON-SCREEN, Claude HANDLES panel]** frames 0021/0025/0027:
> HANDLES
> @image1 -> @rok[o...]
> @image2 -> @apa[rtment...]
> @image3 -> @po[laroid...]

**[ON-SCREEN, Claude footer]**: "Claude is AI and can make mistakes. Please double-check responses." Model selector: **"Opus 4.7"**. [focus1 frame 0013]

**[ON-SCREEN, earlier Claude turn]** frame 0021, ~2:59:20 (paraphrase block visible):
> "Wet hair drops vs tears distinction preserved" ... "The lip tremble + head tilt + soft progression now gives 23A a clear three-stage descent: lively betraying context + physical autonomy to gravity + emotional collapse -- much stronger than the previous version when it jumped straight to crying."
> Below it: a one-line user message reading "**The camera is on the left side of the fridge**" and an action chip "**Open in Google Chrome**".

**[ON-SCREEN, final status card]** focus2 frame 0005, t=3:05:13:
> "**DAY 4:**" (large yellow text, left)
> "**4441352 CREDITS** [sparkle emoji]" (top right)
> "**GENERATED 48336 IMAGES AND VIDEOS**" (under the credits line)
> (earlier beat, frame 0048) also showed: "**$266000 IN REAL MONEY**" + a Higgsfield **"Buy Credits"** purchase modal

**[SPOKEN]** the 23B intent, ~2:59:34-3:00:08:
> "Now, for this, I want the camera to be on the other side of the room. So, on the right side. And I want to give a little beat for him to completely break down. Like, he looks at the picture, sobs a little bit, and then just curls up and starts crying. And then we're going to pull the camera back. This is a pretty common technique in cinematography where it's like you're leaving the character alone, giving them some space to really feel their emotions."

**[SPOKEN]** the final tally, 3:05:04-3:05:27:
> "So over the 4 days in total, the team spent 4,441,352 credits, generated 48,336 images and videos. That's about $260,000 over the 4 days. I'm beginning to think that 10 millions might not be enough. During the shooting, I generated nearly 800 assets and only eight of them made the final cut."

## Techniques & pro tips (the replicable craft - how AND why)

1. **One shot per prompt, never cram.** When he wanted a head-down beat plus a cut to a new angle, he explicitly refused to put both in one prompt: "I don't want to cram it into one prompt here. So, we're just going to do a separate prompt for the second shot." (One intent = one generation = cleaner control.) [2:55:59-2:56:02]
2. **Encode spatial constraints in plain language and lock them via a "failure-mode block."** The recurring bug was the model placing the camera/fridge on the wrong side. The fix: state it explicitly ("the camera is on the left side of the fridge") AND have the Claude agent rewrite the prompt's **failure-mode block** to lock the constraint, with an explicit Before/Now diff ("camera at the left of Roko" vs "camera at the left of the fridge"). Disambiguating the reference object (Roko vs the fridge) is what fixed the "wrong side" failure. [2:55:18-2:55:26, focus1 frames 0013/0014]
3. **Cinematography as prompt logic.** The pull-back-from-a-breaking-character is a deliberate emotional grammar ("leaving the character alone, giving them space to feel their emotions") - he prompts for the *meaning* of the move, then the mechanics. [2:59:52-3:00:02]
4. **Batch x4 and curate hard.** Every retry is a 4-batch submit; he scrubs each variation, accepting the one with the best *acting/motion* even if the environment is broken, planning to fix environment separately. "The motion is good, the actions are good. We just need to nail the location itself." [3:02:04-3:02:11]
5. **Pick on the strongest dimension, accept fixable flaws.** He selects takes where the performance is right and treats prop/location errors (Polaroid, hallway) as separate, fixable problems rather than rejecting an otherwise-great take. [3:01:51-3:03:01]
6. **Cut on motion to hide AI weirdness.** Repeatedly he plans the edit cut on a physical action ("cut as he brings his head down," "before the camera moves back") - cutting on movement masks generation artifacts and gives the assembly a real-film rhythm. [2:59:14-2:59:21, 3:03:13-3:04:07]
7. **Agent-orchestrated prompt management.** Claude (Opus 4.7) is used not as a chatbot but as a prompt engineer: it edits prompt files on disk, runs CLI commands, maintains named reference HANDLES (@image1/@image2/@image3 -> Roko/apartment/Polaroid), and keeps a structured failure-mode block. This is a durable, file-based prompt-state system. [focus1 frames 0013/0014, frames 0021/0025/0027]
8. **Reference handles for character + set + prop consistency.** The HANDLES map (@image1 Roko, @image2 apartment, @image3 Polaroid) is how character identity, the set, and a key prop are kept consistent across many shots. [frames 0021/0025/0027]
9. **Timeline-first assembly with placeholders.** He drops approved shots into DaVinci Resolve immediately and **leaves gaps for not-yet-made scenes** (gap for Scene 22), so the film is assembled in parallel with generation, out of strict order. [2:58:54-2:59:00]
10. **Working prompts in Chinese.** The stored prompt text is Chinese; the English narration is a summary. (Seedance/the team prompt natively in Chinese - a reminder that prompt language can be chosen for model affinity.) [frame 0003/0033]

## Pitfalls / failure modes / what NOT to do (shown in the video)

- **Wrong-side / location errors are persistent.** Camera and fridge repeatedly generated on the wrong side; "the location was wrong again," "wrong side." Required an explicit, agent-locked spatial constraint to fix. [2:56:36, 2:57:10, 3:02:36]
- **"The image is broken" / "the room itself broke."** A meaningful fraction of generations come back structurally corrupted (broken geometry/anatomy). Expect to discard most. [2:57:07, 3:01:26, 3:01:55]
- **Models struggle with held props.** "Why can't it handle the Polaroid properly?" - a small handheld photo prop was a recurring failure point ("the Polaroid needs to be fixed"). Held objects/text are weak spots. [3:02:24, 3:02:56]
- **Unwanted background music self-generates.** "It added music in the background even though the prompt specifically asked not to." The model ignores a no-music instruction. (Matches the pipeline's known issue - end every video prompt with a hard no-music footer and still expect to need diegetic-only/post audio.) [2:58:01]
- **Brutal yield.** ~800 assets generated during shooting, only 8 made the final cut (1% keep rate). Budget credits and time for ~99% waste. [3:05:25-3:05:29]
- **Cost runs away.** 4.44M credits / ~$266K over 4 days; the creator openly worries his **10M-credit** budget "might not be enough." [3:05:04-3:05:23]

## Numbers (credits, generation counts, costs, durations)

- **4,441,352 credits** spent over 4 days (the team total). [3:05:07, on-screen 3:05:13]
- **48,336 images and videos** generated over 4 days. [3:05:11, on-screen 3:05:13]
- **~$266,000** real money (spoken "about $260,000"); on-screen card says **$266000 IN REAL MONEY**. [3:05:17, frame 0048]
- Implied total budget **10,000,000 credits** ("10 millions might not be enough"). [3:05:21]
- **~800 assets** generated during the shooting (this scene phase), **8** made the final cut (~1% keep rate). [3:05:25-3:05:27]
- Batch size used: **4** (multiple times). [2:56:18, 3:02:11]
- Output spec: **Seedance 2**, **1080p**, **2016x864** (~21:9), clips up to ~**15s**. [frames 0001/0003/0009]
- Film length so far on the timeline: past **1:06-1:27** of assembled runtime by Scene 23. [frames 0019/0041]
- This is the close of **Day 4** and **Episode 2**; first full-film draft promised by **Episode 3**. [3:05:02, 3:05:39]

## Replication notes (how WE reproduce this at equal or higher level with the Higgsfield MCP / CLI)

- **Model + spec.** Use Seedance 2.0 for video. For a horizontal cinematic film, render **1080p at a 2.33:1 letterbox (~2016x864)** rather than 16:9; CLI/MCP: `generate_video` with `model: seedance_2_0`, set the cinematic/widescreen aspect, duration ~10-15s. (Our CLAUDE.md default is 9:16 reels; this window proves the same stack does horizontal narrative film - choose aspect by deliverable.)
- **Agentic prompt management.** Mirror the Claude-as-prompt-engineer pattern: keep one `.txt` prompt file per shot (`23A_video.txt`, `23B_video.txt`), maintain a **failure-mode block** at the end of each prompt that explicitly locks spatial constraints, and have the agent diff Before/Now when it edits. Use named reference handles (Roko/apartment/Polaroid -> our `--image` references / reference_ids) so character, set, and prop stay consistent across shots. Our higgsfield-soul-id + reference workflow is the equivalent of @image1/@image2/@image3.
- **Batch and curate.** Submit **4 variations per shot** (`generate_video` x4 or a batch param), scrub all four, pick on the strongest dimension (acting/motion), and re-roll separately for environment/prop fixes. Plan for ~1% keep rate - budget credits accordingly (this team burned ~$266K in 4 days; warn before any large batch per the credit-check rule in CLAUDE.md).
- **Spatial-bug fix recipe.** When the camera/object lands on the wrong side, do NOT just re-roll: rewrite the prompt to disambiguate the reference frame ("camera at the left of *the fridge*", not "left of the character") and pin it in the failure-mode block. This is the single most replicable fix in the window.
- **Audio.** Always append a hard no-music / diegetic-only footer (per our pipeline rule), but still expect Seedance to inject background music; plan to mute generated audio and lay one unified bed in post (DaVinci Resolve).
- **Assembly.** Use DaVinci Resolve Studio 20 (or our ffmpeg concat path for simpler reels); build the timeline as you go with **gap placeholders** for unmade scenes, and **cut on physical motion** (head drop, camera move) to hide AI artifacts.
- **Prompt language.** Consider authoring Seedance prompts in Chinese (the team did) if it improves model adherence; keep an English mirror for review.
