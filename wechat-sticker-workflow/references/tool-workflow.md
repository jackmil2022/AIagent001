# 通用素材与发布流程

本地入口：`作品台账.json`记录目录ID、清单路径、状态、用户排除项。`catalog.mjs scan`扫描套装并保留已有状态。清单统一使用各套 `06-投稿整理/投稿清单.json`，不再复制到packs目录。

## 制作配置

通用制作脚本接受JSON；root相对配置文件解析，source_dir相对套装根目录。使用已有GIF，不调用付费接口，保留原成品帧与时长，输出投稿规格、配套素材与ZIP。字体沿用本机现有字体；商业投稿前核实字体使用依据。配置 hero_image 指向无字幕母图用于封面、聊天图标和配套设计。旧配置仍可复用首张表情，必须视觉复核，不自动宣称设计质量通过。

```json
{
  "root": "../我的套装",
  "source_dir": "02-动态成品",
  "name": "我的套装",
  "alternate_names": ["备用名称"],
  "description": "具体介绍",
  "copyright": "已确认作者名",
  "tips": {"enabled": true, "agreementAccepted": true},
  "font": "/使用者自己的中文字体绝对路径.ttf",
  "meanings": ["收到", "开心", "谢谢", "抱抱", "委屈", "晚安", "早安", "加油"],
  "choices": {
    "type": "动态表情",
    "category": "卡通表情/其他",
    "role": ["拟人角色", "其他拟人角色"],
    "styles": ["日常", "软萌可爱"],
    "theme": "万能通用",
    "listingRegion": "中国大陆",
    "downloadRegion": "中国大陆"
  }
}
```

先读取本地分类库确定choices，再制作。素材输出不得替代技术检查：执行`node 微信投稿助手/cli.mjs check <清单绝对路径>`。该检查使用既有Pillow，无需新增依赖。尺寸/格式/体积/透明/循环不符或分类不在本地字典中即停止。技术通过后检查预览、动画帧、边缘、文字清晰度与角色一致性。

## 状态与执行

`needs_materials → materials_ready → filling → attempted → pending_review → published`。
例外：`excluded`用户不投稿；`name_conflict`平台明确拒绝重名；`unknown`点击后结果未知，仅verify，不再次publish。

publish要求作品已登记且不属于排除/已提交/未知状态。提交尝试先落盘，提交后后台二次核验。verify不上传，不点击提交。后台仍查不到不意味着提交失败，不自动重试。

默认执行完关闭本次浏览器；需要保留可设置`STICKER_KEEP_OPEN=1`。原登录档案保持不动。所有运行报告和截图自动归档到套装07-发布记录。

原`cli-one-shot.mjs`与`verify-batch.mjs`仅为历史批处理入口，后续统一使用cli.mjs，避免绕过台账。

共享使用前先读 [环境依赖与共享](environment.md)。示例赞赏字段只表示数据格式，必须由当前使用者实际同意后设置。

按使用者明确的价格偏好操作。免费要求须核对选中状态；字段确实缺失时，只有本次已获授权才启用 STICKER_ALLOW_MISSING_PRICE 并记录。赞赏图默认使用符合尺寸与体积要求的 JPEG，按绝对路径上传并确认真实预览。

新制作配置省略 copyright 时，使用本机 ~/.codex/wechat-sticker-workflow/preferences.json 的版权署名。明确填写的署名优先。个人偏好文件不随共享包分发。

登录凭据通过 STICKER_LOGIN_ACCOUNT 与 STICKER_LOGIN_PASSWORD，或使用者私有 login.json 提供。脚本只自动尝试一次。已提交待审核、已上架和结果未知的作品先查台账，避免重复提交。
