# Self-RAG · Principles

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../README.md) · [Tutorial index](../../../02-框架学习/LangGraph/官方教程/README.md) · [Offline reader](../../../02-框架学习/LangGraph/官方教程/index.html)

**Distinguish unsupported claims from off-topic answers in Self-RAG**

[Bilingual reader](../../../02-框架学习/LangGraph/官方教程/05-检索增强/06-自反思RAG/06-自反思RAG中英对照.html) · [Code walkthrough](../../../02-框架学习/LangGraph/官方教程/05-检索增强/06-自反思RAG/003%2006-自反思RAG代码逐段精讲.ipynb) · [Execution checks](../../../02-框架学习/LangGraph/官方教程/05-检索增强/06-自反思RAG/004%2006-自反思RAG执行流程验证.ipynb)

**Grade retrieval, factual support and usefulness locally**

[Bilingual reader](../../../02-框架学习/LangGraph/官方教程/05-检索增强/07-本地自反思RAG/07-本地自反思RAG中英对照.html) · [Code walkthrough](../../../02-框架学习/LangGraph/官方教程/05-检索增强/07-本地自反思RAG/003%2007-本地自反思RAG代码逐段精讲.ipynb) · [Execution checks](../../../02-框架学习/LangGraph/官方教程/05-检索增强/07-本地自反思RAG/004%2007-本地自反思RAG执行流程验证.ipynb)

[Research and code](../../../04-源码解析/论文复现/Self-RAG/README.md)

[Research sources](01-技术文档/Self-RAG原始论文索引.md) · [Glossary](01-技术文档/Self-RAG技术术语表.md)

## Step-by-step checks

Each notebook runs independently with local data. Predict the branches and stopping conditions, check the printed values and assertions, then run the complete Python implementation.

- [001 检索与空证据分支.ipynb](02-原理解析/001%20检索与空证据分支.ipynb)
- [002 依据不足与重新生成.ipynb](02-原理解析/002%20依据不足与重新生成.ipynb)
- [003 答非所问与重新检索.ipynb](02-原理解析/003%20答非所问与重新检索.ipynb)

**[Full Python implementation](03-独立实现/001%20原生Python实现Self-RAG.ipynb)**
