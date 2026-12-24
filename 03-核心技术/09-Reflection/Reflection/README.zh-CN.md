# Reflection · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**同一段草稿在作者和评审之间如何传递并修订？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/Reflection中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/003%20Reflection代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflection/004%20Reflection执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/Reflection/README.zh-CN.md)

[论文与来源索引](01-技术文档/Reflection原始论文索引.md) · [技术术语表](01-技术文档/Reflection技术术语表.md)

- [Reflection框架解析-CSDN.md](../Reflexion/01-技术文档/Reflection框架解析-CSDN.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 同一模型的两个角色.ipynb](02-原理解析/001%20同一模型的两个角色.ipynb)
- [002 批评者视角与消息转换.ipynb](02-原理解析/002%20批评者视角与消息转换.ipynb)
- [003 反馈驱动的逐轮修订.ipynb](02-原理解析/003%20反馈驱动的逐轮修订.ipynb)
- [004 迭代边界与会话隔离.ipynb](02-原理解析/004%20迭代边界与会话隔离.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现Reflection.ipynb)**
