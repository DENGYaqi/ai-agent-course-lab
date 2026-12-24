# LangGraph · TNT-LLM

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../../../README.md) · [Tutorial index](../../README.md) · [Offline reader](../../index.html)

**Build a taxonomy and train a classifier with TNT-LLM**

**[Bilingual reader](04-TNT-LLM中英对照.html)** · [Principles and implementation](../../../../../03-核心技术/02-Prompt-Engineering/TNT-LLM/README.md) · [Research and code](../../../../../04-源码解析/论文复现/TNT-LLM/README.md)

In JupyterLab select **AI Agent Course Lab (Python 3.12)**. Run 003 and 004 in fresh kernels. Neither needs credentials. Keep the filename and contents of 001 intact.

| File | What to check |
| --- | --- |
| [001 Original](001%2004-TNT-LLM官方原版.ipynb) | File from the pinned commit. 19 narrative cells, 24 code cells and 5 saved outputs. |
| [002 Chinese translation](002%2004-TNT-LLM官方教程中文版.ipynb) | Chinese text in source order. Expand the notes for comments, prompts, figures and results. |
| [003 Code walkthrough](003%2004-TNT-LLM代码逐段精讲.ipynb) | Verify the SHA-256 of 001 and trace the cited lines in 6 code cells. |
| [004 Execution checks](004%2004-TNT-LLM执行流程验证.ipynb) | Test graph behavior with LangGraph and fixed inputs in 8 code cells. |

Inspect upstream examples in 001 and 002 for package installs, network requests, file writes and API costs before execution. Local results in 003 and 004 use fixed examples for external services and model replies.

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/tnt-llm/tnt-llm.ipynb) · [Source notes](来源与版本说明.md) · [Local dependencies](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)
