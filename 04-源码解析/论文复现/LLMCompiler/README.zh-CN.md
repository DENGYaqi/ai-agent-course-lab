# LLMCompiler · 论文与代码

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**An LLM Compiler for Parallel Function Calling**

[论文与来源索引](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler原始论文索引.md) · [技术术语表](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler技术术语表.md)

- [LLMCompiler框架解析-CSDN.md](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler框架解析-CSDN.md)

索引说明论文、教程和本地实验之间的差异。这里复现关键机制，未重跑论文的模型评测。

**LLMCompiler 怎样识别可并行的任务，什么时候必须重新规划？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb)

[原理解析](../../../03-核心技术/07-Planning/LLMCompiler/README.zh-CN.md) · [原生 Python](../../../03-核心技术/07-Planning/LLMCompiler/03-独立实现/001%20原生Python实现LLMCompiler.ipynb)

- [001 流式解析与任务编号.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/001%20流式解析与任务编号.ipynb)
- [002 依赖图与参数解析.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/002%20依赖图与参数解析.ipynb)
- [003 就绪调度与实际并发.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/003%20就绪调度与实际并发.ipynb)
- [004 汇总决策与增量重规划.ipynb](../../../03-核心技术/07-Planning/LLMCompiler/02-原理解析/004%20汇总决策与增量重规划.ipynb)
