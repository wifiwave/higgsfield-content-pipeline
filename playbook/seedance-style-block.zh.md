---
name: seedance-style-block-zh
description: The canonical Chinese (ZH) Seedance style block plus the five scene-type lighting variants, ported verbatim from the on-disk STYLE_BLOCK.md, with a short English gloss above each. Drop the Chinese in unchanged for the film / 21:9 workflow.
---

# Seedance style block (ZH)

This is the committed Chinese render-prompt preset for the film / 21:9 workflow. The Chinese below is ported VERBATIM from the on-disk `shotlist-builder` reference (`research/resources/shotlist-builder-unzipped/shotlist-builder/reference/STYLE_BLOCK.md`). Do not translate it, do not alter it. The English line above each block is a gloss for the operator, not part of the prompt. Copy only the Chinese into the render.

This block is appended to EVERY Chinese prompt unless the user uploads a custom style override. Drop it in verbatim, then layer the scene-type lighting clause on top.

For the English / 16:9 / 24fps equivalent, see `playbook/STYLE-PREFIX.md`.

## CORRECTION: 24fps, not 60fps

The canonical full block below reads `技术：60fps流畅运动` (the on-disk skill default). That is wrong for cinematic output. The film team explicitly overrode it to 24fps. Before you render, change `60fps` to `24fps` in the technical clause. The masterclass states the corrected technical clause as `技术：24fps流畅运动。8K细节。禁抖动（除手持呼吸感）。` and adds the on-screen FPS footer `24fps——必须严格 24 帧每秒电影帧率。禁止 30fps，60fps 或任何视频帧率。`. Use 24fps. This is a deliberate correction, kept explicit so it is never silently lost.

The full block is ported below exactly as it appears in the source (with `60fps`); apply the 24fps correction at render time.

## Universal lighting rules (always present)

English gloss: practicals only, meaning only light sources that actually exist in the scene (screens, monitors, pod interior lights, windows, practical pendants/desk lamps). Forbid every cinematic fill source by name. Camera always on the subject's shadow side; face naturally lit but framed from the darker side, practical ambient light catching the face contour and the catchlight. Atmospheric haze throughout for air texture; no visible god rays.

```
灯光：⚠️严格仅使用场景内实际存在的光源（practicals）——屏幕、显示器、办公舱内部灯光、窗户、实用吊灯/台灯等。
禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。
摄影机始终在人物的阴影侧（shadow side）拍摄——面部自然受光但从较暗的一侧取景，practicals环境光照亮脸部轮廓和眼神光（catchlight）。
全程大气薄雾haze增加空气质感——禁止可见光束（god rays）。
```

English gloss: if a screen/monitor is in frame, also append the following. No visible blue glow cast into the environment (the screen only glows as a background element, never as the key light); no blue spill on skin or wardrobe.

```
⚠️禁止屏幕/显示器向环境投射可见蓝色光芒——屏幕仅作为背景元素发光，不作为主光源。
⚠️禁止蓝色色溢（blue spill）打在人物皮肤和服装上。
```

## Universal color rule (always present)

English gloss: declare the 60:30:10 palette (dominant / secondary / accent) in every prompt.

```
色彩：60:30:10——主色/辅色/点缀色。
```

English gloss: pick the proportions to match the scene's mood.

| Mood | Proportion |
|---|---|
| Cold conflict / tension | 60% cool blue + 30% concrete grey + 10% red accent |
| Warmth / intimacy | 60% warm tungsten + 30% deep brown + 10% amber |
| Danger / panic | 60% deep red + 30% black + 10% sodium orange |
| Sci-fi / tech | 60% black + 30% cool grey + 10% accent (purple / cyan) |

English gloss: state the proportion explicitly in the prompt, for example cool blue / concrete grey / red accent.

```
色彩：60:30:10——冷蓝/混凝土灰/红色点缀。
```

English gloss: default forbidden block. No 3D render, no game engine, no game-CG cutscene look, no neon, no oversaturated color, no HDR feel.

```
禁3D渲染，禁游戏引擎，禁游戏CG过场质感，禁霓虹，禁过饱和色，禁HDR感。
```

## The full block (canonical)

English gloss: the complete canonical style block, ported verbatim. 8K IMAX, ultra-real (no 3D render / game engine / game-CG look), cinematography Emmanuel Lubezki x Roger Deakins, practicals-only lighting, camera on the shadow side, haze with no god rays, 60:30:10 color, physical cine lens, 180-degree shutter motion blur, pore-level skin, Hollywood acting, real gravity/inertia physics, rule of thirds + golden ratio, everyone moving from frame one, full continuity / no identity drift, smooth motion + 8K detail, environmental SFX only / no music / no subtitles. NOTE: this source line reads 60fps. Apply the 24fps correction above before rendering.

