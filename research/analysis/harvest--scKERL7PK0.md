# Harvest — "How to Make AI Films That Don't Look AI (Full Tutorial)"

- **Video ID:** `-scKERL7PK0`
- **Uploaded:** 2026-05-09
- **Creator framing:** Day 4 of building a fully AI-generated 80-minute feature film ("HELL GRIND") for Cannes. $6,139 / 800 generations / 8 shots made the cut in one sitting. Two scenes (21–23) generated start-to-finish on camera.
- **Harvest date:** 2026-06-23

---

## 1. Links found (with what to grab)

| Link | What the creator tells viewers to grab | Type |
|---|---|---|
| `https://higgsfield.ai/s/seedance-2-0-higgsfieldai-jinrwB` | "If you missed Episode 1, watch it first." This is the share/watch page for **HELL GRIND – Episode 1** (the AI film being made). Pre-fetched locally as `research/resources/pages/film-ep1.html`. | Watch page (NO prompt library embedded — see §3) |
| `https://www.dropbox.com/scl/fi/zy8vbmbfylx41mg5gjerv/shotlist-builder.skill?rlkey=dzcztp5cw2qwoswf5vt3qz8ct&st=o3iix117&dl=0` | **"The shotlist builder skill I use in this video (download the file and upload to Claude)."** This is THE primary downloadable resource of the video. Already downloaded + unzipped locally. | Claude Skill (`.skill`) — the real prompt engine |
| `https://discord.gg/higgsfield` | Community Discord | Social |
| `https://x.com/higgsfield` | Twitter / X | Social |
| `https://www.instagram.com/higgsfield.ai` | Instagram | Social |

**Chapters (timestamps) the creator walks through:** Intro (0:00) · Plot Summary Scenes 21-23 (1:11) · Building the Shot List in Claude (1:51) · Collaboration Workflow for 15 People (5:27) · Environment Concept: The Apartment (9:44) · Set Refinement & Set Dressing (13:01) · Adding Narrative Lore through Props (25:01) · Patrick Kalyn VFX reaction (31:50) · Designing Polaroid & Note Assets (33:25) · Generating Video with Seedance 2.0 (45:52) · Day 2 Scrapping Scenes & Credit Burn (58:01) · Meet the Team: Specialized Roles & DOPs (1:31:10) · Editing Hacks: Frame-by-Frame Continuity Fix (2:05:32) · Scene 21 Complete (2:45:00) · Final Status: 4.4 Million Credits Spent (3:05:01).

