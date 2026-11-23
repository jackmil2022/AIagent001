# 环境依赖与共享

本 Skill 是代理操作指南，必须配合工具工作区，不能只复制SKILL.md就完成生成和投稿。需要支持本地命令与文件操作、图片查看的代理环境。

## 运行环境

|依赖|要求|用途|
|---|---|---|
|Node.js / npm|Node.js 22+；随附npm|投稿、校验、台账；使用ES模块与import.meta.dirname|
|Python|3.9+，命令默认python3|图片生成与Pillow处理|
|Pillow|API最低9.1，当前11.3.0验证；requirements范围不等于全版本已测|GIF处理、文字排版、透明检查|
|Playwright|锁定1.54.2，npm ci安装|浏览器自动化|
|Chromium|由对应Playwright版本安装|扫码登录与投稿，不能仅安装npm包|
|中文字体|可加载的TTF/OTF/TTC，并有使用依据|通过制作配置font或环境变量STICKER_FONT指定|
|桌面环境|可见浏览器、微信扫码|fill/publish/login需要；Linux无显示环境需先配置桌面|
|网络|可访问微信平台与其素材域名|登录、上传、查询|
|生图凭据|当前脚本为供应商图像接口；使用已验证的模型 ID，使用者自行提供API key和额度|仅调用generate.py时需要；已有GIF制作/投稿不需要|

当前只在macOS实机跑通。Windows/Linux命令、中文路径及浏览器依赖需在目标机器验证，不承诺开箱即用。Windows上若Python命令是python，可设置STICKER_PYTHON供Node调用；手动执行Python脚本时也使用该解释器。

## 安装（用户机器执行，不在环境检查时自动安装）

进入工具工作区：

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r 微信投稿助手/requirements.txt
cd 微信投稿助手
npm ci
npx playwright install chromium
```

Windows虚拟环境Python路径为`.venv\Scripts\python.exe`。Linux若提示系统库缺失，按Playwright官方提示安装系统依赖；`install-deps chromium`涉及系统包与管理员权限，不能默默执行。

设置STICKER_PYTHON为虚拟环境Python绝对路径，STICKER_FONT为字体绝对路径；所有图片脚本也使用同一Python解释器。macOS当前有默认黑体，其余机器必须自行指定。推荐选择有明确使用许可、覆盖简体中文的字体，不把macOS系统字体打包给别人。

执行 `node 微信投稿助手/doctor.mjs` 进行无付费、无登录、无投稿检查。它不验证账号资格、密钥有效性、所有字体汉字或外网连通性。

## 每个使用者自行配置

- 投稿时使用自己的微信表情开放平台账号与艺术家资质。优先复用有效登录态，过期后可读取使用者自己配置的账号密码，未配置可扫码。账号密码通过本机环境变量或项目外的用户私有 login.json 配置，缺少时请使用者自行配置，避免通过聊天收集。
- 自己确认的版权作者/品牌名，不能复用模板作者或其他使用者的署名。
- 自己的赞赏协议同意状态；不能继承原作者的agreementAccepted=true。制作配置通过tips.enabled和tips.agreementAccepted明确设置；未配置时两项默认false，不继承原作者的同意。
- 生图时自行设置TOKENSKINGDOM_API_KEY；不要在聊天、脚本或共享包中写入密钥。该服务为当前供应商专用，其他兼容API不能直接保证可替换；动画返回也不是通用图像API保证能力。

## 共享边界

共享：Skill目录、04-共用工具下的scripts与创作规范、微信投稿助手的代码、package.json、package-lock.json、requirements.txt及通用说明。

不共享：.credentials、.profile、.publish-batch、auth.json、login.json、preferences.json、已填写的配置、个人作品台账、runs、账号资料、历史素材与原始接口响应。别人第一次扫描自己的作品建立新台账。已有投稿迁移时先同步真实后台状态再发布，不能因台账为空就把旧作品再投一遍。

测试文件依赖作者本地历史素材，不属于独立安装依赖；精简共享包不提供这套历史素材测试。使用doctor与自己的素材check验证安装。

## 规则与工具边界

创作规则与提示词统一在本Skill的references内，随Skill一起升级。配套工作区保留执行脚本、依赖清单、分类数据及使用者配置；脚本路径不变，旧安装可继续使用。安装与升级详见 [upgrade.md](upgrade.md)。
