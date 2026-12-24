# AI Agent 学习与技术实验室

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

用可运行的 Python 笔记学习 Agent。你可以跟一门课、拆开一个框架的实现，或让几种方案完成同一项任务，再根据实际调用和结果比较它们。

[AI大模型码农 · AI Agent 开发零基础教程](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.zh-CN.md)　·　[P008 · Agent 开发典型范式](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/README.zh-CN.md)　·　[复制代码解析与验证模板](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb)

## 从第一个实验开始

双击根目录的 `打开 JupyterLab.cmd`，选择 **AI Agent Course Lab (Python 3.12)** 内核。按 `Shift + Enter` 逐格运行，最后使用「重启内核并运行所有单元」检查是否依赖了上一次运行留下的状态。结束时在启动窗口按 `Ctrl+C`，按提示确认。

先打开 001，运行到 `P8 时长`，预测谁会读取数据，再看 005 的回调。只想弄清程序如何停止，可以直接打开 006。002–008 通过 `%run` 自动载入同目录的 001，请把这组笔记放在一起。

[001 Agent Supervisor 完整示例](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb)　·　[006 Agent 循环与停止条件](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb)　·　[学习笔记与验证记录](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

P008 已完成主管委派这一组 8 份笔记。其他分集仅收录索引。 三条路径都得到 **55:50**。直接调用工具、调用专员、由主管委派分别触发 **0、2、4** 次离线模型调用。4 项回归验证全部通过，覆盖标题、时长、未收录分集和不支持的字段。这些结果仅适用于当前规则，未测真实模型的理解能力或费用。

## 学习地图与进度

每一份实现只维护一个位置。按主要学习目的归档，通过相对链接从其他主题跳转。下表中的数字链接可直接打开 P008 的相关实验。

| 目录 | 学习目的与当前内容 | 入口 |
| --- | --- | --- |
| `01-课程学习/` | 跟视频、书籍或官方教程学习。现有 1 套 B 站课程，索引 94 个分集。 | [课程首页](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.zh-CN.md) |
| `02-框架学习/` | 学习具体框架的 API 与用法。当前在 P008 用 LangChain 绑定工具，独立框架系列待建。 | [003](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) |
| `03-核心技术/` | 脱离具体课程理解一个机制。可沿原理、原生 Python、模型 API、框架、源码、对照实验的顺序深入。 | [005](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) |
| `04-源码解析/` | 追踪框架、开源项目或论文实现。现有 LangChain 1.7.1 工具循环的源码实验。 | [006](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) |
| `05-对比实验/` | 给不同实现相同的任务。已比较三种调用入口，跨框架实验待做。 | [007](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) |
| `06-项目实战/` | 整合多个组件交付可运行应用。规划方向包括客服、NL2SQL、知识库、多智能体和深度研究。 | — |
| `07-个人实验/` | 记录自己的猜想、小实验和失败结果。经验证的内容再归入相应主题。 | — |
| `08-公共资源/` | 存放跨主题复用的模板、数据和图片。已有可执行的 Notebook 模板。 | [复制代码解析与验证模板](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb) |

## 完整目录结构

`*` 表示计划项，标记也适用于该目录的全部下级。先建学习入口，具体主题学到再建。四种语言保留磁盘上的真实中文路径。`.venv/` 只在本机生成。

<details>
<summary>展开完整目录</summary>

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

### 其他四类内容的目录示例

以下路径均为规划示例，按实际框架、论文或任务调整。示例不计入已完成的学习进度。

<details>
<summary>查看框架、核心技术、源码和对比实验示例</summary>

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

## 学习规范

### 如何归档和命名

- 课程按「平台 / 作者-课程名 / 两位章节号-主题 / P三位分集号-标题」归档。以 B 站的分集号为主键。独立框架按框架名建目录，对比实验按任务建目录。
- 笔记按 `001 主题.ipynb` 排序，从完整案例过渡到拆解、对照和验证。`000` 留给模板。专用数据和图片随笔记放在 `data/`、`images/`，通用资源放在 `08-公共资源/`。
- 教学示例使用 `.ipynb`，保留可执行源码。独立应用入口、共用模块或确需自动化的测试才使用 `.py`。中文讲解和注释保留英文技术名词，变量和函数使用英文。
- 项目、课程、课节使用英、中、日、法四份 README。英文为默认入口。新增内容时同步更新目录、进度、依赖和相对链接。

### 一份 Notebook 如何讲清一个问题

1. **背景与目标**　提出具体问题、应用场景、所需前置知识和成功标准。先让读者预测结果。
2. **来源与归属**　标明视频时间点、文档、论文或源码地址。区分可核对的原始代码、跟课复现和个人拓展。说明模型使用真实服务还是模拟回复。
3. **原理与流程**　用流程图标出输入、模型判断、工具执行、返回值和停止条件。区分模型、Python 与框架各自的职责。
4. **环境与完整示例**　列出内核、Python 及关键包版本，明确数据和配置。先给可运行路径，复用其他笔记时显式载入。
5. **分段代码与逐行解析**　一个单元解决一个问题。解释关键语法、调用者、参数、返回值和设计原因。打印中间变量的值、类型及消息顺序。
6. **真实输出与解释**　保存实际输出，解释每一步如何产生结果，指出与预测不符的地方。清除密钥、个人信息与无关日志。
7. **源码追踪**　需要深入时记录仓库、版本或提交、文件路径及行号，列出上下游函数与实际参数。把源码能证明的行为与推断分开。
8. **对照与异常**　一次只改变一个条件。覆盖正常输入、边界与失败路径，说明异常原因和修复方式，用断言同时验证答案与调用顺序。
9. **总结与练习**　记录适用范围、未验证事项和相关笔记链接。留下可亲手修改的练习。交付前重启内核、运行全部单元并检查输出。

### 对比实验与结果记录

先写任务、预期输出和通过条件。尽量固定模型及版本、输入、工具能力和预算，记录无法统一的条件及重复次数。比较实现步骤、代码复杂度、执行路径、模型调用次数、输入与输出 Token、耗时、费用、正确性、稳定性和维护难度。报告逐项注明实测、推断或未测。离线调用次数不能换算成线上费用。

## Python 与 Jupyter 环境

当前电脑已配置项目内核，启动器优先使用项目内的 JupyterLab，也可复用本机已有的 AI-Agent-Study 环境。仅在新电脑重建时，从项目根目录运行下面的 PowerShell 命令。

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt "jupyterlab==4.5.7"
.\.venv\Scripts\python.exe -m ipykernel install --prefix "$PWD\.venv" --name ai-agent-course-lab --display-name "AI Agent Course Lab (Python 3.12)"
& '.\打开 JupyterLab.cmd'
```

优先复用默认内核。遇到依赖冲突、历史源码或独立应用时，另建 `.venv-主题/`，记录依赖版本并使用独立内核名。不要把所有框架装进同一环境。P008 全程离线，`.env.example` 可留空。本地密钥只放在受忽略的 `.env` 中，笔记输出不得包含密钥。
