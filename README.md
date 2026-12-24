# AI Agent Course Lab

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

Study agents through executable Python notebooks. Follow a course, trace the internals of a framework or give several implementations the same task and compare the calls they make.

[AI大模型码农 · AI agent development for beginners](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.md)　·　[P008 · Agent development patterns](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/README.md)　·　[Copy the annotated notebook template](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb)

**[LangGraph · 40 bilingual tutorials with offline experiments](02-框架学习/LangGraph/官方教程/README.md)** · [Offline reader](02-框架学习/LangGraph/官方教程/index.html)

39 tutorials and one ReAct guide from the same commit. The collection includes 26 notebooks, 14 Markdown guides, the LATS article and six related articles. The four languages point to the same files.

Study 001 (source), 002 (Chinese edition), 003 (walkthrough) and 004 (checks) in order. The first two retain upstream outputs and may incur costs if run. Use the project kernel for 003 and 004 offline.

**[LATS · Complete Chinese translation, source walkthrough, offline graph and nine exercises](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.md)**

[Read English and Chinese side by side](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/LATS中英对照.html) · [Search and planning](03-核心技术/07-Planning/LATS/README.md) · [Paper and implementation](04-源码解析/论文复现/LATS/README.md)

## Run your first experiment

Double-click `打开 JupyterLab.cmd` in the project root and select **AI Agent Course Lab (Python 3.12)**. Run each cell with `Shift + Enter`. Finish with **Restart Kernel and Run All Cells** to catch dependencies on earlier sessions. To stop the server, press `Ctrl+C` in its console and follow the prompt.

Start with 001. Before running `P8 时长`, predict who will read the data, then inspect the callbacks in 005. For the stopping condition, go straight to 006. Notebooks 002–008 load 001 with `%run` automatically. Keep the eight files together.

