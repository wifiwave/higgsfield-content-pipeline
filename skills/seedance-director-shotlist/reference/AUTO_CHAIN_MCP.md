# Auto-Chain + MCP Wiring

This document is OUR addition to the ported source. The source skill assumes a human copy-pastes each finished prompt into the Higgsfield web app by hand. We remove that human paste step. The orchestrator runs on Opus 4.8 at High effort and fires the Higgsfield MCP tools itself: upload assets once, map handles to media_ids, then call `generate_image` / `generate_video` directly. No human middleware between the shotlist and the render.

The cinematography craft (style block, micro-beats, camera-emotion sync, spatial blocking) is unchanged. This file only covers how the prompts get from the shotlist into renders automatically.

## The handle problem, and how we solve it

In the web app, `@image1` binds to whatever reference is attached in slot 1, and the binding breaks if you add or remove a reference (you must re-paste the prompt to re-bind). We make that binding explicit and durable with a `references.json` registry per project. Each `@name` maps to a concrete Higgsfield `media_id`. The orchestrator never guesses which media to attach. It reads the registry and passes the exact subset each prompt declares.

## references.json schema

One `references.json` lives at the project root. It is the source of truth for handle binding. The orchestrator reads it before every render and rewrites it whenever an asset is added, removed, or re-uploaded.

```json
{
  "project": "HEADPHONES AD",
  "variant": "ad-en-16x9",
  "aspect": "16:9",
  "fps": 24,
  "elements": [
    {
      "name": "@hero",
      "media_id": "med_01H...",
      "category": "character",
      "description": "main character, curly auburn hair, green eyes, freckles",
      "source": "media_upload_widget",
      "state_variants": []
    },
    {
      "name": "@s_hero_wet",
      "media_id": "med_02H...",
      "category": "character",
      "description": "hero post-run, sweaty chest, sweat stains on shirt",
      "source": "media_upload_widget",
      "state_variants": ["@hero"]
    },
    {
      "name": "@kitchen",
      "media_id": "med_03H...",
      "category": "location",
      "description": "modern apartment kitchen, 3/4 angle, bright clean daylight",
      "source": "media_import_url"
    },
    {
      "name": "@street_schematic",
      "media_id": "med_04H...",
      "category": "schematic",
      "description": "top-down map: fire hydrant marked, skydancer to its right, 2x person height, same line",
      "source": "generate_image"
    }
  ]
}
```

Field notes:
- `name` is the `@handle` exactly as it appears in prompts. Always leading `@`, lowercase, underscores for spaces.
- `media_id` is the value the MCP tools return on upload/import/generate. Never a raw URL.
- `category` is one of `character`, `location`, `prop`, `schematic`, `audio`. Used to triage effort and to decide what gets a still-only versus a motion test.
- `state_variants` lists sibling handles for state changes (dry/wet, fridge-with-photo/fridge-without). The two-state reference rule: build a second sheet, never transform state with words. See `playbook/ASSET-CONSISTENCY.md`.
- `variant`, `aspect`, `fps` lock the output format for the whole project so no prompt drifts off-spec. See SKILL.md "Two output variants."

## Upload-once, reuse-many

Assets are uploaded exactly once and reused across every consecutive shot that needs them. Re-uploading the same image for every shot wastes time and can shift the binding.

1. Local file (the operator has the image on disk): call `media_upload_widget`. The Apps UI shows an upload control. Capture the returned `media_id` and write it to `references.json`. (For a non-UI client, `media_upload` returns an `upload_url`, PUT the bytes, then `media_confirm`.)
2. Web URL (the asset lives at an http(s) address): call `media_import_url` first, then store the returned `media_id`. Never pass a raw URL in `params.medias[].value`.
3. Generated asset (a schematic, a product sheet, a state-variant): the asset comes back from `generate_image` already as a `media_id`. Store it directly.

After upload, every render that references `@kitchen` passes the same `media_id`. The orchestrator builds `params.medias[]` from the handles declared at the top of the prompt block, in declaration order (reference order equals description order, the same rule the source enforces for the web app).

## Re-bind on add/remove

