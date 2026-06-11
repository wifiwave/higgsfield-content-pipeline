# Photo reference guide — Higgsfield Character profile

Higgsfield's Character feature requires reference photos to build a stable identity profile of you. The more (and more varied) the photos, the more reliably the AI keeps your face consistent across every iconic scene render.

## Where to drop photos

`face-refs/` inside your workspace (create it anywhere, just keep all photos in one folder)

Drag photos in.

## What Higgsfield specifically asks for

Directly from Higgsfield.s on-screen instructions:

> ✅ 20+ photos recommended: one person, clear face, multiple angles
> ❌ Avoid: duplicates, group shots, filters, face coverings (masks/sunglasses)

## Practical breakdown

**Minimum workable: 8 photos.** Below this the AI loses your face's identity in 30%+ of renders.
**Recommended: 20 photos.** This is what Higgsfield's UI calls "best results."
**Diminishing returns past: 40 photos.**

### Angles to cover (1-3 photos per angle)

- [ ] **Front-on, neutral expression** — the anchor photo
- [ ] **Front-on, smiling** — captures the smile geometry
- [ ] **3/4 angle, left side of face visible**
- [ ] **3/4 angle, right side of face visible**
- [ ] **Profile, full left**
- [ ] **Profile, full right**
- [ ] **Slight up-angle** (chin tilted down, camera slightly above)
- [ ] **Slight down-angle** (chin tilted up, camera slightly below)
- [ ] **Different lighting conditions** (window light, golden hour, indoor) — at least 3
- [ ] **Different distances** (close-up of face filling frame, medium upper-body, full upper body)

### Avoid

- ❌ Sunglasses, hats covering forehead/eyebrows, masks
- ❌ Heavy filters (Instagram beautifying filters destroy facial geometry data)
- ❌ Group photos — Higgsfield will pull the wrong face
- ❌ Side-eye / weird expressions only — neutral and smiling are baseline
- ❌ Duplicates (same photo twice)
- ❌ Photos where your face is <15% of the frame area

### Why this matters

Without a Character profile, every Seedance render that includes you in a scene generates a slightly-different face. By scene 4 you don't look like yourself. The Character profile locks identity so all 7 iconic-scene renders feature the SAME you, the SAME face geometry, the SAME hair, the SAME jaw line.

This is the difference between "fun deepfake" and "professional AI campaign featuring me."

## Fastest path to 20 photos

- Open Photos / Apple Photos
- Search "me" or "selfies"
- Pick 15-20 from the last 6 months that meet the criteria above
- Drag to `face-refs/` inside your workspace (create it anywhere, just keep all photos in one folder)

If you don't have 20 good ones, shoot a 60-second photo burst now:
- Phone front camera, arm extended
- Window light
- Rotate slowly L → front → R → back through each angle
- Snap a photo every 2 seconds
- Pick the best 15

## File format

JPG or PNG, any resolution above 512×512. Higgsfield handles downscaling internally.

## When you're done

Tell me in chat: *"photos are in"*. I'll inspect the folder, count them, screen for any obvious issues, then drive the browser to set up the Character profile.
