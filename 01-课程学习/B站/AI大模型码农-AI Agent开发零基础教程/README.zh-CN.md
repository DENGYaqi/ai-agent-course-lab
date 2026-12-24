# AI大模型码农 · AI Agent 开发零基础教程

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← 项目首页](../../../README.zh-CN.md)　·　[视频](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1)　·　[分集目录 CSV](课程目录.csv)

B 站作者为 AI大模型码农。目录保留当前视频的 94 个分集、原标题、秒数与直达链接。P001 是学习路线，所以 P008 对应课程第 07 讲。

P008 已完成主管委派这一组 8 份笔记。其他分集仅收录索引。

## P008 · Agent 开发典型范式

[P008 · Agent 开发典型范式](02-Agent方法论/P008-Agent开发典型范式/README.zh-CN.md)　·　[视频 · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)　·　[学习笔记与验证记录](02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

视频约 44:00 处介绍 Agent Supervisor。以下实验用课程目录重现委派机制，示例代码由本项目编写。模型按照规则生成消息，LangChain 实际执行专员委派和本地工具。无需密钥。

双击根目录的 `打开 JupyterLab.cmd`，选择 **AI Agent Course Lab (Python 3.12)** 内核。按 `Shift + Enter` 逐格运行，最后使用「重启内核并运行所有单元」检查是否依赖了上一次运行留下的状态。结束时在启动窗口按 `Ctrl+C`，按提示确认。

先打开 001，运行到 `P8 时长`，预测谁会读取数据，再看 005 的回调。只想弄清程序如何停止，可以直接打开 006。002–008 通过 `%run` 自动载入同目录的 001，请把这组笔记放在一起。

| 笔记 | 要解决的问题 |
| --- | --- |
| [001 Agent Supervisor 完整示例](02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb) | 同一分集的标题和时长分别由谁查询？ |
| [002 工具函数定义与调用](02-Agent方法论/P008-Agent开发典型范式/002%20工具函数定义与调用解析.ipynb) | 3350 秒怎样转换成 55:50？ |
| [003 模型与工具绑定机制](02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) | 绑定工具后，谁生成请求，谁执行？ |
| [004 单个 Agent 执行流程](02-Agent方法论/P008-Agent开发典型范式/004%20单个Agent执行流程解析.ipynb) | 如何读出一次调用中的四条消息？ |
| [005 多 Agent 委派机制](02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) | 为什么外层看不到专员内部的工具消息？ |
| [006 Agent 循环与停止条件](02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) | 空工具请求和步数上限各自会发生什么？ |
| [007 不同调用方式对照实验](02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) | 相同答案背后各有多少次模型调用？ |
| [008 异常情况与验证实验](02-Agent方法论/P008-Agent开发典型范式/008%20异常情况与验证实验.ipynb) | 如何发现结果正确但工具顺序错误？ |

## 学习地图与进度

| 分集 | 课程单元 | 主题 |
| --- | --- | --- |
| [P001](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1) | Agent开发零基础学习路线 | 学习路线 |
| [P002–P006](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=2) | 入门筑基 | 基础入门 |
| [P007–P010](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=7) | Agent方法论 | Agent 方法论 |
| [P011–P013](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=11) | Agent进阶篇 | 进阶应用 |
| [P014–P016](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=14) | Agent项目篇 | 项目方案 |
| [P017–P024](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=17) | RAG原理篇 | RAG 原理 |
| [P025–P028](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=25) | RAG进阶篇 | RAG 进阶 |
| [P029–P032](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=29) | RAG实操篇 | RAG 实操 |
| [P033–P047](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=33) | 框架实战篇 | 框架实战 |
| [P048–P054](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=48) | Prompt入门到精通 | 提示词 |
| [P055–P066](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=55) | Transformer入门到精通 | Transformer |
| [P067–P079](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=67) | Codex入门到精通 | Codex |
| [P080–P094](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=80) | 项目实战篇 | 项目实战 |

课程按「平台 / 作者-课程名 / 两位章节号-主题 / P三位分集号-标题」归档。以 B 站的分集号为主键。独立框架按框架名建目录，对比实验按任务建目录。
