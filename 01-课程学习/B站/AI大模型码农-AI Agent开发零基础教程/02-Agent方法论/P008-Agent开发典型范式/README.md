# P008 · Agent development patterns

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← Course home](../../README.md)　·　[Project home](../../../../../README.md)　·　[Study notes and verification log](学习笔记.md)　·　[Course index CSV](../../课程目录.csv)

[Video · P008](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8)　·　[Agent Supervisor · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)

The video introduces the Agent Supervisor pattern around 44:00. This local teaching example uses the course index to reproduce delegation. Model decisions are scripted. LangChain runs the specialists and local tools. No key is required.

## Run your first experiment

Double-click `打开 JupyterLab.cmd` in the project root and select **AI Agent Course Lab (Python 3.12)**. Run each cell with `Shift + Enter`. Finish with **Restart Kernel and Run All Cells** to catch dependencies on earlier sessions. To stop the server, press `Ctrl+C` in its console and follow the prompt.

Start with 001. Before running `P8 时长`, predict who will read the data, then inspect the callbacks in 005. For the stopping condition, go straight to 006. Notebooks 002–008 load 001 with `%run` automatically. Keep the eight files together.

## Lesson notebooks

| Notebook | Question |
| --- | --- |
| [001 Complete Agent Supervisor example](001%20Agent%20Supervisor完整示例.ipynb) | Who looks up the title and duration of the same video? |
| [002 Define and call tools](002%20工具函数定义与调用解析.ipynb) | How do 3,350 seconds become 55:50? |
| [003 Bind tools to the model](003%20模型与工具绑定机制解析.ipynb) | Who requests a tool and who runs it? |
| [004 Trace one agent](004%20单个Agent执行流程解析.ipynb) | How do you read the four messages from one run? |
| [005 Delegate between agents](005%20多Agent委派机制解析.ipynb) | Why does the outer history omit the specialist’s internal tool call? |
| [006 Loops and stopping conditions](006%20Agent循环与停止条件解析.ipynb) | How do empty tool calls differ from hitting the step limit? |
| [007 Compare three entry points](007%20不同调用方式对照实验.ipynb) | How many model calls produce the same answer? |
| [008 Exceptions and regression checks](008%20异常情况与验证实验.ipynb) | How can a correct answer hide a wrong call order? |

## Verified results

All three paths returned **55:50**. Direct tool use, a specialist and supervisor delegation made **0, 2 and 4** simulated model calls respectively. All four regression checks passed, covering title, duration, a missing part and an unsupported field. These measurements apply only to the local rules. Live model quality and cost were not measured.

```text
P8 标题
ask_title(P8)
  read_title(P8)
【Agent方法论】07.Agent开发典型范式

P8 时长
ask_duration(P8)
  read_duration(P8)
55:50
```

## Python and Jupyter

Python 3.12.10 · LangChain 1.7.1 · langchain-core 1.9.6 · LangGraph 1.3.5

[Python and Jupyter · Study guidelines](../../../../../README.md)
