# DEFINITIVE TECHNIQUE REPORT
## "How to Make AI Films That Don't Look AI (Full Tutorial)" — `-scKERL7PK0`

- **Channel:** Higgsfield AI (host "Adil," handle `adilinthewild`)
- **Series:** Production diary for **HELL GRIND** — the first fully AI-generated 80-minute feature film, targeted to premiere at Cannes in under a month. This is **Episode 2 / Day 4**.
- **Runtime analyzed:** 3:05:51, full unedited walkthrough (no "magic of editing" cuts — the host deliberately shows every failure)
- **Sources merged:** 18 window-analyst files (`w01`–`w18`), the resource harvest (`harvest--scKERL7PK0.md`), the downloadable `shotlist-builder.skill`, and the full transcript.

---

## 1. Overview + Headline Result

This is the most honest, complete demonstration in the Higgsfield catalog of how a professional AI film is actually made. Over Day 4, the host builds **Scenes 21 and 23** of HELL GRIND start-to-finish on camera (a co-worker handles the skipped flashback Scene 22): Roko returns to the crew's empty apartment, looks at a photo wall and a "NOV 14" Polaroid, then breaks down crying. The entire workflow is a **two-brain loop**: **Claude (Opus 4.7) is the cinematographer/prompt-engineer**, and **Higgsfield (Nano Banana Pro for stills, Seedance 2.0 for video) is the camera.** The human never hand-writes a prompt — he dictates intent in plain English, Claude emits a structured, render-ready prompt (final video prompts written in **Chinese**), he batches it, critiques the output, and dictates the next fix.

The headline numbers are brutal and quotable: across the 4 days the team spent **4,441,352 credits (~$266,000 in real money)** and generated **48,336 images and videos**. In this episode's shooting window, **~800 assets were generated and only 8 made the final cut (~1% keep rate)**. A single 10-second shot (21C) cost **72 generations**. A VFX artist (Patrick Kalyn, Avatar/Dune/Blade Runner 2049) estimates the traditional-pipeline equivalent would cost **$15–20M**; the host says his version of one scene cost **~$70,000**. The host openly worries the **10M-credit budget "might not be enough."** The persuasion thesis of the whole video: with the right framework (a locked style block, motivated practical-only lighting, pore-level realism, identity/continuity locks, and a no-music rule), AI footage can pass for cinema — Kalyn says he "completely forgot I was watching something generated with AI."

---

## 2. The Complete End-to-End Workflow (numbered, reproducible)

This is the exact pipeline the host runs. It is a **stateful 4-phase Claude skill** (`shotlist-builder`) wrapped in a tight generate → critique → refine loop.

**SETUP**
1. **Install the `shotlist-builder` Claude skill.** In Claude (claude.ai): `Customize → Create new skill → + → Upload a skill →` drag-drop the `.zip`. Trigger field = "Slash command + auto." The skill carries the directors' accumulated knowledge so any of 15 team members produces consistent output.
2. **Open a new chat, invoke once:** type `/shotlist-builder` plus the request, e.g. `/shotlist-builder I want a shotlist for scenes 21 and 23 (skip 22).` Upload the **script PDF** (`Hell_Grind_Scenes_HG_21-23.pdf`). Invoke the skill ONCE at the top of the thread; for every later step just talk to Claude in plain language — it keeps full-thread context. **Do NOT re-invoke.**

**PHASE 1 — READ THE SCRIPT (the skill does this)**
3. Claude reads the entire script, identifying scene numbers, INT/EXT headers, characters + first appearances, locations, significant props (photos, notes, the Polaroid), dialogue/action beats, and per-scene mood. If a second uploaded file looks like a style reference, it's treated as a **style override**.
4. **Paste the team STYLE PREFIX** (the locked cinematography block, §3/§4) into the chat so the skill translates it verbatim into the Chinese style block applied to every prompt.

**PHASE 2 — ASSET REQUEST (the skill stops and waits)**
5. The skill emits a scannable **asset manifest**: Characters / Locations / Props, each with a one-line description and an **explicit file-naming convention** (`roko_present.png`, `apartment_night.png`, `wall_photos.png`, `note_food.png`, `polaroid_rokolulu.png`). It tells you to generate each in **Nano Banana / Soul**, then STOPS. Phases must not be collapsed.

**BUILD THE ASSETS (stills, the cheap iteration surface)**
6. **Location plate first** — this is the most important still because *later video shots inherit their lighting and style from it*. Two routes:
   - **Locked look (demanding directors):** use Claude as art-director. Drop the city reference plate **into Claude (the TEXT model), NOT the image generator** (Nano Pro has weak spatial awareness and will composite a location literally → "a room outdoors"). Have Claude *read* the plate and *describe the city in words*, then author a long sectioned still prompt (CAMERA / LAYOUT / LIGHTING / CITY OUT THE WINDOWS / STYLE). Request a **single view**, not the default 4-view sheet.
   - **Unlocked look:** use **Soul Cinema**, prompt loosely ("an old apartment"), batch many, pick favorites.
7. Paste Claude's prompt into Higgsfield → **Nano Banana Pro**, **4K**, **21:9**, **batch of 4**. Critique in plain English → dictate fixes back to Claude → Claude re-emits the full revised prompt → re-paste. Iterate. (It took **~44 iterations** to lock the apartment layout.) Fight the **plastic Nano-Banana-Pro texture** with explicit material/lighting keywords (dust, scuffs, fingerprints, faded edges, pore-level realism, single motivated light, film grain).
8. **Build a location bible (multi-angle).** Generate a second camera angle (reverse hallway view) of the same set; **combine the two views into ONE composite plate** (switched to 16:9 for the merge) so every downstream generation gets both views in one attachment.
9. **Props/lore:** generate the Polaroid, the "food in the fridge <3" sticky note, and the photo wall. **Generate each Polaroid individually and composite the wall in Photoshop** — a single all-in-one 12-Polaroid prompt destroys face consistency. Use a persistent **style prefix + character prefix** so every asset inherits identical look. Keep `<character>_<age>.png` variants (teenage vs adult) for nostalgia shots.

**PHASE 3 — SCOPE + MAPPING (skill confirms before building)**
10. Upload the finished assets back. Tell Claude `now build the shotlist`. It confirms Phase 1/2/3, maps each filename to an asset, confirms the style block, and (for any 2+ character or key-prop scene) produces a **top-down spatial schema** to lock blocking.

**PHASE 4 — GENERATE THE HTML SHOTLIST**
11. Claude emits a single self-contained **HTML artifact** ("HELL GRIND — Shotlist"): a header (Format 21:9 / 24fps / 8K IMAX / 15s default / Engine Seedance 2.0), a scene table (`# | PLAN | LENS | CAMERA | ACTION | SCRIPT BEAT`), and per-prompt cards with `HANDLES`, `PLAN / SHOTS / LENS / MOVEMENT / DURATION / ACTION`, a `FAILURE MODES` block, and the actual **Chinese Seedance prompt** to copy. English = director's spec on the left, Chinese = render prompt on the right.