[001 Complete Agent Supervisor example](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb)　·　[006 Loops and stopping conditions](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb)　·　[Study notes and verification log](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

P008 has eight notebooks on supervisor delegation. Other parts are indexed only. All three paths returned **55:50**. Direct tool use, a specialist and supervisor delegation made **0, 2 and 4** simulated model calls respectively. All four regression checks passed, covering title, duration, a missing part and an unsupported field. These measurements apply only to the local rules. Live model quality and cost were not measured.

## Learning map and progress

Keep each implementation in one place, based on the primary question you are investigating. Use relative links from related topics. The numbered links below open relevant P008 notebooks.

| Directory | Purpose and progress | Open |
| --- | --- | --- |
| `01-课程学习/` | Follow a video series, book or official tutorial. One Bilibili course has 94 indexed parts. | [Course home](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.md) |
| `02-框架学习/` | 40 LangGraph tutorials covering graphs, tools, planning, retrieval, collaboration and deployment. | [All tutorials](02-框架学习/LangGraph/官方教程/README.md) · [003](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) · [LATS](02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.md) |
| `03-核心技术/` | Study a mechanism across contexts. Progress from first principles to plain Python, model APIs, frameworks, source and controlled comparisons. | [005](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) · [LATS](03-核心技术/07-Planning/LATS/README.md) · [ReAct](03-核心技术/08-ReAct/ReAct/README.md) |
| `04-源码解析/` | Trace framework or project code and reproduce papers. The LangChain 1.7.1 routing experiment is available. | [006](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) · [LATS](04-源码解析/论文复现/LATS/README.md) · [ReAct](04-源码解析/论文复现/ReAct/README.md) |
| `05-对比实验/` | Run a common task across implementations. Three entry points have been compared. Cross-framework trials are planned. | [007](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) |
| `06-项目实战/` | Build applications from multiple components. Planned tasks include support, NL2SQL, knowledge bases, multi-agent workflows and deep research. | — |
| `07-个人实验/` | Record hypotheses, small trials and negative results. Move confirmed work to its topic. | — |
| `08-公共资源/` | Share templates, data and images across topics. One runnable template is available. | [Copy the annotated notebook template](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb) |

## Complete directory structure

An asterisk `*` marks a planned item and all of its descendants. Create topic folders when work begins. All four editions retain the Chinese names used on disk. `.venv/` is local.

<details>
<summary>Show the full tree</summary>

```text
ai-agent-course-lab/
├── README.md
├── README.zh-CN.md
├── README.ja.md
├── README.fr.md
├── .gitignore
├── .env.example
├── requirements.txt
├── 打开 JupyterLab.cmd
├── .venv/
├── 01-课程学习/
│   ├── B站/
│   │   └── AI大模型码农-AI Agent开发零基础教程/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 课程目录.csv
│   │       ├── 01-入门筑基/
│   │       │   ├── P002-认识大模型/ *
│   │       │   ├── P003-大模型的应用场景/ *
│   │       │   ├── P004-Gradio快速入门/ *
│   │       │   ├── P005-提示词工程入门/ *
│   │       │   └── P006-提示词应用实战/ *
│   │       ├── 02-Agent方法论/
│   │       │   ├── P007-Agent应用开发指南/ *
│   │       │   ├── P008-Agent开发典型范式/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── 001 Agent Supervisor完整示例.ipynb
│   │       │   │   ├── 002 工具函数定义与调用解析.ipynb
│   │       │   │   ├── 003 模型与工具绑定机制解析.ipynb
│   │       │   │   ├── 004 单个Agent执行流程解析.ipynb
│   │       │   │   ├── 005 多Agent委派机制解析.ipynb
│   │       │   │   ├── 006 Agent循环与停止条件解析.ipynb
│   │       │   │   ├── 007 不同调用方式对照实验.ipynb
│   │       │   │   ├── 008 异常情况与验证实验.ipynb
│   │       │   │   ├── 学习笔记.md
│   │       │   │   ├── images/ *
│   │       │   │   └── data/ *
│   │       │   ├── P009-Agent核心能力与开发框架/ *
│   │       │   └── P010-大模型时代的Agent开发方法论/ *
│   │       ├── 03-Agent进阶篇/
│   │       ├── 04-Agent项目篇/ *
│   │       ├── 05-RAG原理篇/ *
│   │       ├── 06-RAG进阶篇/ *
│   │       ├── 07-RAG实操篇/ *
│   │       ├── 08-框架实战篇/ *
│   │       ├── 09-Prompt入门到精通/ *
│   │       ├── 10-Transformer入门到精通/ *
│   │       ├── 11-Codex入门到精通/ *
│   │       └── 12-项目实战篇/ *
│   ├── YouTube/ *
│   ├── Coursera/ *
│   ├── DeepLearning.AI/ *
│   ├── 官方教程/ *
│   └── 书籍学习/ *
├── 02-框架学习/
│   ├── LangChain/ *
│   ├── LangGraph/
│   │   └── 官方教程/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── .meta.yml
│   │       ├── 01-快速入门/
│   │       │   ├── 01-基础聊天机器人/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-基础聊天机器人官方原版.md
│   │       │   │   ├── 002 01-基础聊天机器人官方教程中文版.md
│   │       │   │   ├── 003 01-基础聊天机器人代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-基础聊天机器人执行流程验证.ipynb
│   │       │   │   ├── 01-基础聊天机器人中英对照.html
│   │       │   │   ├── basic-chatbot.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── snippets/
│   │       │   │   │   ├── chat_model_tabs.md
│   │       │   │   │   └── chat_model_tabs.zh-CN.md
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-添加工具/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-添加工具官方原版.md
│   │       │   │   ├── 002 02-添加工具官方教程中文版.md
│   │       │   │   ├── 003 02-添加工具代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-添加工具执行流程验证.ipynb
│   │       │   │   ├── 02-添加工具中英对照.html
│   │       │   │   ├── chatbot-with-tools.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-添加记忆/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-添加记忆官方原版.md
│   │       │   │   ├── 002 03-添加记忆官方教程中文版.md
│   │       │   │   ├── 003 03-添加记忆代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-添加记忆执行流程验证.ipynb
│   │       │   │   ├── 03-添加记忆中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-人工介入/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-人工介入官方原版.md
│   │       │   │   ├── 002 04-人工介入官方教程中文版.md
│   │       │   │   ├── 003 04-人工介入代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-人工介入执行流程验证.ipynb
│   │       │   │   ├── 04-人工介入中英对照.html
│   │       │   │   ├── chatbot-with-tools.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 05-自定义状态/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 05-自定义状态官方原版.md
│   │       │   │   ├── 002 05-自定义状态官方教程中文版.md
│   │       │   │   ├── 003 05-自定义状态代码逐段精讲.ipynb
│   │       │   │   ├── 004 05-自定义状态执行流程验证.ipynb
│   │       │   │   ├── 05-自定义状态中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 06-时间旅行/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 06-时间旅行官方原版.md
│   │       │   │   ├── 002 06-时间旅行官方教程中文版.md
│   │       │   │   ├── 003 06-时间旅行代码逐段精讲.ipynb
│   │       │   │   ├── 004 06-时间旅行执行流程验证.ipynb
│   │       │   │   ├── 06-时间旅行中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 07-工作流与智能体/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 07-工作流与智能体官方原版.md
│   │       │   │   ├── 002 07-工作流与智能体官方教程中文版.md
│   │       │   │   ├── 003 07-工作流与智能体代码逐段精讲.ipynb
│   │       │   │   ├── 004 07-工作流与智能体执行流程验证.ipynb
│   │       │   │   ├── 07-工作流与智能体中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── agent_workflow.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── workflows/
│   │       │   │   │   └── img/
│   │       │   │   │       ├── agent.png
│   │       │   │   │       ├── augmented_llm.png
│   │       │   │   │       ├── evaluator_optimizer.png
│   │       │   │   │       ├── parallelization.png
│   │       │   │   │       ├── prompt_chain.png
│   │       │   │   │       ├── routing.png
│   │       │   │   │       └── worker.png
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── concepts/
│   │       │       └── img/
│   │       │           └── agent_workflow.png
│   │       ├── 02-对话与抽取/
│   │       │   ├── 01-采集需求生成提示词/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-采集需求生成提示词官方原版.ipynb
│   │       │   │   ├── 002 01-采集需求生成提示词官方教程中文版.ipynb
│   │       │   │   ├── 003 01-采集需求生成提示词代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-采集需求生成提示词执行流程验证.ipynb
│   │       │   │   ├── 01-采集需求生成提示词中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C16-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 02-结构化抽取与重试/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 02-结构化抽取与重试官方原版.ipynb
│   │       │       ├── 002 02-结构化抽取与重试官方教程中文版.ipynb
│   │       │       ├── 003 02-结构化抽取与重试代码逐段精讲.ipynb
│   │       │       ├── 004 02-结构化抽取与重试执行流程验证.ipynb
│   │       │       ├── 02-结构化抽取与重试中英对照.html
│   │       │       ├── images/
│   │       │       │   └── C24-01.jpg
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 03-规划与推理/
│   │       │   ├── LATS/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 LATS官方原版.ipynb
│   │       │   │   ├── 002 LATS官方教程中文版.ipynb
│   │       │   │   ├── 003 LATS代码逐段精讲.ipynb
│   │       │   │   ├── 004 LATS执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── 01-搜索流程.png
│   │       │   │   │   ├── 02-状态树.png
│   │       │   │   │   └── 03-执行图.jpg
│   │       │   │   ├── LATS中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── LLMCompiler/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 LLMCompiler官方原版.ipynb
│   │       │   │   ├── 002 LLMCompiler官方教程中文版.ipynb
│   │       │   │   ├── 003 LLMCompiler代码逐段精讲.ipynb
│   │       │   │   ├── 004 LLMCompiler执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C14-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── LLMCompiler中英对照.html
│   │       │   │   ├── math_tools.py
│   │       │   │   ├── output_parser.py
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Plan-and-Execute/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Plan-and-Execute官方原版.ipynb
│   │       │   │   ├── 002 Plan-and-Execute官方教程中文版.ipynb
│   │       │   │   ├── 003 Plan-and-Execute代码逐段精讲.ipynb
│   │       │   │   ├── 004 Plan-and-Execute执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C24-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Plan-and-Execute中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── ReAct/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 ReAct官方原版.ipynb
│   │       │   │   ├── 002 ReAct官方教程中文版.ipynb
│   │       │   │   ├── 003 ReAct代码逐段精讲.ipynb
│   │       │   │   ├── 004 ReAct执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   └── C12-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── ReAct中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Reflection/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Reflection官方原版.ipynb
│   │       │   │   ├── 002 Reflection官方教程中文版.ipynb
│   │       │   │   ├── 003 Reflection代码逐段精讲.ipynb
│   │       │   │   ├── 004 Reflection执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Reflection中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Reflexion/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Reflexion官方原版.ipynb
│   │       │   │   ├── 002 Reflexion官方教程中文版.ipynb
│   │       │   │   ├── 003 Reflexion代码逐段精讲.ipynb
│   │       │   │   ├── 004 Reflexion执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C21-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── Reflexion中英对照.html
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── ReWOO/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 ReWOO官方原版.ipynb
│   │       │   │   ├── 002 ReWOO官方教程中文版.ipynb
│   │       │   │   ├── 003 ReWOO代码逐段精讲.ipynb
│   │       │   │   ├── 004 ReWOO执行流程验证.ipynb
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   └── C07-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── ReWOO中英对照.html
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── Self-Discover/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 Self-Discover官方原版.ipynb
│   │       │   │   ├── 002 Self-Discover官方教程中文版.ipynb
│   │       │   │   ├── 003 Self-Discover代码逐段精讲.ipynb
│   │       │   │   ├── 004 Self-Discover执行流程验证.ipynb
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── Self-Discover中英对照.html
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── ToT/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 ToT官方原版.ipynb
│   │       │       ├── 002 ToT官方教程中文版.ipynb
│   │       │       ├── 003 ToT代码逐段精讲.ipynb
│   │       │       ├── 004 ToT执行流程验证.ipynb
│   │       │       ├── images/
│   │       │       │   └── C14-01.jpg
│   │       │       ├── img/
│   │       │       │   └── tot.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       ├── ToT中英对照.html
│   │       │       └── 来源与版本说明.md
│   │       ├── 04-多智能体/
│   │       │   ├── 01-主管调度/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-主管调度官方原版.md
│   │       │   │   ├── 002 01-主管调度官方教程中文版.md
│   │       │   │   ├── 003 01-主管调度代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-主管调度执行流程验证.ipynb
│   │       │   │   ├── 01-主管调度中英对照.html
│   │       │   │   ├── assets/
│   │       │   │   │   ├── diagram.png
│   │       │   │   │   ├── multi-output.png
│   │       │   │   │   └── output.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-分层团队/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-分层团队官方原版.ipynb
│   │       │   │   ├── 002 02-分层团队官方教程中文版.ipynb
│   │       │   │   ├── 003 02-分层团队代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-分层团队执行流程验证.ipynb
│   │       │   │   ├── 02-分层团队中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   ├── C15-01.png
│   │       │   │   │   ├── C22-01.png
│   │       │   │   │   └── C27-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-多智能体协作/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-多智能体协作官方原版.ipynb
│   │       │       ├── 002 03-多智能体协作官方教程中文版.ipynb
│   │       │       ├── 003 03-多智能体协作代码逐段精讲.ipynb
│   │       │       ├── 004 03-多智能体协作执行流程验证.ipynb
│   │       │       ├── 03-多智能体协作中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C01-01.png
│   │       │       │   ├── C13-01.png
│   │       │       │   └── C15-03.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 05-检索增强/
│   │       │   ├── 01-Agentic-RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-Agentic-RAG官方原版.md
│   │       │   │   ├── 002 01-Agentic-RAG官方教程中文版.md
│   │       │   │   ├── 003 01-Agentic-RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-Agentic-RAG执行流程验证.ipynb
│   │       │   │   ├── 01-Agentic-RAG中英对照.html
│   │       │   │   ├── assets/
│   │       │   │   │   ├── agentic-rag-output.png
│   │       │   │   │   └── screenshot_2024_02_14_3_43_58_pm.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-自适应RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-自适应RAG官方原版.ipynb
│   │       │   │   ├── 002 02-自适应RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 02-自适应RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-自适应RAG执行流程验证.ipynb
│   │       │   │   ├── 02-自适应RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-本地自适应RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-本地自适应RAG官方原版.ipynb
│   │       │   │   ├── 002 03-本地自适应RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 03-本地自适应RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-本地自适应RAG执行流程验证.ipynb
│   │       │   │   ├── 03-本地自适应RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C02-01.png
│   │       │   │   │   └── C23-01.jpg
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-纠错RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-纠错RAG官方原版.ipynb
│   │       │   │   ├── 002 04-纠错RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 04-纠错RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-纠错RAG执行流程验证.ipynb
│   │       │   │   ├── 04-纠错RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 05-本地纠错RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 05-本地纠错RAG官方原版.ipynb
│   │       │   │   ├── 002 05-本地纠错RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 05-本地纠错RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 05-本地纠错RAG执行流程验证.ipynb
│   │       │   │   ├── 05-本地纠错RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C01-01.png
│   │       │   │   │   ├── C15-01.jpg
│   │       │   │   │   └── C25-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 06-自反思RAG/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 06-自反思RAG官方原版.ipynb
│   │       │   │   ├── 002 06-自反思RAG官方教程中文版.ipynb
│   │       │   │   ├── 003 06-自反思RAG代码逐段精讲.ipynb
│   │       │   │   ├── 004 06-自反思RAG执行流程验证.ipynb
│   │       │   │   ├── 06-自反思RAG中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 07-本地自反思RAG/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 07-本地自反思RAG官方原版.ipynb
│   │       │       ├── 002 07-本地自反思RAG官方教程中文版.ipynb
│   │       │       ├── 003 07-本地自反思RAG代码逐段精讲.ipynb
│   │       │       ├── 004 07-本地自反思RAG执行流程验证.ipynb
│   │       │       ├── 07-本地自反思RAG中英对照.html
│   │       │       ├── images/
│   │       │       │   └── C01-01.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 06-应用实战/
│   │       │   ├── 01-航空客服/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-航空客服官方原版.ipynb
│   │       │   │   ├── 002 01-航空客服官方教程中文版.ipynb
│   │       │   │   ├── 003 01-航空客服代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-航空客服执行流程验证.ipynb
│   │       │   │   ├── 01-航空客服中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   ├── C25-01.jpg
│   │       │   │   │   ├── C33-01.jpg
│   │       │   │   │   ├── C41-01.jpg
│   │       │   │   │   └── C64-01.jpg
│   │       │   │   ├── img/
│   │       │   │   │   ├── customer-support-bot-4.png
│   │       │   │   │   ├── part-1-diagram.png
│   │       │   │   │   ├── part-2-diagram.png
│   │       │   │   │   ├── part-3-diagram.png
│   │       │   │   │   └── part-4-diagram.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-代码助手/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-代码助手官方原版.ipynb
│   │       │   │   ├── 002 02-代码助手官方教程中文版.ipynb
│   │       │   │   ├── 003 02-代码助手代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-代码助手执行流程验证.ipynb
│   │       │   │   ├── 02-代码助手中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 03-SQL智能体/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 03-SQL智能体官方原版.md
│   │       │   │   ├── 002 03-SQL智能体官方教程中文版.md
│   │       │   │   ├── 003 03-SQL智能体代码逐段精讲.ipynb
│   │       │   │   ├── 004 03-SQL智能体执行流程验证.ipynb
│   │       │   │   ├── 03-SQL智能体中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── output.png
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 04-TNT-LLM/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 04-TNT-LLM官方原版.ipynb
│   │       │   │   ├── 002 04-TNT-LLM官方教程中文版.ipynb
│   │       │   │   ├── 003 04-TNT-LLM代码逐段精讲.ipynb
│   │       │   │   ├── 004 04-TNT-LLM执行流程验证.ipynb
│   │       │   │   ├── 04-TNT-LLM中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C21-01.jpg
│   │       │   │   ├── img/
│   │       │   │   │   └── tnt_llm.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 05-WebVoyager/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 05-WebVoyager官方原版.ipynb
│   │       │       ├── 002 05-WebVoyager官方教程中文版.ipynb
│   │       │       ├── 003 05-WebVoyager代码逐段精讲.ipynb
│   │       │       ├── 004 05-WebVoyager执行流程验证.ipynb
│   │       │       ├── 05-WebVoyager中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C24-02.png
│   │       │       │   ├── C25-02.png
│   │       │       │   ├── C26-02.png
│   │       │       │   └── C27-02.png
│   │       │       ├── img/
│   │       │       │   └── web-voyager.excalidraw.jpg
│   │       │       ├── LICENSE
│   │       │       ├── mark_page.js
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 07-模拟与评测/
│   │       │   ├── 01-对话模拟/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-对话模拟官方原版.ipynb
│   │       │   │   ├── 002 01-对话模拟官方教程中文版.ipynb
│   │       │   │   ├── 003 01-对话模拟代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-对话模拟执行流程验证.ipynb
│   │       │   │   ├── 01-对话模拟中英对照.html
│   │       │   │   ├── images/
│   │       │   │   │   └── C01-01.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-LangSmith对话评测/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-LangSmith对话评测官方原版.ipynb
│   │       │   │   ├── 002 02-LangSmith对话评测官方教程中文版.ipynb
│   │       │   │   ├── 003 02-LangSmith对话评测代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-LangSmith对话评测执行流程验证.ipynb
│   │       │   │   ├── 02-LangSmith对话评测中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   ├── simulation_utils.py
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-USACO编程评测/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-USACO编程评测官方原版.ipynb
│   │       │       ├── 002 03-USACO编程评测官方教程中文版.ipynb
│   │       │       ├── 003 03-USACO编程评测代码逐段精讲.ipynb
│   │       │       ├── 004 03-USACO编程评测执行流程验证.ipynb
│   │       │       ├── 03-USACO编程评测中英对照.html
│   │       │       ├── images/
│   │       │       │   ├── C01-01.png
│   │       │       │   ├── C26-01.jpg
│   │       │       │   ├── C45-01.jpg
│   │       │       │   └── C58-01.jpg
│   │       │       ├── img/
│   │       │       │   ├── benchmark.png
│   │       │       │   ├── diagram-part-1.png
│   │       │       │   ├── diagram-part-2.png
│   │       │       │   ├── diagram.png
│   │       │       │   └── usaco.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       ├── 08-部署与权限/
│   │       │   ├── 00-本地服务/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 00-本地服务中英对照.html
│   │       │   │   ├── 001 00-本地服务官方原版.md
│   │       │   │   ├── 002 00-本地服务官方教程中文版.md
│   │       │   │   ├── 003 00-本地服务代码逐段精讲.ipynb
│   │       │   │   ├── 004 00-本地服务执行流程验证.ipynb
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 01-身份认证入门/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 01-身份认证入门官方原版.md
│   │       │   │   ├── 002 01-身份认证入门官方教程中文版.md
│   │       │   │   ├── 003 01-身份认证入门代码逐段精讲.ipynb
│   │       │   │   ├── 004 01-身份认证入门执行流程验证.ipynb
│   │       │   │   ├── 01-身份认证入门中英对照.html
│   │       │   │   ├── img/
│   │       │   │   │   ├── authentication.png
│   │       │   │   │   └── no_auth.png
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   ├── 02-接入身份服务/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── .gitattributes
│   │       │   │   ├── 001 02-接入身份服务官方原版.md
│   │       │   │   ├── 002 02-接入身份服务官方教程中文版.md
│   │       │   │   ├── 003 02-接入身份服务代码逐段精讲.ipynb
│   │       │   │   ├── 004 02-接入身份服务执行流程验证.ipynb
│   │       │   │   ├── 02-接入身份服务中英对照.html
│   │       │   │   ├── LICENSE
│   │       │   │   ├── requirements.txt
│   │       │   │   └── 来源与版本说明.md
│   │       │   └── 03-资源授权/
│   │       │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │       ├── .gitattributes
│   │       │       ├── 001 03-资源授权官方原版.md
│   │       │       ├── 002 03-资源授权官方教程中文版.md
│   │       │       ├── 003 03-资源授权代码逐段精讲.ipynb
│   │       │       ├── 004 03-资源授权执行流程验证.ipynb
│   │       │       ├── 03-资源授权中英对照.html
│   │       │       ├── img/
│   │       │       │   └── authorization.png
│   │       │       ├── LICENSE
│   │       │       ├── requirements.txt
│   │       │       └── 来源与版本说明.md
│   │       └── index.html
│   ├── AutoGen/ *
│   ├── CrewAI/ *
│   ├── LlamaIndex/ *
│   ├── OpenAI-Agents-SDK/ *
│   ├── Google-ADK/ *
│   ├── Semantic-Kernel/ *
│   ├── Pydantic-AI/ *
│   └── Agno/ *
├── 03-核心技术/
│   ├── 01-大模型调用/ *
│   ├── 02-Prompt-Engineering/
│   │   └── TNT-LLM/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── TNT-LLM原始论文索引.md
│   │       │   └── TNT-LLM技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 文档摘要与小批次划分.ipynb
│   │       │   ├── 002 分类体系的生成与更新.ipynb
│   │       │   ├── 003 标签解析与类别编号.ipynb
│   │       │   └── 004 类别权重与分类评估.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现TNT-LLM.ipynb
│   ├── 03-Function-Calling/ *
│   ├── 04-Tool-Calling/ *
│   ├── 05-RAG/
│   │   ├── Adaptive-RAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Adaptive-RAG原始论文索引.md
│   │   │   │   └── Adaptive-RAG技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 按问题选择数据源.ipynb
│   │   │   │   ├── 002 逐篇过滤与查询改写.ipynb
│   │   │   │   └── 003 事实核验与问题匹配.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Adaptive-RAG.ipynb
│   │   ├── Agentic-RAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Agentic-RAG技术术语表.md
│   │   │   │   └── Agentic-RAG来源索引.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 模型决策与检索工具.ipynb
│   │   │   │   ├── 002 消息历史与相关性判定.ipynb
│   │   │   │   └── 003 改写与再次调用模型.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Agentic-RAG.ipynb
│   │   ├── CRAG/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── CRAG原始论文索引.md
│   │   │   │   └── CRAG技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 检索结果与逐篇判定.ipynb
│   │   │   │   ├── 002 混合命中与补查路由.ipynb
│   │   │   │   └── 003 改写查询与拼接证据.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现CRAG.ipynb
│   │   └── Self-RAG/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── Self-RAG原始论文索引.md
│   │       │   └── Self-RAG技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 检索与空证据分支.ipynb
│   │       │   ├── 002 依据不足与重新生成.ipynb
│   │       │   └── 003 答非所问与重新检索.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现Self-RAG.ipynb
│   ├── 06-Memory/ *
│   ├── 07-Planning/
│   │   ├── LATS/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── LATS原始论文索引.md
│   │   │   │   ├── LATS技术术语表.md
│   │   │   │   └── LATS框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 树结构与节点定义.ipynb
│   │   │   │   ├── 002 蒙特卡洛树搜索原理.ipynb
│   │   │   │   ├── 003 节点选择机制.ipynb
│   │   │   │   ├── 004 候选节点生成机制.ipynb
│   │   │   │   ├── 005 Agent行动与工具执行.ipynb
│   │   │   │   ├── 006 反思与评分机制.ipynb
│   │   │   │   ├── 007 奖励反向传播机制.ipynb
│   │   │   │   ├── 008 搜索终止条件.ipynb
│   │   │   │   └── 009 最优结果选择机制.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现LATS.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-01.png
│   │   │       ├── CSDN-02.png
│   │   │       ├── CSDN-03.png
│   │   │       ├── CSDN-04.png
│   │   │       ├── CSDN-05.png
│   │   │       └── CSDN-06.png
│   │   ├── LLMCompiler/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── LLMCompiler原始论文索引.md
│   │   │   │   ├── LLMCompiler技术术语表.md
│   │   │   │   └── LLMCompiler框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 流式解析与任务编号.ipynb
│   │   │   │   ├── 002 依赖图与参数解析.ipynb
│   │   │   │   ├── 003 就绪调度与实际并发.ipynb
│   │   │   │   └── 004 汇总决策与增量重规划.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现LLMCompiler.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138284351-01.png
│   │   │       ├── CSDN-138284351-02.png
│   │   │       ├── CSDN-138284351-03.png
│   │   │       ├── CSDN-138284351-04.png
│   │   │       └── CSDN-138284351-05.png
│   │   ├── Plan-and-Execute/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Plan-and-Execute原始论文索引.md
│   │   │   │   ├── Plan-and-Execute技术术语表.md
│   │   │   │   └── Plan-and-Solve论文解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 目标拆解与有序计划.ipynb
│   │   │   │   ├── 002 单步执行与历史累积.ipynb
│   │   │   │   ├── 003 根据观察重规划.ipynb
│   │   │   │   └── 004 响应路由与终止保护.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现Plan-and-Execute.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138259154-01.png
│   │   │       ├── CSDN-138259154-02.png
│   │   │       ├── CSDN-138259154-03.png
│   │   │       ├── CSDN-138259154-04.png
│   │   │       ├── CSDN-138259154-05.png
│   │   │       ├── CSDN-138259154-06.png
│   │   │       ├── CSDN-138259154-07.png
│   │   │       └── CSDN-138259154-08.png
│   │   ├── ReWOO/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── ReWOO原始论文索引.md
│   │   │   │   ├── ReWOO技术术语表.md
│   │   │   │   └── ReWOO框架解析-CSDN.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 一次规划与步骤解析.ipynb
│   │   │   │   ├── 002 证据变量与引用替换.ipynb
│   │   │   │   ├── 003 工作节点与进度路由.ipynb
│   │   │   │   └── 004 求解器与证据核验.ipynb
│   │   │   ├── 03-独立实现/
│   │   │   │   └── 001 原生Python实现ReWOO.ipynb
│   │   │   └── images/
│   │   │       ├── CSDN-138259507-01.png
│   │   │       ├── CSDN-138259507-02.png
│   │   │       ├── CSDN-138259507-03.png
│   │   │       ├── CSDN-138259507-04.png
│   │   │       ├── CSDN-138259507-05.png
│   │   │       ├── CSDN-138259507-06.png
│   │   │       ├── CSDN-138259507-07.png
│   │   │       └── CSDN-138259507-08.png
│   │   ├── Self-Discover/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Self-Discover原始论文索引.md
│   │   │   │   └── Self-Discover技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 通用模块的选择与适配.ipynb
│   │   │   │   ├── 002 任务结构的生成与执行.ipynb
│   │   │   │   └── 003 四阶段状态传递.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Self-Discover.ipynb
│   │   └── ToT/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── ToT原始论文索引.md
│   │       │   └── ToT技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 候选表达式与逆波兰记法.ipynb
│   │       │   ├── 002 数字约束与评分排序.ipynb
│   │       │   └── 003 逐层扩展与搜索边界.ipynb
│   │       └── 03-独立实现/
│   │           └── 001 原生Python实现ToT.ipynb
│   ├── 08-ReAct/
│   │   └── ReAct/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── LangChain中ReAct的实现原理浅析-CSDN.md
│   │       │   ├── ReAct原始论文索引.md
│   │       │   ├── ReAct技术术语表.md
│   │       │   └── ReAct论文解析-CSDN.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 消息状态与增量合并.ipynb
│   │       │   ├── 002 工具绑定与调用请求.ipynb
│   │       │   ├── 003 多工具执行与消息配对.ipynb
│   │       │   └── 004 条件路由与循环终止.ipynb
│   │       ├── 03-独立实现/
│   │       │   └── 001 原生Python实现ReAct.ipynb
│   │       └── images/
│   │           ├── CSDN-138197137-01.png
│   │           ├── CSDN-138197137-02.png
│   │           ├── CSDN-138197137-03.png
│   │           ├── CSDN-138197137-04.png
│   │           ├── CSDN-138197137-05.png
│   │           ├── CSDN-138197137-06.png
│   │           ├── CSDN-138197137-07.png
│   │           ├── CSDN-138197137-08.png
│   │           ├── CSDN-138197137-09.png
│   │           ├── CSDN-138197137-10.png
│   │           ├── CSDN-138197137-11.png
│   │           ├── CSDN-138197137-12.png
│   │           ├── CSDN-138197137-13.png
│   │           ├── CSDN-138197137-14.png
│   │           ├── CSDN-138197137-15.png
│   │           ├── CSDN-138197137-16.png
│   │           ├── CSDN-138259590-01.png
│   │           ├── CSDN-138259590-02.png
│   │           ├── CSDN-138259590-03.png
│   │           ├── CSDN-138259590-04.png
│   │           ├── CSDN-138259590-05.png
│   │           ├── CSDN-138259590-06.png
│   │           ├── CSDN-138259590-07.png
│   │           ├── CSDN-138259590-08.png
│   │           └── CSDN-138259590-09.png
│   ├── 09-Reflection/
│   │   ├── Reflection/
│   │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │   │   ├── 01-技术文档/
│   │   │   │   ├── Reflection原始论文索引.md
│   │   │   │   └── Reflection技术术语表.md
│   │   │   ├── 02-原理解析/
│   │   │   │   ├── 001 同一模型的两个角色.ipynb
│   │   │   │   ├── 002 批评者视角与消息转换.ipynb
│   │   │   │   ├── 003 反馈驱动的逐轮修订.ipynb
│   │   │   │   └── 004 迭代边界与会话隔离.ipynb
│   │   │   └── 03-独立实现/
│   │   │       └── 001 原生Python实现Reflection.ipynb
│   │   └── Reflexion/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 01-技术文档/
│   │       │   ├── Reflection框架解析-CSDN.md
│   │       │   ├── Reflexion原始论文索引.md
│   │       │   └── Reflexion技术术语表.md
│   │       ├── 02-原理解析/
│   │       │   ├── 001 结构化初稿与自我批评.ipynb
│   │       │   ├── 002 校验失败与有限重试.ipynb
│   │       │   ├── 003 批量检索与引用核验.ipynb
│   │       │   └── 004 修订循环与实际计数.ipynb
│   │       ├── 03-独立实现/
│   │       │   └── 001 原生Python实现Reflexion.ipynb
│   │       └── images/
│   │           ├── CSDN-138392568-01.png
│   │           ├── CSDN-138392568-02.png
│   │           ├── CSDN-138392568-03.png
│   │           ├── CSDN-138392568-04.png
│   │           ├── CSDN-138392568-05.png
│   │           ├── CSDN-138392568-06.png
│   │           ├── CSDN-138392568-07.png
│   │           └── CSDN-138392568-08.png
│   ├── 10-Multi-Agent/ *
│   ├── 11-MCP/ *
│   ├── 12-A2A/ *
│   ├── 13-Context-Engineering/ *
│   └── 14-Agent-Evaluation/ *
├── 04-源码解析/
│   ├── 框架源码/ *
│   │   ├── LangChain/
│   │   ├── LangGraph/
│   │   └── CrewAI/
│   ├── 开源项目/ *
│   │   ├── AutoGPT/
│   │   ├── OpenManus/
│   │   └── Generative-Agents/
│   └── 论文复现/
│       ├── Adaptive-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Agentic-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── CRAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── LATS/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── LLMCompiler/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Plan-and-Execute/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── ReAct/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Reflection/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Reflexion/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── ReWOO/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Self-Discover/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── Self-RAG/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       ├── TNT-LLM/
│       │   └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│       └── ToT/
│           └── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 05-对比实验/
│   ├── 框架对比/ *
│   ├── 大模型对比/ *
│   ├── Agent架构对比/ *
│   ├── RAG方案对比/ *
│   ├── Memory方案对比/ *
│   └── 性能与成本对比/ *
├── 06-项目实战/
│   ├── 智能客服/ *
│   ├── NL2SQL/ *
│   ├── 知识库问答/ *
│   ├── 多智能体协作/ *
│   └── Deep-Research/ *
├── 07-个人实验/
└── 08-公共资源/
    ├── 数据集/ *
    ├── 测试数据/ *
    ├── 图片/ *
    └── Notebook模板/
        └── 000 代码解析与验证模板.ipynb
```

</details>

### Four examples for future work

These examples show how to organize future studies. Adapt them to the framework, paper or task. They do not count toward completed work.

<details>
<summary>Show framework, core technique, source and comparison examples</summary>

```text
02-框架学习/LangGraph/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── requirements.txt
├── 01-基础入门/
│   ├── 001 第一个LangGraph应用.ipynb
│   ├── 002 State状态定义与传递.ipynb
│   ├── 003 Node节点定义与执行.ipynb
│   ├── 004 Edge边与条件分支.ipynb
│   └── 005 Graph编译与运行.ipynb
├── 02-工具调用/
├── 03-状态管理/
├── 04-记忆与持久化/
├── 05-循环与终止条件/
├── 06-多智能体协作/
├── 07-人机协作/
├── 08-流式输出/
├── 09-异常处理/
└── 10-综合案例/

03-核心技术/03-Function-Calling/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 Function Calling基本原理.ipynb
├── 002 Python函数与参数定义.ipynb
├── 003 JSON Schema参数描述.ipynb
├── 004 模型如何选择函数.ipynb
├── 005 模型如何生成函数参数.ipynb
├── 006 Python如何执行函数.ipynb
├── 007 函数执行结果如何返回模型.ipynb
├── 008 多轮函数调用实现.ipynb
├── 009 并行函数调用实现.ipynb
├── 010 函数调用异常处理.ipynb
└── 011 完整实现与验证.ipynb

04-源码解析/开源项目/AutoGPT/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 项目整体架构解析.ipynb
├── 002 Agent实例化过程.ipynb
├── 003 run方法执行流程.ipynb
├── 004 Prompt构建过程.ipynb
├── 005 大模型调用过程.ipynb
├── 006 模型输出解析过程.ipynb
├── 007 Command命令执行过程.ipynb
├── 008 Memory读写过程.ipynb
├── 009 Agent循环控制机制.ipynb
└── 010 finish停止条件解析.ipynb

05-对比实验/框架对比/001-多智能体任务委派/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 实验方案.md
├── 测试数据.json
├── 001 原生Python实现.ipynb
├── 002 LangChain实现.ipynb
├── 003 LangGraph实现.ipynb
├── 004 CrewAI实现.ipynb
├── 005 AutoGen实现.ipynb
├── 006 OpenAI Agents SDK实现.ipynb
├── 007 实验结果分析.ipynb
└── 实验报告.md
```

</details>

## Study guidelines

### Filing and naming

- File courses by platform, author and course, two-digit chapter with topic, then `P` plus a three-digit part number and title. Use the Bilibili part number as the key. Group frameworks by name and comparisons by task.
- Number notebooks like `001 Topic.ipynb`. Begin with a complete example, then explore the code, compare approaches and verify results. Reserve `000` for templates. Keep local data and figures in `data/` and `images/`. Put shared material in `08-公共资源/`.
- Put teaching code in executable `.ipynb` files. Use `.py` for independent app entry points, shared modules or automated tests when needed. Write explanations and comments in Chinese, preserve technical terms in English and use English identifiers.
- Maintain English, Chinese, Japanese and French READMEs at project, course and lesson level. English is the default. Update directories, progress, dependencies and relative links together.

### How to teach one question in a notebook

1. **Context and goal.** Describe a concrete problem, use case, prerequisites and success criteria. Invite the reader to predict the result.
2. **Attribution.** Cite a video timestamp, documentation, paper or source file. Label verified original code, independent reproductions and extensions. Identify live and simulated model calls.
3. **Mechanism.** Diagram the input, model decision, tool execution, return value and stopping condition. Explain what the model, Python and the framework each do.
4. **Environment and example.** Record the kernel, Python and key dependency versions, data and settings. Give a runnable example and explicitly load any shared notebooks.
5. **Code walkthrough.** Address one question per cell. Explain key syntax, callers, arguments, return values and design decisions. Inspect intermediate values, types and message order.
6. **Results.** Save actual output. Explain what produced it and any divergence from the prediction. Remove secrets, personal data and irrelevant logs.
7. **Source tracing.** When tracing internals, record the repository, version or commit, file and line numbers. Show callers, callees and actual arguments. Distinguish evidence from inference.
8. **Controls and failures.** Change one variable at a time. Cover normal, boundary and failure cases. Explain the cause and remedy. Assert both answers and call order.
9. **Summary and exercise.** State limitations, open questions and related links. Leave an editable exercise. Restart the kernel, run all cells and inspect the output.

### Comparisons and reports

Define the task, expected output and acceptance criteria first. Hold model version, input, tool capabilities and budget constant where possible. Record deviations and repetitions. Compare implementation steps, code complexity, execution paths, model calls, input and output tokens, time, cost, correctness, stability and maintainability. Label measured, inferred and unmeasured values. Offline call counts do not establish online costs.

## Python and Jupyter

The project kernel is configured on this PC. The launcher prefers a local JupyterLab installation and can reuse the existing AI-Agent-Study installation. For a fresh computer only, open PowerShell in the project root and run these commands.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt "jupyterlab==4.5.7"
.\.venv\Scripts\python.exe -m ipykernel install --prefix "$PWD\.venv" --name ai-agent-course-lab --display-name "AI Agent Course Lab (Python 3.12)"
& '.\打开 JupyterLab.cmd'
```

Reuse the default kernel when possible. For incompatible dependencies, historical code or a separate application, use `.venv-topic/`, record its dependencies and assign a distinct kernel name. Install frameworks as needed. P008 runs offline. Leave `.env.example` blank and keep credentials only in an ignored `.env` file. Never save them in cell output.