Whenever the element set for a prompt changes (a new schematic is locked, a drifting prop gets a clean reference, a state variant is added), the orchestrator:
1. Updates `references.json` with the new/removed entry.
2. Re-reads the handle list at the top of the affected prompt block.
3. Rebuilds `params.medias[]` from the current registry before the next fire.

This is the programmatic equivalent of the web app's "re-paste to re-bind." Because we read the registry fresh on every fire, a stale binding cannot survive into a render.

## Firing renders

### Stills (cheap iteration surface): `generate_image`

Use for product sheets, character sheets, location plates, prop sheets, schematics, set edits, state variants. Stills are where the look gets locked before any video credit is spent.

- Tool: `mcp__claude_ai_Higgsfield__generate_image`
- Model: pick per task. GPT Image 2 for product sheets, face-erase, outfits, prop sheets, schematics, and set edits. Soul Cinema for photoreal hero/character sheets on a gray background. AI Cast for cheap side-character contact sheets. Cinematic Locations for location plates, always at a 3/4 angle.
- When unsure of the exact model slug, call `models_explore` with `action: 'recommend'` and the goal before firing.
- Pass references via `params.medias[]` using the stored `media_id`s, never raw URLs.

### Video (expensive, motion only): `generate_video`

Use only after the look is locked in stills and the needed handles are in `references.json`.

- Tool: `mcp__claude_ai_Higgsfield__generate_video`
- Model: `seedance_2_0`
- Set `aspect_ratio`, `duration`, and fps from the project `variant` (ad: 16:9 / 24fps; film: 21:9 / 24fps, overriding the source block's 60fps; reels: 9:16). Aspect and duration are explicit per deliverable, never assumed.
- Reference order in `params.medias[]` equals the handle declaration order at the top of the prompt block.
- Each Seedance run produces a job. Poll with `job_status`; surface keyframes with `job_display` / `reveal_generation` / `show_generations`.

### Credit guard

Before a big batch, call `balance` or `show_plans_and_credits`. Warn the operator if a planned batch would exceed the balance. A Seedance 15s run is roughly 135 to 330 credits; a finished multi-scene ad ran 56 generations / 6,725 credits, a feature-scale day ran into the millions. Failed or restricted generations are credit-free (refunded), so a re-fire after a fix does not cost, but always check `show_generations` before re-firing so you do not double-spend on a job that actually submitted.

## The auto-chain loop (Opus 4.8, no human paste)

Once `references.json` is populated and the HTML shotlist is emitted with addressable prompt IDs (1A, 1B, 21C), the orchestrator runs this loop without a human paste step:

1. Read the next prompt block by ID. Read its declared handles.
2. Build `params.medias[]` from `references.json` for exactly those handles, in declaration order.
3. Fire `generate_video` (or `generate_image` for a still) with the project aspect/duration/fps.
4. Poll `job_status`; pull keyframes via `job_display`.
5. Triage against a fixed checklist (correct camera side, subject distance, prop intact, correct open/closed prop state, no doubled figures). If more than half a batch shares one defect, STOP and fix the prompt by ID, then re-fire. Do not keep batching a broken prompt.
6. Harvest keeper phases, advance to the next ID.

The operator still approves stills before clip-level spend and still makes the final taste calls. What we remove is the manual paste-and-attach friction: the orchestrator binds handles and fires the MCP tools itself.

## What stays manual

- Approving a still before spending video credits (stills are cheap, clips are not).
- The final keeper selection and the assembly/grade in post.
- Supplying the one intentional music track for a beat-synced dance (the deliberate-music exception). The auto no-music footer stays for clashing AUTO-generated scores.

## Cross-references

- `../SKILL.md`: the 4-phase loop and the two output variants this wiring serves.
- `STYLE_BLOCK.md`: the style block prepended to every prompt (the source-of-truth look).
- `SPATIAL_BLOCKING.md`: when to generate a schematic; the schematic is registered in `references.json` as a `schematic` element.
- `playbook/ASSET-CONSISTENCY.md`: the two-state reference rule, face-erase, 3/4 location angle, the schematic trick.
- `playbook/STYLE-PREFIX.md`: the committed Global Style Prefix preset.