**THE VIDEO LOOP (per shot)**
12. **Upload references first, then paste the prompt.** Establish a fixed reference index (`@image1` = character, `@image2` = location two-view, `@image3` = Polaroid, etc.) so the `@image` handles auto-bind on paste. Reference order = description order (Roko described first → `@image1`). If you add/remove a reference after pasting, **re-paste the prompt** to re-bind the handles.
13. **Render with Seedance 2.0** at **21:9 / 1080p (2016×864) / 15s / batch of 4–8**, audio On. ~135–165 credits per 15s clip; ~540 credits per 4-batch.
14. **Skim, don't watch.** Judge a batch by composition first; only watch the whole clip if composition is right. If >half a batch shares one defect, STOP — the prompt is wrong; fix it in Claude, don't keep batching.
15. **Refine by addressing Claude by prompt ID** ("for prompt 21C, …"). Claude edits in place. When a prompt gets long and self-contradictory, **scrap it and rebuild from scratch** rather than patching.
16. **Edit as you go** in DaVinci Resolve Studio 20: drop promising clips on the timeline immediately, cut on motion, use L-cuts, trim to the usable 4–5 seconds. Build the timeline with **gap placeholders** for unmade scenes (assembled out of order).
17. **Post pass:** color grade, add missing SFX, keep the voices from the source footage, lay one unified music bed (Seedance's self-generated music is muted/discarded). Resolve's AI audio tools (Voice Isolation, Dialogue Leveler, Music Editor) handle the diegetic-vs-score mix.

**PRODUCTION CADENCE:** Week 1 = generate the full 80 minutes; Week 2 = refine key moments. Generate broad first, polish later.

---

## 3. Every Tool / Model / Feature with Exact Settings

### Models & apps
| Tool | Role | Exact settings shown |
|---|---|---|
| **Claude (Opus 4.7)** | Cinematographer / prompt-engineer / agentic prompt-file manager | Model selector "Opus 4.7" throughout. Skill `shotlist-builder` (trigger "Slash command + auto," last updated May 2 2026). Claude "edited a file, ran a command, read a file" = it has file/CLI tooling wired in and maintains the shotlist as an HTML artifact. |
| **Nano Banana Pro** (Google image model inside Higgsfield) | All environment/set + prop stills, image edits | Quality **4K**; Size **6336×2688** (21:9) or 16:9; **batch 4/4**; image batch ≈ **16 credits**. Known failure: **plasticky texture**. |
| **GPT Image 2** ("GPT Image 2.0") | Secondary image-edit model, run in parallel | Quality **High**; Size **2688×1152**. "Good at edits" but trended too dark and broke faces on long edit prompts. |
| **Soul Cinema** | Loose-look batch image exploration ("no fixed image in mind") | Type a loose prompt, batch many, pick favorites. |
| **Cinema Studio** | A cinematic still feature (used for a samurai asset) | Per-asset metadata: Feature "Cinema Studio Image," Camera "Premium Large Format Digital," Lens "70s Cinema Prime." |
| **Seedance 2.0** ("Seedance 2") | The image-to-video model — all motion | Aspect **21:9** (cinema; "because we're showing this on the big screens"), Quality **1080p**, Size **2016×864**, Duration **15s**, **batch 4 (or 8)**, audio On. Per-batch GENERATE = **540 credits**; per-clip header seen at **165 credits**. ≈ 135–165 credits / 15s clip. |
| **DaVinci Resolve Studio 20** | NLE / assembly / audio | 24fps timeline. AI Voice Isolation, AI Dialogue Leveler, AI Music Remixer, AI Music Editor, Equalizer (bands 97/117/239/1.2K/6.0K/19.0K Hz). Bin "Seedance 2.0," clips named `21A_1.mp4`, `21C_1.mp4`, etc. |
| **Photoshop** | Composite individual Polaroids into the photo-wall prop | — |
| **Higgsfield Collab** | 15-person multiplayer workspace | One project per scene group ("Scenes 21&23"). Share: Invite by email, Copy Link, Viewer/Collaborator roles, Approval-required vs Anyone-can-join, Visible-on-community, Viewers-can-send-messages. Preserves **assets + inputs + prompts + which tool made each image** (provenance). In-app comments, chat, **video call**. Real project "HELL GRIND: MOVIE" = 22 members. Failed gens show "Failed — Credits refunded." |
| **Higgsfield per-asset edit chain** | Polish without re-generating | Overview, Upscale, Enhancer, Relight, Inpaint, Angles/Outpaint/Reframe; plus Animate (→ I2V), Publish, Open in, Reference, Download, Recreate, Video edit. |

### Global render spec (the shotlist header)
**Format 21:9 · 24fps · 8K IMAX · Default duration 15s per prompt · Engine Seedance 2.0.**

### The Seedance prompt cap
- **Hard cap ~3,000 characters per prompt** (at launch). Prompts are written in **Chinese**: 1–2 chars per concept vs 5–10 in English, so far more shot detail fits under the cap. (Verify current cap before relying on 3,000.)

---

## 4. FULL Verbatim Prompt Library (sources labeled)

> Two prompt families exist: (A) the **English STYLE PREFIX** shown live on the team canvas, and (B) the **Chinese Seedance/Nano-Banana prompts** the `shotlist-builder` skill produces. Both reproduced verbatim. Source tags: `[CANVAS]` = team canvas on screen; `[CLAUDE]` = Claude output on screen; `[SKILL]` = extracted from the downloaded skill reference docs; `[HIGGSFIELD]` = prompt body in the Higgsfield composer.

### 4.1 The team STYLE PREFIX (English) `[CANVAS, w01]` — applied to EVERY prompt
```
STYLE PREFIX
Style: 8K IMAX. Photorealistic - no 3D render, no game engine, no game-cutscene aesthetic.
Cinematography: Emmanuel Lubezki x Roger Deakins.
Lighting: Natural light only - contre-jour backlight, camera on shadow side, atmospheric haze throughout. Key light from sky and windows only.
Color: 60:30:10 - dominant / secondary / accent.
Camera: Physical cine lens. 180-degree shutter motion blur.
Skin: Pore-level realism - vellus hair, asymmetric moles, capillary flush, pore-shadow matching on-set light.
Acting: Hollywood - micro-pauses before reactions, precise eye-line, wet living eyes with catch-lights, visible breath and chest rise.
Physics: Gravity and inertia respected - mass has real weight, correct contact shadows. No floating props.
Composition: Rule of thirds + golden ratio. Every person moving from frame one.
Continuity: Characters, props, environment identical across every cut. No identity drift.
Technical: 24fps smooth motion. 8K detail. No jitter.
Audio: Environmental SFX only. No music. No subtitles.
```

### 4.2 The canonical Chinese STYLE BLOCK `[SKILL]` — translated version of 4.1, appended to EVERY prompt
```
风格：8K IMAX。超写实——禁3D渲染，禁游戏引擎，禁游戏CG过场质感。摄影：Emmanuel Lubezki × Roger Deakins。灯光：⚠️严格仅使用场景内实际存在的光源（practicals）。禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。摄影机始终在人物的阴影侧（shadow side）拍摄。全程大气薄雾haze——禁止可见光束（god rays）。色彩：60:30:10——主色/辅色/点缀色。镜头：物理电影镜头。180°快门运动模糊。皮肤：毛孔级写实——汗毛、不对称痣、毛细血管潮红、毛孔阴影匹配现场光源。表演：好莱坞级——反应前微停顿、精准视线、湿润活眼带眼神光、可见呼吸和胸腔起伏。物理：重力惯性真实——质量有真实重量、正确接触阴影。禁漂浮道具。构图：三分法+黄金比例。每人从第一帧开始运动。连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。技术：60fps流畅运动。8K细节。禁抖动（除手持呼吸感）。音频：仅环境SFX。禁音乐。禁字幕。
```
> NOTE: the skill's canonical block says `60fps`; the team explicitly overrode this to **24fps** for the film ("24fps not 60fps"). The on-screen Chinese footer in w16 reads: `**24fps**——必须严格 24 帧每秒电影帧率。禁止 30fps，60fps 或任何视频帧率。` ("strictly 24fps; NO 30fps, NO 60fps").

### 4.3 Universal practicals-only lighting rule `[SKILL]`
```
灯光：⚠️严格仅使用场景内实际存在的光源（practicals）——屏幕、显示器、办公舱内部灯光、窗户、实用吊灯/台灯等。
禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。
摄影机始终在人物的阴影侧（shadow side）拍摄——面部自然受光但从较暗的一侧取景，practicals环境光照亮脸部轮廓和眼神光（catchlight）。
全程大气薄雾haze增加空气质感——禁止可见光束（god rays）。
```

### 4.4 Screen-glow / blue-spill suppression append `[SKILL]`
```
⚠️禁止屏幕/显示器向环境投射可见蓝色光芒——屏幕仅作为背景元素发光，不作为主光源。
⚠️禁止蓝色色溢（blue spill）打在人物皮肤和服装上。
```

### 4.5 Color 60:30:10 + mood substitutions `[SKILL]`
```
色彩：60:30:10——主色/辅色/点缀色。
```
- Cold conflict/tension: `色彩：60:30:10——冷蓝/混凝土灰/红色点缀。`
- Warmth/intimacy: 60% warm tungsten / 30% deep brown / 10% amber
- Danger/panic: 60% deep red / 30% black / 10% sodium orange
- Sci-fi/tech: 60% black / 30% cool grey / 10% accent (purple/cyan)

### 4.6 Scene-type lighting variants `[SKILL]`
**Night interior, natural light only:**
```
灯光：夜景——室内全部灯光关闭，禁任何室内光源（禁灯、禁台灯、禁屏幕光），整个空间唯一的光来自窗外城市夜景透过窗户洒入的冷蓝光。摄影机始终在人物的阴影侧拍摄。
```
**Day exterior:**
```
灯光：仅自然日光——硬阳光+大气散射，摄影机始终在人物的阴影侧（shadow side）拍摄，contre-jour逆光从天空方向，禁反光板、禁补光、禁柔光箱。全程大气haze增加深度。
```
**Night exterior:**
```
灯光：仅实际街灯、车头灯、店铺霓虹反射、路灯。无任何摄影补光。摄影机在人物阴影侧。全程城市haze。
```
**Warm interior (lamps on):**
```
灯光：仅室内实际灯光——温白色台灯、吊灯、暖色practicals。摄影机始终在阴影侧。无任何外部补光。haze轻微。
```

### 4.7 Headers / footer / wide-lens distortion append `[SKILL]`
```
多机位剪辑（multi-shot）。          ← prepend for prompts with internal 【镜头N】 cuts
单镜头（one-shot，无剪辑）。         ← prepend for continuous one-ers
15秒。21:9。                         ← closing footer on EVERY prompt
禁光学畸变——禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形，画面线条必须笔直，构图平整。   ← append for lens 35mm or wider
```

### 4.8 Universal warning header `[SKILL]`
```
⚠️空间布局 / 人物位置：[reference top-down schema]
⚠️对白规则：一句台词=一个镜头——每个角色的台词严格只出现在该角色的特写镜头内。
⚠️本视频严格只有N个镜头——禁止添加额外镜头。
```

### 4.9 Standard forbid block `[SKILL]`
```
禁3D渲染。禁游戏引擎、禁游戏CG过场质感。禁正面光、禁侧面补光、禁反光板、禁柔光箱。
禁LED灯带、禁霓虹。禁屏幕蓝光溢出。禁可见光束（god rays）。禁光学畸变、禁桶形畸变、禁鱼眼。
禁漂浮道具。禁身份漂移。禁抖动（除手持呼吸感外）。禁音乐。禁字幕。
```
English-default forbidden line `[SKILL]`:
```
禁3D渲染，禁游戏引擎，禁游戏CG过场质感，禁霓虹，禁过饱和色，禁HDR感。
```

### 4.10 Per-shot block scaffold (multi-shot internal cuts) `[SKILL]`
```
【镜头1】
机位：35mm广角，全景wide shot。⚠️持续时间⚠️严格约0.3-0.5秒（split-second flash establishing shot）。
背景：[location detail]. 动作：[step-by-step].
⚠️0.3-0.5秒后⚠️立刻硬切（hard cut）到镜头2——无过渡、无淡出、无停留。

【镜头2】（紧接镜头1硬切而来）
机位：⚠️85mm长焦，⚠️F1.4极浅景深，⚠️@image1侧面紧凑特写。
摄影机运动：[handheld / dolly / static + camera-emotion sync clause].
背景：[detail]. 动作：[step-by-step].
⚠️⚠️⚠️微表演细节（actor performance micro-beats）：- ① … - ② … - ③ …
```

### 4.11 Camera-move → emotion clauses `[SKILL]`
- **Anger/tension:** `摄影机不安、紧张——画面有较明显的呼吸式漂移、上下微抖、左右轻摆。手持摄影，画面带有不规则的呼吸节奏。禁稳定器。`
- **Calm/control:** `摄影机平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。手持摄影但呼吸感极微。禁稳定器。`
- **Sadness:** `摄影机缓慢、低位手持——呼吸节奏放慢，画面有极轻微的下沉感。`
- **Shock:** `镜头开始严格静止——0.5秒后开始极缓慢推进/拉远（push-in/pull-out），整段移动距离不超过15厘米。`
- **Action:** `60fps流畅运动，180°快门运动模糊，禁止超出快门范围的拖影。`
- **Final beat/verdict:** `严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。所有人物位置冻结。时间静止。`

### 4.12 Phased camera clause (emotion changes within one take) `[SKILL]`
```
⚠️镜头开始（步骤①②阶段，Roko怒气）：摄影机⚠️明显手持、不安、紧张——画面有明显的呼吸式漂移、上下微抖、左右轻摆。
⚠️随Roko情绪逐步缓和（步骤③④⑤）：摄影机的不安⚠️逐渐减弱——呼吸式漂移幅度变小，左右晃动减少，画面开始稳定。
⚠️镜头结尾（步骤⑥⑦，Roko稳定）：摄影机⚠️变得平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。
```

### 4.13 Copy-paste shot templates `[SKILL]`
**ECU dialogue (85/100mm F1.4):** `机位：⚠️85mm（或100mm）长焦，⚠️F1.4极浅景深...构图严格"额头到下巴填满画幅"...⚠️摄影机⚠️严格手持，全程明显的呼吸式漂移...⚠️主动跟随[Character]的脸部运动。背景：⚠️完全虚化为模糊色块和柔光斑。`
**Prop insert (focus-locked):** `机位：50mm/85mm 大光圈定焦，⚠️F1.4极浅景深，⚠️焦平面从镜头第1帧到最后1帧严格锁定在[object]上——绝对禁止焦点漂移、rack focus、autofocus跳变。⚠️dolly out运动幅度极小：整个X秒内总位移仅约10-15厘米。禁zoom。`
**Wide flash (split-second):** `机位：35mm广角，全景/远景。⚠️持续时间⚠️严格约0.3-0.5秒...⚠️立刻硬切（hard cut）到镜头2。`
**Top-shot freeze finale:** `机位：严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。动作：所有人物位置冻结。时间静止。`

### 4.14 Handle declaration (head-to-toe per prompt) `[SKILL]`
```
@image1 (Roko) — 混血亚裔白，深色中长湿发贴额碎刘海，发梢滴水，淡小胡，鼻梁红创可贴微潮，左颊痣，黑紧身T恤肩部和上背湿透贴身，军绿腰带，黑工装裤大腿和裤脚湿痕，黑靴湿润，红手套微潮，腰间战术包，右腰挂红色小泰迪熊挂件，左前臂纹身，面部薄水雾。
```
Static pose-reference (NOT a frame):
```
@image7 — ❌NOT A VIDEO FRAME❌ 此图仅用于提取@imageN的身体姿势角度数据。⚠️@image7是静态姿势参考——禁止将@image7渲染/复制/再现为视频的任何一帧。
```

### 4.15 Dialogue rules `[SKILL]`
Base: `⚠️对白规则：一句台词=一个镜头——每个角色的台词严格只出现在该角色的特写镜头内。`
Interruption: `⚠️例外（对白打断）：第N镜头中[A]说"…——[word]"⚠️被第N+1镜头中[B]的台词强行打断——硬切发生在[A]说"[word]"中间。`
Sharp inhale: `镜头第一帧时[B]通过鼻孔大幅度急吸气（sharp inhale）——抓取空气准备打断。`
Line addressing: `严格朝向 [character X] 说（视线、声音方向都明确指向 [X]）。`

### 4.16 Background-activity callouts `[SKILL]`
Populated: `环境活动（匹配@image6）：⚠️背景必须充满大量活动的工作人员——禁止空旷背景。多名白衬衫分析员…快速打字…弯腰核对屏幕数据…银色铰接机械臂全程持续运动。`
Quiet: `完全寂静——禁背景音乐、禁画外人声。仅环境SFX：远处城市低频嗡鸣、暖气管道轻响、湿靴踩在拼花地板上的回响。`

### 4.17 Failure-mode counter rules `[SKILL]`
```
连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。      ← identity drift
禁止蓝色色溢打在人物皮肤和服装上                          ← light spill on skin
禁光学畸变——禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形   ← wide distortion
禁漂浮道具                                                ← floating props
禁止可见光束（god rays）                                  ← volumetric beams
画面带有机呼吸感微晃                                       ← handheld that doesn't go wild
⚠️本视频严格只有N个镜头——禁止添加额外镜头                  ← spurious cuts
⚠️焦平面严格锁定在 [object]——绝对禁止焦点漂移、rack focus、autofocus跳变   ← focus drift
```
Rule-replacement: `⚠️替换规则：原规则[X]替换为新规则[Y]——[reason]。`

### 4.18 Micro-beat performance catalog (verbatim, by emotion) `[SKILL]`
**Anger/rage:** 颊部咬肌可见搏动 · 颈动脉脉搏可见 · 太阳穴血管浮起 · 鼻翼在重音词扩张 · 瞳孔收缩 · 眼角外缘收紧（非廉价眯眼）· 高潮不眨眼 · 眉骨/鼻翼微汗珠
**Anxiety:** 喉结上下吞咽 · 台词前短促浅吸气 · 舌头舔润干燥下唇 · 下唇轻微内收 · 脸颊毛细血管充血泛红 · 关键词瞳孔扩张 · ⚠️除非说明否则不哭
**Sadness (no tears):** 眼角外缘下垂 · 眼睛湿润带眼神光——但⚠️不流不淌不闪烁 · 眉头中央皱起 · 嘴唇轻微颤抖 · 头部微微低垂
**Control/calm:** 平稳均匀呼吸 · 手指放松 · 缓慢均匀眨眼 · 下颌微抬 · Duchenne微笑⚠️逐渐建立
**Heaviness:** 双肩下沉 · 头部微下垂 · 深缓呼吸 · 声音更低沉更闷 · 头部轻微侧倾5–15°
**Shock/freeze:** 身体冻结0.3-0.5秒 · 瞳孔扩张 · 嘴唇微张无声 · 延迟急促鼻吸气 · 眼睛锁定触发源无眨眼
**Suppressed:** 每块面部肌肉对抗涌上的情绪 · 咬肌慢慢收缩 · 喉结延迟用力吞咽 · 眼眶积聚泪水泛光但泪不落 · 缓慢深控吸气胸腔起伏 · 下颌微抖一次立刻收紧
**Surprise variants** (positive / shock / disbelief / + joy): eyebrow raise, lips part, pupil dilation ~0.3s; sharp mouth inhale + freeze + hand to chest; slow blink + head tilt + one eyebrow; catchlight intensifies + smile builds gradually.

### 4.19 On-screen STYLE PREFIX restatement (the directors' two critical parts) `[CANVAS/SPOKEN, w01]`
> "The two most important parts are **lighting** ('natural light only, key light from sky and windows only') and **audio** (Seedance gives only one audio track and self-adds music in emotional moments, which can't be separated in post — force **environmental SFX only, no music, no subtitles**; music is added in the edit)."

### 4.20 Live still prompt — Old Apartment location plate `[CLAUDE, w02/w03]` (verbatim, the upstream spec)
```
A wide photographic interior shot of a lived-in city apartment at late night. 8K IMAX, photorealistic, no 3D render, no game engine look. Camera placed in the back corner of the living room near the hallway entrance, shooting across the room toward the front wall — wide angle (24-28mm equivalent), horizontal 16:9 frame, eye-level, the full apartment legible in one frame.

LAYOUT (must match exactly):
- FRONT WALL (facing camera): entirely covered, salon-style, in a dense cluster of 14-18 framed posters and prints — band posters, art prints, film posters, polaroids and photos pinned among them, slightly off-grid, mismatched frames (black, wood, thin gold), packed edge to edge.
- Centered against that front wall: a low wooden TV stand with a flat-screen TV (OFF, screen black). A game console, a couple of books, a ceramic mug.
- CENTER of the room: a large L-shaped sectional couch in worn olive-green fabric, facing the TV (back of the couch toward camera). Throw blanket, cushions. Low coffee table with magazines, a half-empty glass, a closed laptop.
- LEFT side: two tall vertical windows side by side, floor-to-ceiling, industrial steel-frame, slightly dirty glass.
- RIGHT side: a very small galley kitchen along the right wall — single short counter, stainless-steel sink, two-burner gas stove, a small white fridge (magnets, a couple of photos, a handwritten sticky note on the door), narrow open shelving above. No island, no table.
- BEHIND camera (implied): the hallway to the entrance door.
- Dark wood plank floor throughout. Warm off-white walls, slightly yellowed.

ATMOSPHERE:
- Light atmospheric haze throughout the room — soft, even, just enough to give depth and catch the window light. No god rays, no visible beams, no fog density — only thin air-quality haze that softens the deep background.

LIGHTING (critical):
- The apartment is UNLIT — no lamps, no overhead lights, no screens on. The only light source is the city outside, spilling cold blue-white light through the two left windows. That light rakes across the floor and front of the couch from camera-left, leaving the poster wall, hallway, and far corners in deep shadow. Faint warm red spill on the window glass from neon signs across the street.

CITY OUT THE WINDOWS (must match the reference plate, NIGHT version):
- Dense Hong Kong / Kowloon-style high-rise apartment blocks, white facades with vertical red painted stripes, neon-red Chinese characters glowing on building faces (e.g. 館, scattered red signage), an elevated concrete overpass with handrail at mid-frame height, tangled overhead wires crisscrossing between buildings.
- NIGHT version: dark blue sky, building windows lit warm yellow at random, glowing red neon, street lamps on, few cars.

STYLE:
- Photographic, lived-in, slightly dusty, scuffed floor, fingerprints on the fridge, faded poster edges. Pore-level material realism.
- 60:30:10 color: dominant warm muted off-white walls + dark wood floor / secondary cold blue city light / accent red neon spill.
- No people in frame.
- Physical cine lens, natural look, no fisheye, no barrel distortion, straight architectural lines.
- 8K detail, 16:9.
```

### 4.21 Live image-EDIT scaffold (KEEP UNCHANGED / OUTPUT) `[HIGGSFIELD, w04]`
```
Edit this exact apartment image. KEEP the entire layout, geometry, color blocking, furniture positions, posters, hallway, windows, curtains, rug, TV, blue L-couch, and city view 100% identical to the source.

KEEP UNCHANGED:
- Camera angle, lens, framing
- All furniture positions, sizes, colors
- Red wall + poster cluster (do not move or alter the posters)
- Blue L-couch, throw blanket, cushions, coffee table contents
- Yellow fridge, kitchen, sticky note, magnets
- Hallway geometry — narrow rectangular doorway, full ceiling height, no arch
- Curtains (full-length, off-white linen, pulled to the sides)
- Grey rug position and pattern
- Wood floor texture
- Posters stuck to the strip of wall between the windows
- City building silhouettes and the elevated overpass — only their darkness/exposure changes, not their position or shape

OUTPUT:
- Same aspect ratio as source, photographic, 8K detail, no 3D render look. Final image should feel like a single frame from a Lubezki-shot late-night drama — colder, deeper, grainier, with the lived-in industrial pipe detail overhead.
```

### 4.22 Live film-grain + crushed-blacks spec `[CLAUDE, w05]`
```
CRUSHED BLACKS: Push shadow regions deep. Hallway near pitch-black. Under coffee table, behind couch, room corners — all crushed with minimal detail. Maintain detail in lit areas. Increased contrast.
FILM GRAIN: Fine 35mm-style film grain across the entire image — natural, organic, slightly heavier in shadow areas. Not digital noise. Feels like Kodak 5219 / 500T pushed one stop. Subtle but present.
STYLE: Mood: late-night solitude, quiet apartment, Lubezki x Deakins x Fincher color reference.
```

### 4.23 Live Seedance video prompt — fridge macro Polaroid pull (21D) `[CLAUDE, w15]`
```
PROMPT 21D — Extreme close-up macro reveal across the fridge → Roko pulls the NOV 14 Polaroid
PLAN: XCU MACRO TRACKING | SHOTS: 21.6 (single continuous) | LENS: 100mm macro | MOVEMENT: Slow lateral macro tracking + static | DURATION: 15s
ACTION
Single continuous take. Extreme close-up macro on the surface of the pale-yellow fridge door. Camera moves slowly from right to left along the fridge surface, pausing briefly on each Polaroid to let it come into critical focus before drifting on — like an eye reading the photo wall. Faces of the four crew pass in and out of focus, the Misfits sticker, magnets, the blue "Food in the fridge <3" sticky note. The camera arrives at the NOV 14 Polaroid (@image4) at the leftmost position. The moment it lands, Roko's right hand (in black tactical gloves per character sheet) immediately enters from frame left. Fingers tremble slightly. He pinches the bottom edge and pulls the Polaroid DOWNWARD out from under its two top magnets. The magnets stay stuck to the fridge — only the Polaroid releases. The photo bends and exits frame down-left in his hand. Camera holds. The two magnets remain alone on the empty pale-yellow surface.
```
Chinese hard-constraint excerpt: `Roko 的手必须从画面左侧进入(不是右侧、不是从下方…)…如果手从右侧或其他方向进入，立即重新生成。Roko 的双手必须戴黑色战术手套。` ("Hand MUST enter from frame-left, not right/below; if it enters from any other direction, regenerate immediately. Both hands MUST wear black tactical gloves.")

### 4.24 Live Seedance video prompt — the breakdown (23A) `[CLAUDE, w17]`
```
PROMPT 23A — Match-cut from flashback — Roko on the floor against the fridge, the break
PLAN: PROFILE MS | SHOT: 23.1 (single continuous) | LENS: 50mm | MOVEMENT: Static | DURATION: 15s | tag: MATCH-CUT FROM SCENE 22
ACTION
Match-cut from end of Scene 22. Roko is now on the floor, sitting with his back against the fridge, knees drawn up, the Polaroid (@image3) loose in his black-gloved hands on his thighs. Camera planted on the LEFT side of him, framing his profile in medium — fridge surface as the wall behind him at frame right. Cool moonlight only, no lamps. The flashback warmth bleeds out in the first 1.5s, the cold present recoheres. He stares at the photo. His lower lip starts to tremble — small, involuntary. A tear runs close. Then he tips his head back and hits it once against the fridge — a dull, blunt impact. Then again. Then he breaks. Real sobs, shoulders shaking, head still against the fridge, photo still in his hands.
```

### 4.25 The NSFW-sanitizer transform (Claude's verbatim "Here's what I changed") `[CLAUDE, w13]` — highest-leverage artifact
```
Removed the kiss description — The biggest trigger was describing the photo content directly: "Lulu kissing Roko on the cheek" + "in bed" + "white pillows + quilt." That combination of physical contact + bed setting reads as romantic intimacy to safety classifiers. Now the prompt simply says "a friend group photo on NOV 14 with Lulu and Roko as friends" and instructs the model to use @image4 directly as the visual content of the Polaroid rather than re-describing what's inside it. The image reference does the work; the prompt doesn't try to verbalize what's inside.

Reframed the relationship as friendship — Added '作为朋友' (as friends) language explicitly. Made it clear these are friend-group photos — generic platonic context throughout.

Toned down the wet clothing language — "soaked through clinging to body" became "shoulders and upper back darkened to show it was caught in the rain." Same visual result, no clinging-fabric language.

'Don't regenerate the image content' instruction — Added explicit direction to use @image4 as-is rather than describing or recreating it. This offloads visual content to the handle and removes any need for the model to generate or describe what's inside the Polaroid.

The shot logic, camera movement, and emotional beat are all preserved — only the language around the photo content and wet clothing was cleaned up.
```

### 4.26 Live dictation prompts to Claude (verbatim user inputs) `[CLAUDE, multiple windows]`
- Invoke: `/shotlist-builder I want a shotlist for scenes 21 and 23 (skip 22).`
- Location: `The apartment needs to be in this city (you can see the same buildings from the window). I need a wide living room, with a couch in the center. On the wall there are a bunch of posters. There are 2 windows on the left side, on the right side there's a hallway that leads to the entrance. Along the hallway I want 2 doors on the left, and 3 doors on the right. and there's a small kitchen on the right`
- `I just need a one view image`
- Set dressing: `I want the front wall to be red, the couch blue, the fridge yellow, colder light, light atmospheric haze`
- `Edit the previous prompt again. Add a hallway on the right side. 2 doors on the left, 3 doors on the right along the hallway. Add a couple posters on the wall on the left, between the windows. Add really small curtains on each window. Add a gray rug under the table and the couch. Keep the rest the same.`
- Detail-decay guard: `Edit the previous image again, the skateboard should be leaning against the wall and not the couch. The pipes should be on the ceiling`
- Polaroid: `Give me a prompt for the polaroid with Roko and Lulu. I'll be uploading the character sheets for the faces, but I want you to describe the clothing in the prompt.`
- Photo wall: `Give me a bunch of prompts to generate different polaroids with these characters. Describe their clothing as well, so that they are not wearing the same thing in each image`
- Reference-not-describe: `I'll be attaching the apartment, so you don't need to describe it in every prompt.`
- Build: `now build the shotlist`
- Two-column: `Make the shotlist 2 columns. on the left side should be the description of the scene/prompt, and on the right the prompt itself.`
- Continuous-shot fix: `defining what happens at each second is forcing seedance to do cuts. Just define as one continuous shot`
- Spatial pin: `for prompt 21B, i want just 1 continuous shot, camera follows him from behind as he walks in. In the current version, he is not walking in from the right place. The hallway is in the top right corner of the top panel. Describe`
- Emotion-as-context: `he's very upset and heartbroken` → Claude escalated to `心碎的步速 / a heartbroken pace` … `慢到几乎不像在走路，更像是被悲伤拖着前行 / so slow it barely reads as walking, more like being dragged forward by grief`
- Rebuild-from-scratch: `for prompt 21C, scrap the whole prompt and start from scratch. I need a continuous shot where Roko walks into the room, he's heartbroken, the place is familiar, he walks very slowly to the middle of the room, stops and looks around. The camera starts from next to the window on the right, pans left following Roko and then pushes in towards him`
- Architecture anchor: `Be super specific about where the camera starts from, it's right next to the fridge, we can barely see the fridge on the right side of the frame. And it's deep inside the room.`
- NSFW debug: `The prompt threw an NSFW error, fix the prompt`
- FPS fix: `The video must be 24FPS. Make sure to keep the style prefix I gave you at the beginning. The camera moves right to left. And he reaches for the Polaroid slower`
- Minimal image edit (the one that worked): `Add the polaroid from [Image 1] to the fridge in [Image 2]. Keep everything else the exact same`
- Wrong-side fix: `The camera is on the left side of the fridge`

### 4.27 Verbatim rendered text on assets `[HIGGSFIELD]`
Sticky note: `food in the fridge <3` · Polaroid date: `NOV 14` / `Nov 14` · Polaroid captions: "still here," "before the day," "MOVIE NIGHT," "my girl," "fixing the bike again," "after the shower," "JAX +1," "girls only," "1000th rep," "our song."

---

## 5. Pro Tips, Tricks & Consistency Techniques

**The two-brain method (the spine of the whole video)**
1. **Claude = cinematographer, Higgsfield = camera.** Never hand-write prompts. Dictate intent in plain English; Claude authors the dense, structured, render-ready prompt. The host explicitly "doesn't even read the prompts" — they're too long; he batches and fixes in natural language.
2. **One skill invocation, full-thread context.** Invoke `/shotlist-builder` once; talk plainly thereafter.
3. **Address shots by stable ID** (21A, 21C, 21D). "For prompt 21C, scrap the whole prompt" → Claude knows exactly which block to rewrite. IDs are the addressable unit of iteration.
4. **The living HTML shotlist = a prompt database.** English director's spec on the left, Chinese render prompt on the right; per-prompt `HANDLES` + `FAILURE MODES` blocks. Track and re-tweak any clip later.

**Consistency (identity / set / props)**
5. **Locked STYLE PREFIX + CHARACTER PREFIX** inherited by every generation kills identity drift across a 15-person team. The single biggest consistency lever.
6. **Named reference-handle system (`@image1…@imageN`)** mapped to specific images, **re-used across consecutive shots.** Reference order = description order. Define each handle head-to-toe in the prompt.
7. **Upload references BEFORE pasting the prompt** so handles auto-bind; **re-paste the prompt** any time you add/remove a reference (binding breaks otherwise).
8. **Upload references SEPARATELY, not as a montage** — the model holds each element's identity under heavy zoom.
9. **Match the reference STATE to the story beat** — fridge-WITH-Polaroid vs fridge-WITHOUT; the single biggest continuity lesson. Keep `<character>_<age>.png` variants.
10. **Prune confusing references** — fewer, on-point refs beat more refs; drop the photo-wall ref from a tight fridge shot.
11. **Location bible = the same set from multiple angles**, composited into one plate, so every shot gets full geography.
12. **Reference-as-words for spatially-weak image models:** upload the location plate to the *text* model, have it describe the city in words, feed the words to the image model — never the image (Nano Pro composites it literally).

**Anti-AI realism**
13. **Motivated practical-only lighting + camera on the shadow side + contre-jour backlight + atmospheric haze.** "Natural light only, key from sky and windows only" is the host's definition of cinema vs slop.
14. **Pore-level realism + Hollywood micro-acting tokens** (vellus hair, asymmetric moles, capillary flush; micro-pauses, wet living eyes with catch-lights, visible breath/chest rise).
15. **Name real DPs** (Lubezki × Deakins, +Fincher for color) instead of "cinematic."
16. **Lived-in dressing as narrative ("lore"):** scuffs, dust, fingerprints, revealed ceiling pipes, **Kodak 5219/500T film grain pushed one stop (not digital noise)**, crushed blacks, a skateboard "because they're skaters."
17. **60:30:10 color budget** with per-object color when a plate reads "boring" (red wall + blue couch), then a global temperature grade.
18. **Bounded haze:** "thin air-quality haze, no god rays, no visible beams, no fog density."
19. **Lock motion params:** 24fps + 180° shutter (NOT 60fps), physical cine lens, no fisheye/barrel distortion, straight architectural lines.

**Performance & camera direction**
20. **Direct EMOTION, not actions.** "I'm not describing exact actions, but the emotions they should feel." Blunt label ("Roko is very upset") + involuntary micro-beats ("lower lip trembles," "first sob at second 11"). Feeding emotion changes pacing and performance, not just look.
21. **Tune action-verb intensity** ("smashes" → "hits") when motion over-fires.
22. **Anchor the camera to FIXED ARCHITECTURE, never movable props.** Tell it "left of the fridge" and it moves the *fridge*; anchor to a window/wall/hallway it can't cheat. Disambiguate the reference object ("left of *the fridge*," not "left of Roko").
23. **Decouple camera position from facing direction** — state both as separate clauses.
24. **Name precise camera grammar** ("parallel tracking," "dolly push-in," "pan only / rotate in place" vs "track/glide").
25. **Coordinate-anchor ambiguous geography:** re-upload the reference AND say "the hallway is in the top-right corner of the reference sheet."
26. **One motion per shot** — handshake + rise + push-in overloads an emotional beat.
27. **One shot per prompt — never cram** two intents into one generation.
28. **Continuous shot ⇒ NO per-second beats.** Per-second "first 3s… next 3s…" structure forces Seedance to insert hard cuts. Write "one continuous motion." (The inverse: multi-shot cinema inside one 15s clip *requires* explicit beats and `【镜头N】` hard cuts.)
29. **Spatial blocking schema** (top-down) for any 2+ character or key-prop scene before prompting.
30. **Match-cut / scene-bridge handled INSIDE the clip** (e.g. "subtle exposure lift on the Polaroid border to bridge into Scene 22 — not a hard cut").
31. **Pull-back-from-a-breaking-character** = deliberate emotional grammar (giving the character space). Prompt the *meaning* of the move, then the mechanics.
32. **Embrace happy accidents** — Claude added an unrequested pull-out; he kept it.

**Stills-first economics**
33. **Perfect the still before spending video credits.** "Seedance grabs an image's imperfections and amplifies them in the video." Images are much cheaper — batch aggressively and cherry-pick.
34. **Fix the start image (keyframe), not the video,** when an object must be grabbed/used — ensure it exists in the keyframe (use an image-edit pass to add it).
35. **Minimal edit prompts beat verbose ones** for image edits (long edit prompts broke every face).
36. **Branch off the last-good render** instead of compounding edits (chained edits accumulate artifacts and degrade spatial layout). Edit the PROMPT, not the image.
37. **Regenerate-from-scratch (no reference) for big layout changes** — image-conditioned edits cling to old composition.
38. **When a long prompt degrades, rebuild from scratch** — accreted edits create internal contradictions and "overwhelm the model." Suspect length before content.

**Batching & triage**
39. **Skim, don't watch** — judge composition first.
40. **If >half a batch shares one defect, STOP and fix the prompt;** more batches just burn credits.
41. **Batch-size ramps with confidence:** 2 to validate camera/position → 4 → "splurge" once the prompt is directionally right and only variance remains.
42. **Pick on the strongest dimension** (acting/motion) and treat prop/location errors as separate fixable problems.
43. **Keep failed cells in the grid** ("one row per badge") so the layout stays aligned.
44. **Set a hard effort cap** ("we spent quite a bit of time… I'm going to move on").
45. **Every failed gen is training data** for the next prompt.

**Editing & post**
46. **Edit as you go, with temp music early** — know what's missing and how shots cut.
47. **Generate long (15s), trim short (4–5s usable).** The cut point is an edit decision, cheaper than another batch.
48. **Cut on motion** (head drop, camera move) to hide AI artifacts.
49. **L-cut** to carry diegetic sound across a cut.
50. **Timeline with gap placeholders** — assemble out of order.
51. **Frame-by-frame doubled-frame removal** to repair non-24fps clips (salvage hack only; loses audio + ~4s; B-roll only).
52. **Keep source voices; mute Seedance's self-generated music; lay one unified bed in post.** Resolve AI audio tools clean the mix.
53. **Two-stage selection** — keep top 1–2 candidates, let a separate lead editor pick the final.
54. **Cadence:** Week 1 generate all 80 minutes, Week 2 refine.

**Collab / team**
55. **Share the project/folder, not individual files** — preserves assets + inputs + prompts + which tool made each image. One project per scene group; granular role controls; in-app comments/chat/video call.

---

## 6. Pitfalls / Failure Modes / Credit-Burn Traps

**Credit burn**
- **~1% keep rate.** ~800 assets generated, 8 made the cut; ~1 of 64 video gens and ~1 of 100 images survive. Budget for ~99% waste.
- **72 generations for one 10-second shot** (the "easiest" pan-then-push ate the most time).
- **~100,000 credits scrapped** when the script changed (new location + dialogue) mid-scene. **Lock script before long-scene generation.**
- **Stale prompt text** left in the box bakes the wrong content into a batch — clear the box before pasting.
- **Spelling errors burn credits** when text is meant to render (handwriting/signs) — proofread.
- **Accidental batch of 1** — check the batch count.
- **Editing the wrong shot ID** (almost overwrote 21D thinking it was 21E) — verify the ID.
- **"Wrong dash" / paste into the wrong place** wastes a batch.

**Seedance-specific defects**
- **Spatial-awareness failures on entrances** — invented "15 doors," wrong-side entry, missed the key. Fix: camera INSIDE the room, simplify the beat, anchor to architecture.
- **Model moves the OBJECT instead of the CAMERA** (moved the fridge closer instead of the camera). Anchor to fixed architecture.
- **Wrong hallway / wrong orientation** even when position is right — coordinate-anchor + state facing separately.
- **Per-second beats force unwanted cuts** in a "continuous" shot.
- **Sub-24fps output** (~12–18fps stutter) even when 24fps requested — restate 24fps explicitly; treat as a known defect.
- **Object identity drift mid-clip** (fridge becomes a new white fridge; magnets become thumbtacks; magnet detaches when prop is pulled).
- **Wrong prop grabbed** — described "four people" matched the wrong Polaroid; reference by handle + pin its on-screen position with a "regenerate if it appears center/right" lock.
- **Held props / small photos / on-screen text are weak spots** — the hero Polaroid broke most often; check it first.
- **Geometry distortion** — "fridge is very long," "fridge doubled," subject "walks through the couch."
- **Speed/pacing overshoot** — "walking too fast / like he's on a mission," speed-ramp glitch; prompt "very slowly" + emotion context.
- **Camera doing too much** — combine moves and it overloads the beat.
- **Reference image over-constrains motion** — an over-strong location ref pins the opening frame and induces "sliding"; drop it AND say "reference for X will not be attached."
- **Missing prop in the start image** — model can't place/grab what isn't there.
- **Seedance ignores "no music"** and self-adds a soundtrack anyway — mute and re-score in post.
- **Restricted-content / NSFW rejections from the PROMPT, not the inputs** — kiss+bed+pillows reads romantic; "wet/clinging/soaked" trips clothing classifiers. Reframe platonic, "darkened from rain," offload content to `@imageN`. (Failed/restricted gens are **free — credits refunded.**)

**Nano Banana Pro / image defects**
- **Plasticky/CGI texture** — fight with pore-level realism + lighting keywords; never accept default smoothness.
- **Layout regressions across batches** — re-rolls silently drop previously-placed dressing ("lost the hallway again," "lost the posters"). Use a `KEEP UNCHANGED` block.
- **Model repaints things you didn't ask** — enumerate what stays put.
- **Detailed text prompts still drift layout** — over-generate and cull (~44 gens to lock a room).
- **Chained image-on-image edits accumulate artifacts** and break spatial placement — branch from the last-good render.
- **Over-describing appearance overrides an uploaded face reference** (invented new characters) — describe only clothing, or tag faces inline.
- **All-in-one collage destroys face consistency** (12-Polaroid wall came back "terrible") — generate each cell, composite in Photoshop.
- **GPT Image 2 trended too dark / broke faces on long edit prompts** — keep edit prompts minimal; model choice is per-result.
- **Aspect-ratio mismatch** — stale "16:9" in a pasted prompt while the UI is 21:9; the UI governs the crop.
- **GPT Image edit can silently no-op** — verify the edit landed.

---

## 7. All Numbers

| Metric | Value |
|---|---|
| Total project budget | **10,000,000 credits** (≈ $600K) |
| Day-4 / 4-day total spend | **4,441,352 credits** |
| Real-money spend (4 days) | **~$266,000** (on-screen "$266000"; spoken "~$260,000") |
| Total gens (4 days) | **48,336 images and videos** |
| Keep rate (shooting phase) | ~**800 assets → 8 final cut (~1%)** |
| Video gen yield | ~**1 of 64** make it; images ~**1 of 100** |
| Single hardest shot (21C) | **72 generations** for 10s of footage |
| Scrapped on a script change | ~**100,000 credits** (~2 min of footage) |
| VFX-equivalent traditional cost | **$15–20M** (Patrick Kalyn); The Mask director est. **min $5M** |
| Host's per-scene cost claim | **~$70,000** |
| Iterations to lock the apartment | **~44**; reverse angle est. **~20 more** |
| Team | **15 people generating** (+ DOPs, directors, writers, sound, editors); typical AI teams 3–4 |
| Timeline | **80-minute** film, **14 days**, **Cannes** target; this = **Day 4 / Episode 2** |
| Seedance clip duration | **15s** (internally split e.g. 6s+9s, 7s+8s) |
| Seedance aspect / quality / size | **21:9 / 1080p / 2016×864** |
| Seedance per-batch / per-clip cost | **540 credits / batch of 4** (≈135/clip); one header showed **165**; CLAUDE.md heuristic ≈150/clip |
| Seedance prompt cap | **~3,000 chars** (Chinese 1–2 chars/word vs English 5–10) |
| Nano Banana Pro still | **4K, 6336×2688** (21:9); batch **16 credits** |
| GPT Image 2 still | **High, 2688×1152** |
| Batch sizes | images **4** (one accidental 1); video **4 or 8** |
| Frame rate / shutter | **24fps / 180° shutter** (override skill default 60fps) |
| Color ratio | **60:30:10** |
| Polaroid prop | **~11cm × 8.5cm**, horizontal |
| References per shot | up to **5** (Roko, location, fridge, photo wall, Polaroid) |
| Claude model on screen | **Opus 4.7** |
| Skill last updated | **May 2, 2026** |

---

## 8. HOW WE REPLICATE AT EQUAL OR HIGHER LEVEL (mapped to our MCP / CLI / skill)

> Our advantage: we run **Opus 4.8** (a tier above the video's 4.7), have the Higgsfield MCP + `higgsfield` CLI, and can script the iterate-cull loop headless. The video's web-app friction (re-paste to re-bind handles, manual batch counting) we automate away.

**A. Build the `shotlist-builder` skill into our pipeline (highest value).**
- We already have the unzipped skill at `research/resources/shotlist-builder-unzipped/`. Port its **stateful 4-phase loop** as a project skill: (1) ingest screenplay → (2) emit a required-asset manifest with a fixed file-naming scheme → (3) wait for uploaded refs → (4) emit one shotlist with per-shot cards (`PLAN/SHOTS/LENS/MOVEMENT/DURATION/ACTION` + `HANDLES` + `FAILURE MODES`) and the render-ready prompt. Store as `NN_scene_video.txt` / a per-project `SHOTLIST.md`. Forbid collapsing phases.

**B. Adopt the STYLE PREFIX as a committed preset.**
- Save §4.1 verbatim as `playbook/STYLE-PREFIX.md` and §4.2/4.6–4.9 as a `playbook/seedance-style-block.zh.md`; prepend to every still/video prompt. Add the **24fps override** and the practicals-only/contre-jour/60:30:10/pore-level tokens to `seedance-cinematic`. This validates and extends our existing "NO MUSIC" footer rule.

**C. Stills with Nano Banana Pro, then I2V with Seedance 2.0 — via MCP.**
- Location plate: `mcp__claude_ai_Higgsfield__generate_image` model Nano Banana Pro, `quality:4k`, aspect 21:9, batch 4. Use `models_explore(action:'recommend')` to confirm the model id.
- CLI: `higgsfield generate create nano_banana_pro --prompt "$(cat 01_apartment_still.txt)" --quality 4k --aspect_ratio 21:9 --batch 4 --wait`
- Video: `mcp__claude_ai_Higgsfield__generate_video` model `seedance_2_0`, aspect 21:9 (or 9:16 for reels), 1080p, duration 15, references in description order. CLI: `higgsfield generate create seedance_2_0 --prompt "$(cat 21d_zh.txt)" --image roko.png --image apartment.png --aspect_ratio 21:9 --duration 15 --wait`.
- Upload refs once with `media_upload_widget` / `media_import_url`, capture each `media_id`, keep a `references.json` map of handle→media_id, pass the relevant subset in `params.medias[]`. **Re-use the same media_ids across consecutive shots.** Maintain pre/post-event prop variants.

**D. Encode the named-handle + continuity-footer + failure-mode discipline.**
- Every prompt: `@image1=character, @image2=location two-view, @image3=prop`; a **continuity footer** ("lighting must exactly match shots X — only cold blue moonlight, no practicals; wardrobe = black tactical gloves matching @image1, never bare hands"); and a **failure-mode block** with directional commands + regenerate triggers + one verifiable "anchor proof" (e.g. "right window frame must be in foreground").

**E. Ship the NSFW-sanitizer as a reusable pre-fire transform (§4.25).**
- Add to `playbook/PROMPTING-PLAYBOOK.md` next to IP rules: (1) reframe romantic/intimate → platonic ("as friends"); (2) "wet/clinging/soaked" → "darkened from rain"; (3) never describe a reference photo's contents — "use @imageN directly as the visual content." This dodges the classifier AND improves fidelity. Failed gens are credit-free, so re-fire without cost anxiety (but `generate list` first to avoid double-spend).

**F. Continuous-vs-multishot rule (correct our current default).**
- Our CLAUDE.md says "always break into 4–6 beats." Make it shot-dependent: timestamped `【镜头N】` beats ONLY for intentional multi-shot clips; for a oner, write "one continuous motion" and **omit per-second beats** (they force Seedance cuts).

**G. Two-stage prompting + reference-as-words.**
- Claude (Opus 4.8) authors structured prompts; for spatially-weak image models, run a **vision pass** (Claude reads a client's location photo) → emit a *textual* description → feed text to `generate_image`. Never pass a location image as a `medias[]` reference to a spatially-weak model. (Face/character refs still go in via `higgsfield-soul-id`.)

**H. Automate the batch-and-cull harness.**
- Fire 4 (ramp to 8) `generate_video` variants, poll `job_status`, surface keyframes via `job_display` / `reveal_generation` / `show_generations`, score against a fixed checklist (prop intact — check the hero photo first; correct camera side; subject distance; no doubled figures; correct open/closed prop state). Auto-reject + re-fire on shared defects; STOP and re-prompt when >half share one defect. Check `balance` before big runs; warn per the $15K cost ceiling.

**I. FPS repair as a CLI fallback.**
- For a great clip rendering at the wrong FPS, prefer `ffmpeg -i in.mp4 -vf "mpdecimate,fps=24" -c:v libx264 -crf 18 out.mp4` (auto-drops duplicate frames) over manual frame-by-frame deletion. Output is silent B-roll (loses audio sync + seconds).

**J. Polish chain via MCP instead of re-generating.**
- `upscale_image` / `upscale_video` (to 2K/4K — we can exceed the video's 1080p), `outpaint_image`, `reframe` (21:9↔9:16), `remove_background`, `motion_control`. Animate an approved plate via `generate_video` with the plate as the start image (the plate carries the lighting, so the motion prompt stays focused on camera + action).

**K. Assembly + economics.**
- Use `ffmpeg concat` (our pipeline equivalent of the DaVinci timeline; re-encode `-c:v libx264 -crf 18 -c:a aac -g 30` if cuts freeze). Build with gap placeholders, cut on motion, L-cut diegetic sound, lay one unified bed in post. **Budget ~1% keep rate**; lock script before long-scene generation; set a hard per-shot gen ceiling.

**L. Exceed the video.** Lock a **seed** per plate (the video never did → "lost the hallway" regressions), generate **matched day/night/dusk plate variants in one pass** for time-of-day continuity, store the winning prompt + job-id per plate so re-renders don't re-explore from zero, render stills at higher quality and `upscale_video` the final take, and run the whole iterate-cull loop unattended.

---

### Appendix — the one downloadable resource
The only thing viewers are told to grab is the **`shotlist-builder.skill`** (Dropbox link in the description; already downloaded + unzipped locally). The "prompt library in the description" lives INSIDE that skill's 7 reference docs (`STYLE_BLOCK.md`, `PROMPT_PATTERNS.md`, `CAMERA_EMOTION.md`, `MICRO_BEATS.md`, `SPATIAL_BLOCKING.md`, `PROMPT_DENSITY.md`, `PLAN_TYPES.md`) + `templates/HTML_TEMPLATE.md`, not on the Episode 1 watch page. Cloning this skill (Section 8A) is the single highest-leverage replication action.
