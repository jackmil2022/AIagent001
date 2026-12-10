---
name: xiangongyun
description: Use when any task involves 仙宫云 (XianGongYun, xiangongyun.com) or ComfyUI, including local or cloud installation, deployment, workflows, custom nodes, model downloads, configuration, and troubleshooting. 所有仙宫云或 ComfyUI 相关操作前必须先读取本技能，不限于在仙宫云运行的 ComfyUI；提供仙宫云 Hugging Face 镜像下载流程，未覆盖操作需查对应当前官方文档。
---

# 仙宫云与 ComfyUI 操作指南

用户要求：所有仙宫云或 ComfyUI 相关操作执行前先读取本技能，包括实例、安装部署、终端、存储、工作流、自定义节点、模型下载、配置及故障排查。ComfyUI 无论运行在本机、仙宫云还是其他环境均适用此读取要求。

本技能当前已核实的资料为仙宫云 Hugging Face 单文件及整仓库下载教程。其他操作（如创建实例、计费、端口配置、制作镜像，以及 ComfyUI 安装、工作流和节点配置）需先查对应当前官方文档或实际环境，不推测平台规则。下面的仙宫云路径和镜像规则仅用于仙宫云环境，不直接套用于本机或其他平台的 ComfyUI。

## 操作依据

涉及模型下载、镜像地址、下载权限、超时和磁盘空间时，先读取 [Hugging Face 下载参考](references/huggingface-downloads.md)。

- 命令在仙宫云目标 Linux 实例的 Jupyter → Terminal，或已确认连接该实例的远程终端运行。本机 Windows 工作目录不等于云端实例；仅提供命令时说明执行位置。
- 明确单文件或整仓库、仓库 ID、文件路径、revision 和实际保存目录，保留用户选择的下载范围。
- 原文云存储默认路径为 `/root/cloud/`，执行前核实实际挂载和目标文件系统剩余空间；不要默认将大仓库写入系统盘。
- 原文镜像为 `http://hf.x-gpu.com`，不要擅自改成未经核实的 HTTPS 地址；不要向 HTTP 镜像发送 HF token 等凭据。需认证的模型先核实安全授权渠道，或使用官方 HTTPS 下载路径。
- 原文速度是缓存条件下的描述，不承诺实际带宽。出错后按实际错误排查，不无限重试或擅自删除文件。

## 结果反馈

区分“命令已准备”“下载已发起”“下载已完成”。报告执行位置、保存目录、实际结果与未完成项；未执行时不声称已下载。`wget -nc` 跳过同名文件不证明该文件完整；存在官方清单或校验值时据此核对。
