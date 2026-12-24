# AI大模型码农 · AI agent development for beginners

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← Project home](../../../README.md)　·　[Video](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1)　·　[Course index CSV](课程目录.csv)

This course by AI大模型码农 has 94 verified Bilibili parts in the index, including original titles, duration in seconds and direct links. P001 is the roadmap, making P008 lesson 07.

P008 has eight notebooks on supervisor delegation. Other parts are indexed only.

## P008 · Agent development patterns

[P008 · Agent development patterns](02-Agent方法论/P008-Agent开发典型范式/README.md)　·　[Video · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)　·　[Study notes and verification log](02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

The video introduces the Agent Supervisor pattern around 44:00. This local teaching example uses the course index to reproduce delegation. Model decisions are scripted. LangChain runs the specialists and local tools. No key is required.

Double-click `打开 JupyterLab.cmd` in the project root and select **AI Agent Course Lab (Python 3.12)**. Run each cell with `Shift + Enter`. Finish with **Restart Kernel and Run All Cells** to catch dependencies on earlier sessions. To stop the server, press `Ctrl+C` in its console and follow the prompt.

Start with 001. Before running `P8 时长`, predict who will read the data, then inspect the callbacks in 005. For the stopping condition, go straight to 006. Notebooks 002–008 load 001 with `%run` automatically. Keep the eight files together.

| Notebook | Question |
| --- | --- |
| [001 Complete Agent Supervisor example](02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb) | Who looks up the title and duration of the same video? |
| [002 Define and call tools](02-Agent方法论/P008-Agent开发典型范式/002%20工具函数定义与调用解析.ipynb) | How do 3,350 seconds become 55:50? |
| [003 Bind tools to the model](02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) | Who requests a tool and who runs it? |
| [004 Trace one agent](02-Agent方法论/P008-Agent开发典型范式/004%20单个Agent执行流程解析.ipynb) | How do you read the four messages from one run? |
| [005 Delegate between agents](02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) | Why does the outer history omit the specialist’s internal tool call? |
| [006 Loops and stopping conditions](02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) | How do empty tool calls differ from hitting the step limit? |
| [007 Compare three entry points](02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) | How many model calls produce the same answer? |
| [008 Exceptions and regression checks](02-Agent方法论/P008-Agent开发典型范式/008%20异常情况与验证实验.ipynb) | How can a correct answer hide a wrong call order? |

## Learning map and progress

| Part | Original section | Topic |
| --- | --- | --- |
| [P001](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1) | Agent开发零基础学习路线 | Roadmap |
| [P002–P006](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=2) | 入门筑基 | Foundations |
| [P007–P010](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=7) | Agent方法论 | Agent methodology |
| [P011–P013](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=11) | Agent进阶篇 | Advanced applications |
| [P014–P016](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=14) | Agent项目篇 | Projects |
| [P017–P024](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=17) | RAG原理篇 | RAG foundations |
| [P025–P028](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=25) | RAG进阶篇 | Advanced RAG |
| [P029–P032](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=29) | RAG实操篇 | Applied RAG |
| [P033–P047](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=33) | 框架实战篇 | Frameworks |
| [P048–P054](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=48) | Prompt入门到精通 | Prompt engineering |
| [P055–P066](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=55) | Transformer入门到精通 | Transformer |
| [P067–P079](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=67) | Codex入门到精通 | Codex |
| [P080–P094](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=80) | 项目实战篇 | Project practice |

File courses by platform, author and course, two-digit chapter with topic, then `P` plus a three-digit part number and title. Use the Bilibili part number as the key. Group frameworks by name and comparisons by task.
