# Plan-and-Execute · 论文与代码

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**Plan-and-Solve Prompting: Improving Zero-Shot Chain-of-Thought Reasoning by Large Language Models**

[论文与来源索引](../../../03-核心技术/07-Planning/Plan-and-Execute/01-技术文档/Plan-and-Execute原始论文索引.md) · [技术术语表](../../../03-核心技术/07-Planning/Plan-and-Execute/01-技术文档/Plan-and-Execute技术术语表.md)

- [Plan-and-Solve论文解析-CSDN.md](../../../03-核心技术/07-Planning/Plan-and-Execute/01-技术文档/Plan-and-Solve论文解析-CSDN.md)

索引说明论文、教程和本地实验之间的差异。这里复现关键机制，未重跑论文的模型评测。

> 上方论文提供相关背景。该教程有自己的实现和控制流程。

**执行一项任务后，怎样利用结果修改剩余计划？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/Plan-and-Execute中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/003%20Plan-and-Execute代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Plan-and-Execute/004%20Plan-and-Execute执行流程验证.ipynb)

[原理解析](../../../03-核心技术/07-Planning/Plan-and-Execute/README.zh-CN.md) · [原生 Python](../../../03-核心技术/07-Planning/Plan-and-Execute/03-独立实现/001%20原生Python实现Plan-and-Execute.ipynb)

- [001 目标拆解与有序计划.ipynb](../../../03-核心技术/07-Planning/Plan-and-Execute/02-原理解析/001%20目标拆解与有序计划.ipynb)
- [002 单步执行与历史累积.ipynb](../../../03-核心技术/07-Planning/Plan-and-Execute/02-原理解析/002%20单步执行与历史累积.ipynb)
- [003 根据观察重规划.ipynb](../../../03-核心技术/07-Planning/Plan-and-Execute/02-原理解析/003%20根据观察重规划.ipynb)
- [004 响应路由与终止保护.ipynb](../../../03-核心技术/07-Planning/Plan-and-Execute/02-原理解析/004%20响应路由与终止保护.ipynb)
