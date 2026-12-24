# ReWOO · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**规划时还没拿到工具结果，ReWOO 怎样写出后续步骤？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/ReWOO中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/003%20ReWOO代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReWOO/004%20ReWOO执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/ReWOO/README.zh-CN.md)

[论文与来源索引](01-技术文档/ReWOO原始论文索引.md) · [技术术语表](01-技术文档/ReWOO技术术语表.md)

- [ReWOO框架解析-CSDN.md](01-技术文档/ReWOO框架解析-CSDN.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 一次规划与步骤解析.ipynb](02-原理解析/001%20一次规划与步骤解析.ipynb)
- [002 证据变量与引用替换.ipynb](02-原理解析/002%20证据变量与引用替换.ipynb)
- [003 工作节点与进度路由.ipynb](02-原理解析/003%20工作节点与进度路由.ipynb)
- [004 求解器与证据核验.ipynb](02-原理解析/004%20求解器与证据核验.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现ReWOO.ipynb)**
