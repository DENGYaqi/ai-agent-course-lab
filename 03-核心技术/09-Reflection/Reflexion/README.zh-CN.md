# Reflexion · 原理解析

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [教程目录](../../../02-框架学习/LangGraph/官方教程/README.zh-CN.md) · [离线阅读](../../../02-框架学习/LangGraph/官方教程/index.html)

**Reflexion 如何把批评、搜索证据和引用写进下一版答案？**

[中英对照](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/Reflexion中英对照.html) · [代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/003%20Reflexion代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/004%20Reflexion执行流程验证.ipynb)

[论文与实现对照](../../../04-源码解析/论文复现/Reflexion/README.zh-CN.md)

[论文与来源索引](01-技术文档/Reflexion原始论文索引.md) · [技术术语表](01-技术文档/Reflexion技术术语表.md)

- [Reflection框架解析-CSDN.md](01-技术文档/Reflection框架解析-CSDN.md)

## 按步骤验证

每份笔记使用独立的本地数据，可在新的 Python 内核中运行。先预测分支和停止条件，再检查打印值与断言。最后运行原生 Python 实现，连起来看各步骤怎样传递状态。

- [001 结构化初稿与自我批评.ipynb](02-原理解析/001%20结构化初稿与自我批评.ipynb)
- [002 校验失败与有限重试.ipynb](02-原理解析/002%20校验失败与有限重试.ipynb)
- [003 批量检索与引用核验.ipynb](02-原理解析/003%20批量检索与引用核验.ipynb)
- [004 修订循环与实际计数.ipynb](02-原理解析/004%20修订循环与实际计数.ipynb)

**[原生 Python 完整实现](03-独立实现/001%20原生Python实现Reflexion.ipynb)**
