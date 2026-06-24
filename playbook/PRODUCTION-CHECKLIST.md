# Production checklist (per reel)

The render pipeline is automated; this is the human part. Time-box ~3 hours: 30 min setup, 60 min filming (if the reel includes you on camera), 90 min editing.

## 🎬 Filming (skip if the reel is 100% generated)

- [ ] Tripod or rig. No handheld.
- [ ] Window light on your face, key from camera-left. Soft.
- [ ] Wardrobe: plain dark t-shirt or hoodie. Avoid logos and fine patterns (they alias on IG compression).
- [ ] Mic on. Test record 10s, play back, check levels.
- [ ] Hook take: 5 takes minimum. The hook is 80% of the reel's success.
- [ ] Outro CTA take: 3 takes minimum.

## 🖥️ Screen recordings (if showing the pipeline itself)

- [ ] Hide dock + menubar. Dark theme.
- [ ] OBS or QuickTime, 1080p+, 60fps.
- [ ] Capture the agent actually running: terminal firing renders, keyframes coming back.

## ✂️ Editing

CapCut Desktop (free, fast, IG-optimized export) or Premiere.

- [ ] Project: 1080×1920, 30fps (IG Reels prefer 30 over 60 for VO sync).
- [ ] Keep the hook strict at 0 to 3 seconds.
- [ ] Captions: auto-caption, then proofread every line.
- [ ] Color: light grade, lift shadows slightly, saturation +5%, sharpen +10.
- [ ] Audio: VO ducks music by -8 dB whenever you speak. Native clip audio at -14 dB.
- [ ] One unified music bed across the whole reel (the clips were rendered with diegetic sound only, on purpose).
- [ ] Export: H.264, 25 Mb/s, 1080×1920, 30fps.

## 📤 Pre-post

- [ ] Watch the full export on a phone. Sound off first, then sound on. Both have to work.
- [ ] Post in a high-traffic window for your audience (Tue/Wed/Thu 8 to 10am PST tends to land for tech/business content).

---

# Pre-render gate (hard stop before any clip-level spend)

Stills are ~15 credits, clips are ~150. Aspect or duration set wrong is a whole batch (~540 credits) burned on footage you cannot use. Decide the format BEFORE the first render, never mid-batch. Do not fire a single `generate_video` until every box below is checked.

- [ ] **Platform decided?** Name the deliverable out loud: Reel / TikTok short, YouTube 16:9, a branded ad, a film scene. Each one drives different params. Do not start generating "and decide later."
- [ ] **Aspect ratio set explicitly?** Pass it on every call, never rely on a default. Our default is **9:16** for short-form (Reels/TikTok). **Ads and films are 16:9 or 21:9.** The param is per deliverable, so state it each time.
- [ ] **Duration set explicitly?** Default **10s** for short-form. **Ads and films run 15s** (Seedance's hard cap; the skill default is 10s, so you must raise it). Generate long, trim short in the edit (the cut point is a cheaper decision than another batch).
- [ ] **fps set explicitly?** Short-form 9:16: 30fps (matches the CapCut project and VO sync). Ads and films: **24fps** with 180 degree shutter (override Seedance's 60fps default; 60fps reads as video, not film).
- [ ] **One master, both formats?** Shoot the master in 16:9 (or 21:9), then run `mcp__claude_ai_Higgsfield__reframe` to derive the 9:16 cut. One render ships both the YouTube 16:9 and the Reels/TikTok 9:16 version. Decide the master aspect with reframe in mind so the subject stays inside the 9:16 safe area.
- [ ] **Budget gated?** Run `mcp__claude_ai_Higgsfield__balance` (or `show_plans_and_credits`) before any big batch. Warn if the planned run exceeds the balance. Rough budgets: a finished 5-scene ad ran **~6,700 credits across ~56 generations**; a film scene runs at roughly a **1% keep rate**, so budget for ~99% waste.

# Generate-N-then-harvest (the iterate-cull doctrine)

The deliverable is the best few seconds out of dozens of takes, cut together. Iteration is the skill, not one-shot luck. Plan to throw most of it away.

- [ ] **Budget the keep rate.** Assume roughly **1% keeps** on hard footage. Plan the spend around the waste, not around a hoped-for clean take.
- [ ] **Over-generate ~3x.** Roll each prompt enough times that you can be picky. You are curating, not hoping the first take lands.
- [ ] **Skim, do not watch.** Judge a batch on composition first (one glance per clip). Only watch a clip end to end once its composition is right. Watching every full take is how a harvest session dies.
- [ ] **STOP when more than half a batch shares one defect.** That is the prompt being wrong, not bad luck. Go fix the prompt in Claude, do not keep batching against it.
- [ ] **Ramp batch size by confidence: 2, then 4, then 8.** Start a fresh or risky prompt at a batch of 2 to confirm the look is on track. Once it holds, go to 4. Only widen to 8 once you trust the prompt and you are harvesting volume. A wide batch on an unproven prompt is wasted credits.
- [ ] **One `keepers/` subfolder per scene.** Drop each surviving sub-clip into `keepers/<scene>/` the moment it passes the skim. Keeps the harvest organized so you are not re-digging at cut time.
- [ ] **Cut on action.** Pull the single best sub-clip (phase) out of each take and join takes by matching motion across the cut (a head drop, a camera move, a reaching hand). Cutting on motion hides the AI seam.
- [ ] **Score the finalists.** Run `mcp__claude_ai_Higgsfield__virality_predictor` on the cut finalists (hook strength, attention, retention, distraction risk, creative score). Iterate the hero beat until it peaks. This is the edge the render itself never gives you.
- [ ] **Gate the big runs.** Before any large batch, re-check `mcp__claude_ai_Higgsfield__balance` / `show_plans_and_credits`. A 5-scene ad is ~6,700 credits of real spend; do not start one blind.
