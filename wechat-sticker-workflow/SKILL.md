---
name: wechat-sticker-workflow
description: 在本地 AI表情包 工作区创作原创卡通表情、整理微信投稿素材并按用户指令上传或提交审核，支持现有套装续做与后台只读核验。
---

首次使用读取 [环境与共享说明](references/environment.md)。工作区由用户当前项目或明确指定目录确定，执行工具仍为工作区的 `04-共用工具` 和 `微信投稿助手`，不依赖作者机器路径。规则以本Skill内references为准，旧工作区创作规范仅为兼容副本，不作为额外必读入口。只有Skill而没有工具目录时，说明缺失并按安装说明接入配套工具；不自动安装依赖。

按任务阶段读取：
- 选题与套装差异策划：[planning.md](references/planning.md)。
- 角色母图：[character.md](references/character.md)；仅需静态关键姿势时读 [static-sticker.md](references/static-sticker.md)。
- 2.6直接动态调用：[direct-animation.md](references/direct-animation.md)；动作提示词：[animation-prompt.md](references/animation-prompt.md)。
- 上架、赞赏素材：[listing-assets.md](references/listing-assets.md)。
- 实际产物、动作及逐帧透明检查：[quality.md](references/quality.md)。
- 版本、目录、投稿状态同步：[directory-state.md](references/directory-state.md)。
- 工具制作配置与命令：[tool-workflow.md](references/tool-workflow.md)。
- 给旧版使用者升级时：[upgrade.md](references/upgrade.md)。

- 默认自主选题，采用原创可爱卡通风格。新套默认 8 张，续做已有套装保留原数量；用户本次明确指定的数量和形式优先。
- 分类仅读取本地 `04-共用工具/创作规范/平台分类.json`，选题时就确定角色完整路径、风格、主题和地区。仅用户要求或真实投稿发现选项变化才联网刷新。
- 生图使用工作区 `04-共用工具/scripts/generate.py`，实际付费调用不得重复盲试；结果已保存但下载失败时先恢复下载。角色母图统一。本机项目脚本与 local-image-api 共用 ~/.codex/local-image-api 私有连接配置。默认采用已实测的静态母图与关键姿势流程。使用已验证可用的其他模型生成静态母图或关键姿势，再在本地分层制作或合成 GIF。用户明确恢复 2.6 后，先用一张实际解码验证新接口的多帧输出。
- 按用途选择格式：只有明确需要动态的表情/素材才生成GIF；母图、普通插画、封面、图标、横幅和静态预览使用PNG/JPEG，不因使用2.6默认生成动画。检查实际解码格式；误返GIF不得只改扩展名，需选合格帧真正转为静态文件。
- 区分静态、轻微起伏动效、真正角色动作动画；不能把多帧技术通过说成动作质量通过。透明边缘和全部动作需视觉检查。
- 本地台账 `微信投稿助手/作品台账.json` 为排除/提交状态来源。`excluded`不得投稿；`attempted/unknown`只核验；待审核或已上架不得重复提交。
- 赞赏开关和协议同意、版权作者名称读取当前使用者明确配置，不继承共享包作者的授权或品牌。个人会话偏好仅对本人有效。不得把新套装名当作版权方。

命令（在工作区执行）：

```sh
node 微信投稿助手/catalog.mjs scan
python3 04-共用工具/scripts/补齐待投稿套装.py /绝对路径/制作配置.json
node 微信投稿助手/cli.mjs check /绝对路径/06-投稿整理/投稿清单.json
node 微信投稿助手/cli.mjs verify /绝对路径/06-投稿整理/投稿清单.json
```

制作配置与通用命令见 [工具流程](references/tool-workflow.md)。默认不覆盖；仅明确重做时用 `--replace`。制作后检查预览、修正封面文字和主体、运行 check；只有技术和视觉都通过才继续。原始作品不覆盖。

`fill`仅上传填写，`publish`会点击提交，按用户本次明确范围选模式；制作工具的修复不代表授权新投稿。执行前读取台账，先查重，不以换目录或改名绕过结果未知状态。平台明确重名且未受理时可从配置备用名称选新名，同步横幅、清单、ZIP，然后重新检查。

提交先落盘 attempted，仅点击一次；优先现场反馈，无法确认时独立只读查询后台。同名作品待审核/已上架为成功证据。仍未知则保存 unknown，禁止再次提交。每次报告、截图归档到套装 `07-发布记录`。最终区分“已提交待审核”和“正式上架”。
## 创作与交付的六项要求

- 选题先读 [选题策划](references/planning.md)：结合当前季节、临近节日或生活节点、聊天用途和原创角色特征；查本地历史避免重复，热梗需来源与日期，不使用已过时热点。
- 策划整套时先拉开聊天语义、姿势和动作差异，再生成；同一角色不等于同一构图换表情。
- 每张表情独立交付，仅明确需要动态时制作 GIF。动态表情按动作复用母图分层制作，或使用必要的静态关键姿势在本地合成。
- 动态表情分别核验请求返回、实际多帧 GIF 和动作质量；静态九宫格、整图轻晃及仅loop技术通过均不能冒充合格角色动画。
- 表情GIF、封面和聊天图标必须真实透明；逐帧检查全部背景、边缘、白色主体和道具，四角透明不足以判定合格。预览、横幅及赞赏图可有设计底色。
- 选定成品后同步版本来源、投稿目录、清单、预览、ZIP和状态，文件与视觉检查均通过才标记素材就绪；详见 [目录与状态](references/directory-state.md)。

## 本机安装

在此电脑使用时，先读取 [本机安装与验证](references/local-installation.md)，定位配套工作区和已验证的 Windows 入口。
