# 本机安装

全局技能安装在 C:/Users/Administrator/.codex/skills/wechat-sticker-workflow。
配套工具与作品工作区固定为 E:/code/wechat-sticker-workflow。
当前聊天若位于其他项目，先切换到此工作区再执行表情工具。
Python 使用 E:/code/wechat-sticker-workflow/.venv/Scripts/python.exe。
本机已安装 Node.js、Pillow 和 Playwright，字体按 runtime.py 的 Windows 字体选择逻辑解析。

## Windows 入口

在工作区执行以下命令。

~~~powershell
.\微信投稿助手\windows.ps1 -Mode scan
.\微信投稿助手\windows.ps1 -Mode prepare -Manifest '制作配置.json'
~~~

publish、fill、verify、login 继续使用原入口与授权边界。实际上传、提交和付费生成必须对应当前用户请求的范围。

## 规则与配套工具版本

本机说明补充了原升级包的 SKILL.md 和 11 份 references。
本机工具使用 Playwright 1.55.1，修复共享模板 1.54.2 的浏览器下载证书验证漏洞。
已适配新版规则调用的 --model、hero_image、版权偏好、私有账号密码登录、逐帧时长、透明信息和全帧统一定位。
默认生成模型沿用原脚本的静态模型。2.6 是供应商模型 ID，不代表供应商一定支持多帧输出。
赞赏素材默认 JPEG。明确需要动态赞赏素材时，制作配置 tips.format 设置为 gif。
hero_image 相对套装 root 解析，必须指向已经选定的静态母图。

## 首次启用外部能力

共享模板的地址槽位留空。使用者需要确认微信平台地址、供应商生图与编辑地址，再按地址配置.example.json 和应用地址配置.py 接入。
TOKENSKINGDOM_API_KEY 通过本机环境变量配置。
微信登录可以扫码，也可以通过 STICKER_LOGIN_ACCOUNT 与 STICKER_LOGIN_PASSWORD 配置本人账号。
私有登录文件默认为 C:/Users/Administrator/.codex/wechat-sticker-workflow/login.json，字段为 account 与 password。
STICKER_LOGIN_CONFIG 可指定使用者自己的私有配置路径。账号密码只在已配置的平台来源页面尝试一次，出现验证码或页面不匹配时由使用者完成登录。
版权署名由制作配置 copyright 或本人 preferences.json 中的 copyright 提供。赞赏协议由本人确认。
安装完成不代表外部接口密钥或账号资格有效，也不代表已实际生成动画或投稿。

## 本机工具行为

- `--model` 参数用于选择供应商模型。GIF 处理保留白色主体、透明区域和逐帧时间轴，按统一边界定位。
- 横幅、封面和图标使用选定母图，投稿包按清单引用收录素材。
- 登录优先复用有效会话。提交结果未知或已提交时阻止重复提交。
- 关闭赞赏不影响发布准备；开启赞赏仍要求本人同意。

共享规则提到的 local-image-api 私有连接配置复用方式尚未验证。本机生图脚本目前读取 TOKENSKINGDOM_API_KEY 或工作区 .credentials/tokenskingdom-key。现有私人连接的配置格式与接口能力需由使用者或供应商确认。
