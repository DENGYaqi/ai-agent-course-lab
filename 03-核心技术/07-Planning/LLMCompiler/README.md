# LLMCompiler · Principles

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../README.md) · [Tutorial index](../../../02-框架学习/LangGraph/官方教程/README.md) · [Offline reader](../../../02-框架学习/LangGraph/官方教程/index.html)

**Schedule independent tasks and replan with LLMCompiler**

[Bilingual reader](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [Code walkthrough](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [Execution checks](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb)

[Research and code](../../../04-源码解析/论文复现/LLMCompiler/README.md)

[Research sources](01-技术文档/LLMCompiler原始论文索引.md) · [Glossary](01-技术文档/LLMCompiler技术术语表.md)

- [LLMCompiler框架解析-CSDN.md](01-技术文档/LLMCompiler框架解析-CSDN.md)

## Step-by-step checks

Each notebook runs independently with local data. Predict the branches and stopping conditions, check the printed values and assertions, then run the complete Python implementation.

- [001 流式解析与任务编号.ipynb](02-原理解析/001%20流式解析与任务编号.ipynb)
- [002 依赖图与参数解析.ipynb](02-原理解析/002%20依赖图与参数解析.ipynb)
- [003 就绪调度与实际并发.ipynb](02-原理解析/003%20就绪调度与实际并发.ipynb)
- [004 汇总决策与增量重规划.ipynb](02-原理解析/004%20汇总决策与增量重规划.ipynb)

**[Full Python implementation](03-独立实现/001%20原生Python实现LLMCompiler.ipynb)**
