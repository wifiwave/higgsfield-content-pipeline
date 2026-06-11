# Example prompts from a shipped reel

These are the actual production prompts behind a 5-scene, 50-second cinematic reel that shipped on Instagram. Each scene is a pair:

- `*_still.txt` renders the start frame with `text2image_soul_v2` (the 7-part framework)
- `*_video*.txt` animates it with `seedance_2_0` (timestamped micro-beats)

| Scene | Pair | What it demonstrates |
|---|---|---|
| 01 Sparta | still + video_v5 | Combat choreography with a zero-blood safety lock (v4 had blood and was unshippable) |
| 02 Maverick | still + video_v3 | Fighter-jet POV action, fast cut rhythm |
| 03 Matrix | still + video_v3 | Reflection-driven intro, bullet-time orbit |
| 04 Astronaut | still + video_v2 | Massive zoom-out finish |
| 05 Avatar | still_v5 + reference_mode | The `--image` reference-mode fallback after `--start-image` kept IP-failing |

Version suffixes are honest: most scenes took 2 to 5 attempts. Read the prompts side by side with the IP-filter rules in `../../CLAUDE.md` to see why the wording is the way it is.
