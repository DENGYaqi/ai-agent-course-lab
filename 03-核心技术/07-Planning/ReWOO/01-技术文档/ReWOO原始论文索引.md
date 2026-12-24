# ReWOO 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](ReWOO技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/001%20ReWOO官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/LICENSE)

## 论文及版本

**ReWOO: Decoupling Reasoning from Observations for Efficient Augmented Language Models**

中文题名译作《ReWOO：将推理与观察解耦，提升增强语言模型的效率》。作者为 Binfeng Xu、Zhiyuan Peng、Bowen Lei、Subhabrata Mukherjee、Yuchen Liu、Dongkuan Xu。

2023-05-23 首次提交。[作者预印本 v1](https://arxiv.org/abs/2305.18323v1) · [arXiv 版本记录](https://arxiv.org/abs/2305.18323) · [论文 PDF](https://arxiv.org/pdf/2305.18323)

[中文框架解析、两条词元公式及提示译文](ReWOO框架解析-CSDN.md) · [LangChain 规划类智能体介绍](https://www.langchain.com/blog/planning-agents)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rewoo/rewoo.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**还不知道第一步的答案，如何先写第二步？** 图 02 中先用 `#E1` 表示鸡尾酒条目将要返回的资料。第二步先引用这个变量，等执行时再填入实际值。规划阶段不必读取每一步的观察，执行和求解阶段仍依赖真实证据。

| 阶段 | 论文与文章 | 固定教程中的实现位置 |
| --- | --- | --- |
| 规划 | 按任务写出相互依赖的计划及证据编号 | 第 9 单元给出提示，第 14 单元用正则表达式提取计划、编号、工具名和输入。 |
| 执行 | Worker 收集证据，后续任务可引用早期结果 | 第 17 单元按已收集结果数选下一步，替换输入里的编号，分派至 Google 或 LLM。 |
| 求解 | 将计划、证据和问题交给 Solver | 第 19 单元组装求解提示。第 21、22 单元在所有步骤完成后转到求解器。 |

### 三处值得核对的差异

- 名称中的 Without Observation 说的是**规划时无须等到每次观察**。图 01 的证据仍回到最终求解器。正文另有一种英文展开，读者可优先核对论文和教程标题。
- 图 06 中的工时演示使用 WolframAlpha 和 Calculator 名称。固定教程的第 17 单元只有 Google、LLM 两个分支，未知工具会抛出异常。第 16 单元的搜索后端是 Tavily。
- 图 07 的旧代码直接读取 results。固定教程的第 19 单元在没有该键时使用空字典。公式（2）计算规划与求解的词元，若执行器再调用 LLM，还应另计。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