```
风格：8K IMAX。超写实——禁3D渲染，禁游戏引擎，禁游戏CG过场质感。摄影：Emmanuel Lubezki × Roger Deakins。灯光：⚠️严格仅使用场景内实际存在的光源（practicals）。禁止一切电影补光——禁正面光、禁侧面补光、禁顶光、禁底光、禁反光板、禁柔光箱、禁LED灯带、禁霓虹、禁任何画面外光源。摄影机始终在人物的阴影侧（shadow side）拍摄。全程大气薄雾haze——禁止可见光束（god rays）。色彩：60:30:10——主色/辅色/点缀色。镜头：物理电影镜头。180°快门运动模糊。皮肤：毛孔级写实——汗毛、不对称痣、毛细血管潮红、毛孔阴影匹配现场光源。表演：好莱坞级——反应前微停顿、精准视线、湿润活眼带眼神光、可见呼吸和胸腔起伏。物理：重力惯性真实——质量有真实重量、正确接触阴影。禁漂浮道具。构图：三分法+黄金比例。每人从第一帧开始运动。连续性：角色、道具、环境每个镜头完全一致。禁身份漂移。技术：60fps流畅运动。8K细节。禁抖动（除手持呼吸感）。音频：仅环境SFX。禁音乐。禁字幕。
```

## Scene-type lighting variants (the five)

Layer the matching clause into the lighting section based on the scene.

### 1. Night interior, natural light only (e.g., dark apartment, no lamps on)

English gloss: night interior. All indoor lights off, no indoor source allowed (no lamps, no desk lamp, no screen glow); the only light is cold blue city night spilling through the window. Camera always on the subject's shadow side.

```
灯光：夜景——室内全部灯光关闭，禁任何室内光源（禁灯、禁台灯、禁屏幕光），整个空间唯一的光来自窗外城市夜景透过窗户洒入的冷蓝光。摄影机始终在人物的阴影侧拍摄。
```

### 2. Underground base / sci-fi interior with practicals

English gloss: practicals only (screens, workstation monitors, glass-pod interior lights). No cinematic fill. No visible blue glow cast into the room (screens are background only). Key light is the warm-white pod interior and desk-lamp bounce. Camera on the shadow side. No blue spill on skin or wardrobe.

```
灯光：⚠️严格仅使用场景内实际存在的光源（practicals）——屏幕、工作站显示器、玻璃办公舱内部灯光。禁止一切电影补光。⚠️禁止屏幕/显示器向环境投射可见蓝色光芒——屏幕仅作为背景元素发光。主要照明来自玻璃办公舱内暖白灯光和工作台台灯的漫反射。摄影机始终在人物的阴影侧（shadow side）拍摄。⚠️禁止蓝色色溢（blue spill）打在人物皮肤和服装上。
```

### 3. Day exterior

English gloss: natural daylight only, hard sun plus atmospheric scatter, camera on the subject's shadow side, contre-jour from the sky direction, no bounce/fill/softbox. Atmospheric haze throughout for depth.

```
灯光：仅自然日光——硬阳光+大气散射，摄影机始终在人物的阴影侧（shadow side）拍摄，contre-jour逆光从天空方向，禁反光板、禁补光、禁柔光箱。全程大气haze增加深度。
```

### 4. Night exterior

English gloss: only practical streetlamps, headlights, shop-neon reflections, road lights. No photographic fill. Camera on the subject's shadow side. City haze throughout.

```
灯光：仅实际街灯、车头灯、店铺霓虹反射、路灯。无任何摄影补光。摄影机在人物阴影侧。全程城市haze。
```

### 5. Warm interior (kitchen, bedroom with lamps on)

English gloss: only real indoor lights (warm-white desk lamps, pendants, warm practicals). Camera always on the shadow side. No external fill. Light haze.

```
灯光：仅室内实际灯光——温白色台灯、吊灯、暖色practicals。摄影机始终在阴影侧。无任何外部补光。haze轻微。
```

## Closing footer

English gloss: every prompt ends with duration + aspect ratio. The film default is 15 seconds at 21:9.

```
15秒。21:9。
```

For multi-shot prompts (one prompt with internal `【镜头1】【镜头2】【镜头3】` cuts), still 15 seconds total; divide internally per the shot-duration rules.

## How this connects

- The English / 16:9 / 24fps preset is `playbook/STYLE-PREFIX.md`. Use the EN preset for the ad workflow, this ZH block for the film / 21:9 workflow. Same architecture, different localization.
- Aspect ratio is explicit. If the user specifies a different ratio (9:16 for shorts, 4:3 for retro), swap `21:9` in the footer.
- Chinese fits far more shot detail under Seedance's character cap, which is why the film workflow renders from the Chinese block rather than the English one.
- The block ends with `禁音乐。禁字幕。` (no music, no subtitles), matching the workspace diegetic-sound-only rule; one unified music bed gets laid in post.