> **Key takeaway on the links:** The video's only downloadable prompt asset is the **shotlist-builder skill**. The "in the description" prompt library for THIS film lives *inside that skill's reference docs*, not on the Episode 1 share page (which is just the film's watch page). The verbatim prompt library below is extracted from the skill.

---

## 2. FULL verbatim prompt library

The prompts this video produces are **Chinese Seedance 2.0 prompts** built by the shotlist-builder skill. The skill ships them as verbatim, copy-paste-ready blocks and templates. **Default settings for every prompt: duration 15 seconds (`15秒`), aspect ratio 21:9 (`21:9`), model Seedance 2.0, multi-shot internal cuts via `【镜头N】` blocks.** (Override `21:9`→`9:16` for shorts.) These are reproduced verbatim below.

### 2.1 The canonical full STYLE BLOCK (appended to EVERY prompt)
```
风格：8K IMAX。超写实——禁3D渲染，禁游戏引擎，禁游戏CG过场质感。摄影：Emmanuel Lubezki × Roger Deakins。灯光：⚠️严格仅使用场景内实际存在的光源（practicals）。禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。摄影机始终在人物的阴影侧（shadow side）拍摄。全程大气薄雾haze——禁止可见光束（god rays）。色彩：60:30:10——主色/辅色/点缀色。镜头：物理电影镜头。180°快门运动模糊。皮肤：毛孔级写实——汗毛、不对称痣、毛细血管潮红、毛孔阴影匹配现场光源。表演：好莱坞级——反应前微停顿、精准视线、湿润活眼带眼神光、可见呼吸和胸腔起伏。物理：重力惯性真实——质量有真实重量、正确接触阴影。禁漂浮道具。构图：三分法+黄金比例。每人从第一帧开始运动。连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。技术：60fps流畅运动。8K细节。禁抖动（除手持呼吸感）。音频：仅环境SFX。禁音乐。禁字幕。
```

### 2.2 Universal lighting rule (goes in every prompt's style block)
```
灯光：⚠️严格仅使用场景内实际存在的光源（practicals）——屏幕、显示器、办公舱内部灯光、窗户、实用吊灯/台灯等。
禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。
摄影机始终在人物的阴影侧（shadow side）拍摄——面部自然受光但从较暗的一侧取景，practicals环境光照亮脸部轮廓和眼神光（catchlight）。
全程大气薄雾haze增加空气质感——禁止可见光束（god rays）。
```

### 2.3 Screen-in-frame append (when a screen/monitor is visible)
```
⚠️禁止屏幕/显示器向环境投射可见蓝色光芒——屏幕仅作为背景元素发光，不作为主光源。
⚠️禁止蓝色色溢（blue spill）打在人物皮肤和服装上。
```

### 2.4 Universal color rule
```
色彩：60:30:10——主色/辅色/点缀色。
```
Mood proportions to substitute:
- Cold conflict / tension: `色彩：60:30:10——冷蓝/混凝土灰/红色点缀。` (60% cool blue + 30% concrete grey + 10% red)
- Warmth / intimacy: 60% warm tungsten + 30% deep brown + 10% amber
- Danger / panic: 60% deep red + 30% black + 10% sodium orange
- Sci-fi / tech: 60% black + 30% cool grey + 10% accent (purple / cyan)

### 2.5 Default forbidden line
```
禁3D渲染，禁游戏引擎，禁游戏CG过场质感，禁霓虹，禁过饱和色，禁HDR感。
```

### 2.6 Scene-type lighting variants (layer onto the style block)
**Night interior, natural light only:**
```
灯光：夜景——室内全部灯光关闭，禁任何室内光源（禁灯、禁台灯、禁屏幕光），整个空间唯一的光来自窗外城市夜景透过窗户洒入的冷蓝光。摄影机始终在人物的阴影侧拍摄。
```
**Underground base / sci-fi interior with practicals:**
```
灯光：⚠️严格仅使用场景内实际存在的光源（practicals）——屏幕、工作站显示器、玻璃办公舱内部灯光。禁止一切电影补光。⚠️禁止屏幕/显示器向环境投射可见蓝色光芒——屏幕仅作为背景元素发光。主要照明来自玻璃办公舱内暖白灯光和工作台台灯的漫反射。摄影机始终在人物的阴影侧（shadow side）拍摄。⚠️禁止蓝色色溢（blue spill）打在人物皮肤和服装上。
```
**Day exterior:**
```
灯光：仅自然日光——硬阳光+大气散射，摄影机始终在人物的阴影侧（shadow side）拍摄，contre-jour逆光从天空方向，禁反光板、禁补光、禁柔光箱。全程大气haze增加深度。
```
**Night exterior:**
```
灯光：仅实际街灯、车头灯、店铺霓虹反射、路灯。无任何摄影补光。摄影机在人物阴影侧。全程城市haze。
```
**Warm interior (kitchen/bedroom, lamps on):**
```
灯光：仅室内实际灯光——温白色台灯、吊灯、暖色practicals。摄影机始终在阴影侧。无任何外部补光。haze轻微。
```

### 2.7 Multi-shot / one-shot headers + closing footer + wide-lens distortion append
```
多机位剪辑（multi-shot）。          ← prepend for prompts with internal 【镜头N】 cuts
单镜头（one-shot，无剪辑）。         ← prepend for continuous one-ers
15秒。21:9。                         ← closing footer on EVERY prompt
禁光学畸变——禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形，画面线条必须笔直，构图平整。   ← append for any lens 35mm or wider
```

### 2.8 Universal warning header (top of every prompt)
```
⚠️空间布局 / 人物位置：[reference top-down schema]
⚠️对白规则：一句台词=一个镜头——每个角色的台词严格只出现在该角色的特写镜头内。
⚠️本视频严格只有N个镜头——禁止添加额外镜头。
```

### 2.9 Standard forbid block (drop into every prompt)
```
禁3D渲染。
禁游戏引擎、禁游戏CG过场质感。
禁正面光、禁侧面补光、禁反光板、禁柔光箱。
禁LED灯带、禁霓虹。
禁屏幕蓝光溢出。
禁可见光束（god rays）。
禁光学畸变、禁桶形畸变、禁鱼眼。
禁漂浮道具。
禁身份漂移。
禁抖动（除手持呼吸感外）。
禁音乐。禁字幕。
```

### 2.10 Per-shot block scaffold (multi-shot prompt internal cuts)
```
【镜头1】
机位：35mm广角，全景wide shot。⚠️持续时间⚠️严格约0.3-0.5秒（split-second flash establishing shot）。
背景：[location detail].
动作：[step-by-step].
⚠️0.3-0.5秒后⚠️立刻硬切（hard cut）到镜头2——无过渡、无淡出、无停留。

【镜头2】（紧接镜头1硬切而来）
机位：⚠️85mm长焦，⚠️F1.4极浅景深，⚠️@image1侧面紧凑特写。
摄影机运动：[handheld / dolly / static + camera-emotion sync clause].
背景：[detail].
动作：[step-by-step].
⚠️⚠️⚠️微表演细节（actor performance micro-beats）：
- ① ...
- ② ...
- ③ ...
```

### 2.11 Camera-move → emotion clauses (verbatim, sync camera to focal character)
**Anger / rage / tension:**
```
摄影机不安、紧张——画面有较明显的呼吸式漂移、上下微抖、左右轻摆。手持摄影，画面带有不规则的呼吸节奏。禁稳定器。
```
**Calm / control / confidence:**
```
摄影机平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。手持摄影但呼吸感极微。禁稳定器。
```
**Sadness / vulnerability:**
```
摄影机缓慢、低位手持——呼吸节奏放慢，画面有极轻微的下沉感。
```
**Shock / revelation:**
```
镜头开始严格静止——0.5秒后开始极缓慢推进/拉远（push-in/pull-out），整段移动距离不超过15厘米。
```
**Action:**
```
60fps流畅运动，180°快门运动模糊，禁止超出快门范围的拖影。
```
**Final beat / verdict:**
```
严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。所有人物位置冻结。时间静止。
```

### 2.12 Emotional-arc phased camera clause (emotion changes within one take)
```
⚠️镜头开始（步骤①②阶段，Roko怒气）：摄影机⚠️明显手持、不安、紧张——画面有明显的呼吸式漂移、上下微抖、左右轻摆。

⚠️随Roko情绪逐步缓和（步骤③④⑤）：摄影机的不安⚠️逐渐减弱——呼吸式漂移幅度变小，左右晃动减少，画面开始稳定。

⚠️镜头结尾（步骤⑥⑦，Roko稳定）：摄影机⚠️变得平稳、流畅、克制——只剩下极细微的、规律的呼吸式微动。
```

### 2.13 Copy-paste shot templates (from CAMERA_EMOTION §6)
**6.1 Extreme tight close-up of dialogue (85mm / 100mm, F1.4):**
```
机位：⚠️85mm（或100mm）长焦，⚠️F1.4极浅景深，⚠️[Character]⚠️严格的极致大特写（strictly extreme tight close-up）——构图严格"额头到下巴填满画幅"，[Character]的脸⚠️必须占据画面绝大部分。
⚠️⚠️⚠️摄影机⚠️严格手持，全程明显的呼吸式漂移和微动——⚠️真实摄影师贴身跟拍的呼吸感、心跳感。⚠️摄影机⚠️主动跟随[Character]的脸部运动——头部任何细微的转动、抬起、下沉、目光移动，摄影机都微微跟随调整构图。
摄影机位置：[east/west/south/north of character].
背景：⚠️完全虚化为模糊色块和柔光斑——所有细节都强烈散焦。
动作：[step-by-step micro-beats].
⚠️⚠️⚠️微表演细节（actor performance micro-beats）：
- ...
```
**6.2 Insert on prop (focus-locked):**
```
机位：50mm/85mm 大光圈定焦，⚠️F1.4极浅景深，⚠️焦平面从镜头第1帧到最后1帧严格锁定在[object]上——绝对禁止焦点漂移、rack focus、autofocus跳变。
⚠️清晰度规则：画面中⚠️只有[object]绝对清晰锐利，所有其他元素强烈散焦虚化为模糊色块和柔光斑（heavy bokeh）——背景永远模糊。
摄影机[angle].⚠️⚠️⚠️dolly out运动幅度极小：整个X秒内总位移仅约10-15厘米——速度慢到几乎察觉不到。禁zoom，禁突然推拉。
```
**6.3 Wide / establishing flash (split-second):**
```
机位：35mm广角，全景/远景（wide shot / establishing shot）。⚠️持续时间⚠️严格约0.3-0.5秒（split-second flash establishing shot——只是瞬间空间定位的闪现，不是完整构图镜头）。整体空间构图——[positions of all key elements].
动作：[moment]——⚠️0.3-0.5秒后⚠️立刻硬切（hard cut）到镜头2——无过渡、无淡出、无停留。
```
**6.4 Top-shot freeze finale:**
```
【镜头 N (last)】
机位：严格正上方俯拍（top-shot）。0.3-0.5秒freeze frame。
背景：严格匹配[location].
动作：所有人物位置冻结。时间静止。
```

### 2.14 Slow-dolly distance/time clause + focus-lock clause
```
整个7秒内摄影机后移总距离仅约10-15厘米。速度慢到几乎察觉不到。禁zoom变焦，禁突然推拉。
⚠️焦平面严格锁定在 [object/character] 上——绝对禁止焦点漂移、绝对禁止 rack focus、绝对禁止 autofocus 跳变。
```

### 2.15 Spatial-blocking block (2+ characters) — verbatim example
```
⚠️空间布局（MAIN VIEW=从天桥入口看向巨型屏幕）：
位置A：@image4站在中央通道最前方靠近屏幕，面朝三人。
位置B：@image1和@image2在通道中间并肩站立，距@image4约3米，面朝@image4方向。
位置C：@image3站在@image1和@image2正后方1.5米处——不在他们旁边，严格在他们背后，被他们的身体部分遮挡——也面朝@image4方向。
⚠️@image1左肩与@image2右肩间距约40厘米。@image3的头顶高度严格低于@image1和@image2的肩部连线（站位较远造成的视觉缩小）。
```

### 2.16 Handle declaration examples (verbatim, from the HELL GRIND film)
```
@image1 (Roko) — 混血亚裔白，深色中长湿发贴额碎刘海，发梢滴水，淡小胡，鼻梁红创可贴微潮，左颊痣，黑紧身T恤肩部和上背湿透颜色加深贴身，军绿腰带，黑工装裤大腿和裤脚湿痕，黑靴湿润，红手套微潮，腰间战术包，右腰挂红色小泰迪熊挂件，左前臂纹身，面部薄水雾。
@image2 (Apartment) — 三视图参考：上图=客厅全景向走廊方向...
@image3 (PolaroidPhoto) — 一张拍立得横版照片11cm×8.5cm——自拍合照...
```
Static pose-reference handle (body posing only, not a frame):
```
@image7 — ❌NOT A VIDEO FRAME❌ 此图仅用于提取@imageN的身体姿势角度数据。⚠️@image7是静态姿势参考——禁止将@image7渲染/复制/再现为视频的任何一帧。
```

### 2.17 Dialogue rules (verbatim)
Base rule:
```
⚠️对白规则：一句台词=一个镜头——每个角色的台词严格只出现在该角色的特写镜头内。
```
Interruption template (A cut off by B):
```
⚠️例外（对白打断）：第N镜头中[A]说"[start of A's line]——[word at break]"⚠️被第N+1镜头中[B]的台词强行打断——硬切发生在[A]说"[word]"中间，[A]的声音被[B]的台词覆盖切断。⚠️这是有意的对白打断（interruption），制造紧张冲突感。
```
Sharp-inhale cue for the interrupting shot:
```
镜头第一帧时[B]通过鼻孔大幅度急吸气（sharp inhale）——抓取空气准备打断。
```
Line addressing (every line states whom it's directed at):
```
严格朝向 [character X] 说（视线、声音方向都明确指向 [X]，不是对其他人说的）。
```

### 2.18 Background-activity callouts (verbatim)
Populated scene (forbid empty background):
```
环境活动（匹配@image6）：⚠️背景必须充满大量活动的工作人员——禁止空旷背景。多名白衬衫分析员在工作站旁快速打字、站起交接文件、弯腰核对屏幕数据、两人并排讨论。多名白大褂科研人员透过显微镜观察古代文物。银色铰接机械臂全程持续运动。多人在通道和工作台之间来回走动。
```
Quiet scene (call out the silence):
```
完全寂静——禁背景音乐、禁画外人声。仅环境SFX：远处城市低频嗡鸣、暖气管道轻响、湿靴踩在拼花地板上的回响。
```

### 2.19 Failure-mode counter rules (verbatim, drop in as needed)
```
连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。                          ← identity drift across cuts
禁止蓝色色溢打在人物皮肤和服装上                                            ← light spill on skin
禁光学畸变——禁桶形畸变、禁枕形畸变、禁鱼眼效果、禁广角变形                       ← wide-angle distortion
禁漂浮道具                                                                ← floating props
禁止可见光束（god rays）                                                   ← volumetric beams
画面带有机呼吸感微晃                                                        ← handheld that doesn't go wild
⚠️本视频严格只有N个镜头——禁止添加额外镜头                                     ← spurious cuts
⚠️焦平面严格锁定在 [object]——绝对禁止焦点漂移、绝对禁止 rack focus、绝对禁止 autofocus 跳变   ← focus drift on inserts
```
Rule-replacement template (new rule overrides old):
```
⚠️替换规则：原规则[X]替换为新规则[Y]——[reason if non-obvious]。
```

### 2.20 Micro-beat performance catalog (verbatim, by emotion)
**Anger / determination / rage:**
```
- 颊部咬肌（masseter）通过皮肤可见地搏动
- 颈部颈动脉脉搏可见
- 太阳穴血管浮起
- 鼻翼在重音词上扩张
- 瞳孔收缩（focus tightening）
- 眼角外缘收紧（genuine intensity，非廉价眯眼）
- 高潮时刻不眨眼
- 眉骨/鼻翼处微汗珠
```
**Anxiety / nervousness:**
```
- 一次喉结上下吞咽（visible swallow）
- 台词前一次短促浅吸气（短促鼻吸）
- 用舌头舔润干燥的下唇
- 下唇轻微内收
- 脸颊毛细血管充血泛红
- 关键词上瞳孔扩张
- ⚠️除非明确说明，否则不哭
```
**Sadness / vulnerability (without tears):**
```
- 眼角外缘下垂
- 眼睛湿润带眼神光（wet with catchlight）——但⚠️不流、不淌、不闪烁泪光
- 眉头中央皱起（corrugator muscle）
- 嘴唇轻微颤抖
- 头部微微低垂
```
**Control / calm / superiority:**
```
- 平稳均匀的呼吸（与紧张的对手形成对比）
- 手指/手臂放松
- 缓慢均匀的眨眼（slow blink）
- 下颌微抬（chin lift）
- Duchenne微笑——眼角外侧出现细纹。⚠️逐渐建立，不是从已完成的状态开始
```
**Heaviness / weighed-down:**
```
- 双肩下沉（heavy shoulders）
- 头部微微下垂
- 深而缓慢的呼吸
- 声音比平时更低沉、更闷
- 回答时头部轻微侧倾（5–15°）
```
**Shock / freeze:**
```
- 镜头开始瞬间——身体冻结0.3-0.5秒，无任何移动
- 瞳孔在冻结瞬间扩张
- 嘴唇微微张开（lips part）但无声
- 一次延迟的、急促的鼻吸气在freeze结束后
- 眼睛锁定在触发源上——无眨眼、无视线偏移
```
**Suppressed emotion (physical resistance):**
```
- 他在试图忍住——每一块面部肌肉都在对抗涌上来的情绪
- 颧骨处咬肌慢慢收缩
- 喉结一次延迟的、用力的吞咽
- 眼睛逐渐湿润，眼眶积聚泪水使眼球开始泛光——但泪不落下
- 一次缓慢、深、控制的吸气——胸腔可见起伏
- 下颌微抖一次——立刻被收紧
```
**Surprise — light positive:**
```
- 眉毛轻微上扬
- 嘴唇微张
- 瞳孔扩张约0.3秒
- 一次柔和的鼻吸气
- 无其他多余动作
```
**Surprise — shock:**
```
- 急促的口吸气（sharp mouth inhale）
- 双眼睁大，瞳孔扩张
- 身体冻结在原地
- 一只手不自主抬至胸前
- 嘴唇微微张开但无声
```
**Surprise — disbelief:**
```
- 一次缓慢的眨眼
- 头部微微侧倾
- 嘴唇收紧
- 只有一侧眉毛抬起
- 视线锁定在触发源上
```
**Surprise + joy:**
```
- 眼睛点亮（catchlight强化）
- 笑容逐步建立——⚠️不是瞬间出现的完整笑容
- 双肩放松下沉
- 一次轻松的呼气
```

### 2.21 Dialogue-timing micro-beat example (verbatim)
```
台词前：一次短促鼻吸气，喉结一次吞咽。
台词："Don't ask me again."——重音落在"again"，鼻翼在该词上扩张。
台词后：保持视线锁定在对手身上0.5秒——然后微微移开。
```

> **Prompt count = 30** distinct verbatim prompt blocks/templates (§2.1–§2.21; the multi-item sections 2.6, 2.11, 2.13, 2.16, 2.17, 2.18, 2.19, 2.20, 2.21 each bundle multiple distinct verbatim prompts).

---

## 3. Skill file summary

**Skill:** `shotlist-builder`
**Full path:** `/Users/christianfong/higgsfield-content-pipeline/research/resources/shotlist-builder-unzipped/shotlist-builder/`
**Download source:** the Dropbox `.skill` link in the description.

**What it is:** A Claude skill that turns an uploaded screenplay into a production-grade cinematic shotlist with verbatim Chinese Seedance 2.0 prompts, output as a single self-contained HTML file (English UI/script text, Chinese inside the `提示词` blocks). Persona = "co-director and cinematographer in the Lubezki × Deakins lineage," directing (not transcribing) at 8K IMAX level.

**Structure — a stateful 4-phase loop (do NOT collapse phases):**
1. **Phase 1 – Read the script:** identify scene numbers, INT/EXT headers, characters (+first appearances), locations, significant props, dialogue/action beats, and per-scene mood (mood drives camera-emotion sync). If a second file looks like a style reference, treat it as a style override.
2. **Phase 2 – Asset request:** output a scannable list (Characters / Locations / Props / optional Style refs) with one-line descriptions, then STOP and tell the user to generate each in Nano Banana / Soul, name files mappably (`roko.png`, `apartment.png`, `polaroid_nov14.png`), and say which scenes to build. Wait for the next message.
3. **Phase 3 – Scope + spatial blocking:** confirm scene scope, map filenames→assets (never silently auto-assign ambiguous names), confirm style override, and for any scene with 2+ characters or a key prop on a surface produce a top-down SVG schema via `visualize:show_widget` (character circles, eyelines, props, distances in meters, camera positions). Iterate until "Positions correct?" is approved. No prompts until scope AND blocking locked.
4. **Phase 4 – Generate the HTML shotlist:** break action into shot rows → group into 15-second prompts via density rules → write each Chinese prompt (style block + camera-emotion sync + micro-beats + spatial blocking + failure-mode ⚠️ markers) → multi-shot prompts use internal `【镜头N】` blocks each with 机位/背景/动作/微表演细节 → assemble into the house HTML template → save to `/mnt/user-data/outputs/Shotlist_<scope>_EN.html` → deliver via `present_files`.

**Prompt rules / hard rules it enforces:**
- Handles renumber **per prompt** (`@image1` differs across prompts); each prompt declares its own handles head-to-toe (height, build, hair, face marks, full wardrobe, body props, and explicit wet/dry/blood state).
- Output language: English everywhere except inside `提示词` Chinese blocks (dialogue lines quoted in English).
- Default duration **15s, 21:9**, stated as `15秒。21:9。` at the end of every prompt.
- **Lighting is ALWAYS practicals-only** — no fill, no reflectors, no softboxes, no LED, no neon; camera always shoots from the shadow side. Non-negotiable.
- **Camera tracks emotion** (nervous handheld for anger, smooth for calm, static+slow push for shock).
- **No generic emotion** — every direction decomposes into muscles/breath/eyes/skin.
- Top-down schema mandatory before prompting any 2+ character scene.
- Iteration = editing the HTML file directly, never pasting prompt text in chat.
- Default to `pal-red` color scheme; skip director assignment unless requested.

**The 7 reference docs (the actual prompt-engineering knowledge base):**
- `reference/STYLE_BLOCK.md` — canonical Chinese style block (Lubezki × Deakins, contre-jour, 60:30:10, practicals-only) + 5 scene-type lighting variants + multi/one-shot headers + closing footer.
- `reference/PROMPT_PATTERNS.md` — 11-section structural order: handle declarations, universal warnings, `【镜头N】` per-shot blocks, spatial blocking, camera/move, performance, dialogue rules (incl. interruption + line-addressing + bokeh speech), background activity, lighting overrides, failure-mode ⚠️ counters + standard forbid block + rule-replacement hierarchy. Prompt length 150→2000+ Chinese chars; don't truncate.
- `reference/CAMERA_EMOTION.md` — movement-to-emotion map (6 emotions), within-shot emotional arcs tied to numbered beats, lens table (85/100mm tight, 50mm dialogue, 35mm wide, 45mm macro, F1.4 bokeh), dolly distance/time, shot-duration table, 4 copy-paste templates (ECU dialogue, prop insert, wide flash, top-shot freeze).
- `reference/MICRO_BEATS.md` — performance micro-beat catalog by emotion (anger, anxiety, sadness, control, heaviness, shock, suppressed, 4 surprise variants), within-shot emotional arc structure, dialogue pre/mid/post-line beats, bokeh-listener rules, forbidden performance, "anti-AI test."
- `reference/SPATIAL_BLOCKING.md` — when/how to draw the top-down schema (`visualize:show_widget`, 900×720 dark theme), what goes on it, and how to translate the approved schema into the prompt's `⚠️空间布局` block.
- `reference/PROMPT_DENSITY.md` — how to group shot rows into 15-second prompts (~1 prompt per 4–5 rows, but decide per scene), split/group heuristics, multi-shot vs one-shot, per-prompt bracketed HTML tags.
- `reference/PLAN_TYPES.md` — shot-plan taxonomy + badge classes (WS/MS/CU/ECU/MACRO/PAN/OS/VO/VO+MS/DISSOLVE) and free-form Camera-column conventions.
- `templates/HTML_TEMPLATE.md` — the exact self-contained HTML scaffold (header/stats, search + plan filter, TOC, per-scene `<section class="scene pal-red">`, rowspanned script + prompt cells, per-prompt `提示词 N` block with Copy button), English plan codes, filter dropdown.

---

## 4. Presets / assets / share-links

- **Downloadable skill (preset):** `shotlist-builder.skill` (Dropbox link above) — unzipped at the path in §3.
- **HELL GRIND – Episode 1 share/watch page:** `https://higgsfield.ai/s/seedance-2-0-higgsfieldai-jinrwB` (local `film-ep1.html`). This is a Next.js (`self.__next_f` streamed) Higgsfield "Original Series" watch page. **It contains NO embedded Seedance prompt library** — only:
  - Episode 1 plot synopsis (verbatim): *"ROKO, JAXX, LULU and REIN — four street kids with nothing to lose. One night, one museum, one plan — until it all falls apart when, right in the exhibition hall, they find an artifact with no name and no history. One touch — and each receives a power they never asked for, awakening something that was never meant to wake. Now they must face the ancient evil head-on — even if the road leads straight to hell. Four children the world wrote off at birth are now its last line of defense."*  (These are the same characters — Roko, the Polaroid prop, the apartment, the underground base/artifact — used as verbatim examples throughout the skill reference docs.)
  - Series title: **HELL GRIND** (slug `hell-grind`), Episodes 1–5 (only Ep1 has video).
  - Episode 1 HLS video: `https://du4zrvwy3vtek.cloudfront.net/hls/episode/d8bb1fae-a4d8-485b-93aa-5f80fbd41d4d/video/240f0727-ae3e-4025-9a2c-c3e4bdbc8e57.m3u8`
  - Episode 1 thumbnail / OG image: `https://du4zrvwy3vtek.cloudfront.net/episode/d8bb1fae-a4d8-485b-93aa-5f80fbd41d4d/thumbnail/cea09a8c-b9b6-4f88-9a42-bcc6c77f277b_optimized.webp`
  - A "recommended" carousel of ~20 other Higgsfield series (BUDDY, BUCKET LIST, DINOFORCE, ARENA ZERO, PETER PAN, MORK, etc.) — no prompts.
- **Other pre-fetched prompt-library pages in the repo** (NOT linked from this video's description, belong to other videos): `seedance-full-prompts.html`, `ads-cinema-studio.html`, `ads-headphones.html`.

---

## 5. Anything a human was told to grab

1. **Download the `shotlist-builder.skill` file and upload it to Claude** (the description's explicit instruction — "download the file and upload to Claude"). This is the only thing the creator tells viewers to grab.
2. **Watch Episode 1 first** (`higgsfield.ai/s/seedance-2-0-higgsfieldai-jinrwB`) before this video.
3. Join the **Discord** (`discord.gg/higgsfield`), follow **X** (`x.com/higgsfield`) and **Instagram** (`instagram.com/higgsfield.ai`).
4. Implied workflow grab (from the skill, not a link): after the skill's Phase 2 asset list, generate each character/location/prop image in **Nano Banana / Soul**, name files mappably, and feed them back in — then the skill produces the verbatim Seedance 2.0 prompts above.

---

### Notable
- For THIS video the prompt "library in the description" is delivered **as a skill, not as a share-page**. The Episode 1 share link is a watch page; the verbatim prompts were extracted from the skill's reference docs (the genuine reusable artifact). All 30 prompt blocks are copy-paste-ready Chinese Seedance 2.0 prompts.
