# 仙宫云 Hugging Face 下载参考

来源：[HuggingFace | 仓库 文件下载方法 | 速度200至500MB/S](https://mp.weixin.qq.com/s/DYnqCwzaApi4wwxTEtSbcw)，公众号“仙宫云教程”。读取日期：2026-10-30。

原文另提供可复制版本：https://www.xiangongyun.com/a/HuggingFace ，也可在仙宫云资源中心查找。以下为文章操作要点；创建技能时未实测镜像连通性或下载速度。

## 单文件下载

在 Hugging Face 模型仓库选择文件，点击 **Copy download link**。仅将链接开头 `https://huggingface.co` 替换为 `http://hf.x-gpu.com`，保留仓库 ID、`resolve`、revision、子目录和文件名。仓库页面地址不是文件下载地址。

进入仙宫云实例 **Jupyter → Terminal** 执行。参数间保留空格，目录按原文以 `/` 结尾，URL 加引号。原文云存储默认路径为 `/root/cloud/`：

```bash
wget -nc -P /root/cloud/ "http://hf.x-gpu.com/Wan-AI/Wan2.2-Animate-14B/resolve/main/diffusion_pytorch_model-00001-of-00004.safetensors"
```

`-nc` 避免覆盖同名文件，不等于断点续传或完整性检查。示例仅下载一个模型分片；完整模型还可能需要其他分片、索引和配置文件。

## 整仓库下载

原文通用流程，示例仓库为 `Wan-AI/Wan2.2-Animate-14B`：

```bash
pip install "huggingface_hub[cli]"
export HF_ENDPOINT=http://hf.x-gpu.com
export HF_HUB_DOWNLOAD_TIMEOUT=180
hf download Wan-AI/Wan2.2-Animate-14B --local-dir /root/Wan2.2-Animate-14B
```

按任务替换仓库 ID 和目标目录。示例 `/root/Wan2.2-Animate-14B` 是实例路径，不能当作 `/root/cloud/` 云存储；根据用户选择保存位置。单文件需求不扩大为整仓库下载。

原文通用命令的超时为 `180`，后面的最终示例写成 `18`。本参考采用通用命令的 `180`，保留此差异说明。

安装命令为原文写法；如果当前版本不支持该 extra 或没有 `hf`，检查当前 huggingface_hub 官方安装说明和 `hf --help`，不要反复盲目安装。

`export` 影响当前终端会话的后续进程。补充建议：仅需单次使用时可将两个环境变量置于同一条 `hf download` 命令之前；不擅自写入 shell 启动配置。

## 故障与限制

| 情况 | 原文依据与处理 |
| --- | --- |
| 401 等错误 | 原文建议联系客服。检查地址、模型访问限制和服务状态，不假定 token 能修复镜像权限，也不向 HTTP 镜像传 token。 |
| 下载较慢 | 原文说明首次在此服务下载某模型时为正常速度，缓存后后续用户可能达到 100–500 MB/s；标题写 200–500 MB/s。不是保证速度。 |
| 磁盘空间不足 | 原文提醒大仓库容易占满实例系统盘，下载前检查空间，不足时联系客服或按用户选择调整保存位置。 |

补充校验建议（非原文命令）：在目标实例使用 `df -h /root/cloud/` 或实际目标路径检查目标文件系统可用容量，核实云存储挂载；下载后检查退出码、文件列表、大小与可用的官方校验值。遇到同名残缺文件，先确认再选择续传或覆盖。
