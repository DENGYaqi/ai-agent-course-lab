# AI Agent Course Lab

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

Study agents through executable Python notebooks. Follow a course, trace the internals of a framework or give several implementations the same task and compare the calls they make.

[AI大模型码农 · AI agent development for beginners](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.md)　·　[P008 · Agent development patterns](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/README.md)　·　[Copy the annotated notebook template](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb)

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
| `02-框架学习/` | Learn a framework’s API. P008 uses LangChain tool binding. Independent framework series are planned. | [003](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) |
| `03-核心技术/` | Study a mechanism across contexts. Progress from first principles to plain Python, model APIs, frameworks, source and controlled comparisons. | [005](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) |
| `04-源码解析/` | Trace framework or project code and reproduce papers. The LangChain 1.7.1 routing experiment is available. | [006](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) |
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
│   ├── LangGraph/ *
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
│   ├── 02-Prompt-Engineering/ *
│   ├── 03-Function-Calling/ *
│   ├── 04-Tool-Calling/ *
│   ├── 05-RAG/ *
│   ├── 06-Memory/ *
│   ├── 07-Planning/ *
│   ├── 08-ReAct/ *
│   ├── 09-Reflection/ *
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
│   └── 论文复现/ *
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
