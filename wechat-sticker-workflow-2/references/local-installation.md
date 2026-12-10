# 本机安装与验证

全局技能安装在 C:/Users/Administrator/.codex/skills/wechat-sticker-workflow。
配套工具与作品工作区固定为 E:/code/wechat-sticker-workflow。
当前聊天若位于其他项目，先切换到此工作区再执行表情工具。
Python 使用 E:/code/wechat-sticker-workflow/.venv/Scripts/python.exe。
本机已安装 Node.js、Pillow 和 Playwright，字体按 runtime.py 的 Windows 字体选择逻辑解析。

## Windows 入口

在工作区执行以下命令。

~~~powershell
.\微信投稿助手\windows.ps1 -Mode doctor
.\微信投稿助手\windows.ps1 -Mode scan
.\微信投稿助手\windows.ps1 -Mode prepare -Manifest '制作配置.json'
.\微信投稿助手\windows.ps1 -Mode check -Manifest '套装\06-投稿整理\投稿清单.json'
~~~

publish、fill、verify、login 继续使用原入口与授权边界。实际上传、提交和付费生成必须对应当前用户请求的范围。

## 规则与配套工具版本

原升级包的 SKILL.md 与全部 11 份 references 完整保留。另行附加本机说明。
本机工具使用 Playwright 1.55.1，修复共享模板 1.54.2 的浏览器下载证书验证漏洞。
已适配新版规则调用的 --model、hero_image、版权偏好、私有账号密码登录、逐帧时长、透明信息和全帧统一定位。
默认生成模型沿用原脚本的静态模型。2.6 是供应商模型 ID，实际多帧输出能力需按原规则和用户预算验证。
赞赏素材默认 JPEG。明确需要动态赞赏素材时，制作配置 tips.format 设置为 gif。
hero_image 相对套装 root 解析，必须指向已经选定的静态母图。

## 首次启用外部能力

共享模板的地址槽位留空。使用者需要确认微信平台地址、供应商生图与编辑地址，再按地址配置.example.json 和应用地址配置.py 接入。
TOKENSKINGDOM_API_KEY 通过本机环境变量配置。
微信登录可以扫码，也可以通过 STICKER_LOGIN_ACCOUNT 与 STICKER_LOGIN_PASSWORD 配置本人账号。
私有登录文件默认为 C:/Users/Administrator/.codex/wechat-sticker-workflow/login.json，字段为 account 与 password。
STICKER_LOGIN_CONFIG 可指定使用者自己的私有配置路径。账号密码只在已配置的平台来源页面尝试一次，出现验证码或页面不匹配时由使用者完成登录。
版权署名由制作配置 copyright 或本人 preferences.json 中的 copyright 提供。赞赏协议由本人确认。
外部接口密钥、账号资格、2.6 动画能力和真实投稿结果以配置后的实际验证为准。

## 本地回归检查

~~~powershell
.\.venv\Scripts\python.exe tests\test_installation.py -v
node --test tests\test_login.mjs
~~~

测试素材只写入此工作区 artifacts 下的临时目录。检查不调用付费生图和真实投稿。

## 功能覆盖核对

| 功能 | 已安装内容与验证范围 |
| --- | --- |
| 自主选题、八张差异策划、季节与历史查重 | planning.md 完整保留，实际创作时执行 |
| 角色母图、身份锁定、静态关键姿势 | character.md 与 static-sticker.md 完整保留 |
| 动作提示词、供应商 2.6 直接动态 | animation-prompt.md 与 direct-animation.md 完整保留，--model 参数已接通，实际接口能力待验证 |
| GIF 透明、时长、运动范围与循环 | 已通过透明保留、白色主体、逐帧时间轴与统一边界回归检查 |
| 横幅、封面、图标、静态与动态赞赏素材 | 母图来源、JPEG 与 GIF 分支已通过本地样例检查 |
| 投稿规格、清单、预览和 ZIP 同步 | 本地制作与 CLI check 主链通过，打包按清单引用收录 |
| 逐帧视觉、动作与原创近似检查 | quality.md 完整保留，随实际作品执行并记录证据 |
| 版本、目录、阶段与历史套装兼容 | directory-state.md 完整保留，原始输入文件保留 |
| 台账、排除、未知结果和防重复提交 | 本地状态门禁回归检查通过，未知和已提交状态继续阻止重复提交 |
| 登录态复用、扫码、私有账号密码 | 隔离浏览器测试验证同源填入、单次尝试与有效会话优先；本人真实登录待配置后验证 |
| 上传填写、实际提交、后台只读核验 | fill、publish、verify 原入口保留，真实平台联调待配置 |
| 版权偏好、赞赏选择与协议 | 本人配置生效；关闭赞赏允许正常通过发布准备门禁，开启赞赏仍要求本人同意 |
| 共享与旧版升级 | environment.md、tool-workflow.md、upgrade.md 完整保留 |

2026-11-22 已通过 4 项 Python 回归测试、3 项 Node 回归测试、技能格式检查及脚本语法检查。npm audit 当次报告为 0 个已知漏洞。

共享规则提到的 local-image-api 私有连接配置复用方式尚未验证。本机生图脚本目前读取 TOKENSKINGDOM_API_KEY 或工作区 .credentials/tokenskingdom-key。现有私人连接的配置格式与接口能力需由使用者或供应商确认。
