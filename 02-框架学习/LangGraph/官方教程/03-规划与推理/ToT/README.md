# LangGraph · Tree of Thoughts

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../../../README.md) · [Tutorial index](../../README.md) · [Offline reader](../../index.html)

**Follow expansion, scoring and pruning in the Game of 24**

**[Bilingual reader](ToT中英对照.html)** · [Principles and implementation](../../../../../03-核心技术/07-Planning/ToT/README.md) · [Research and code](../../../../../04-源码解析/论文复现/ToT/README.md)

In JupyterLab select **AI Agent Course Lab (Python 3.12)**. Run 003 and 004 in fresh kernels. Neither needs credentials. Keep the filename and contents of 001 intact.

| File | What to check |
| --- | --- |
| [001 Original](001%20ToT官方原版.ipynb) | File from the pinned commit. 7 narrative cells, 10 code cells and 4 saved outputs. |
| [002 Chinese translation](002%20ToT官方教程中文版.ipynb) | Chinese text in source order. Expand the notes for comments, prompts, figures and results. |
| [003 Code walkthrough](003%20ToT代码逐段精讲.ipynb) | Verify the SHA-256 of 001 and trace the cited lines in 6 code cells. |
| [004 Execution checks](004%20ToT执行流程验证.ipynb) | Test graph behavior with LangGraph and fixed inputs in 8 code cells. |

Inspect upstream examples in 001 and 002 for package installs, network requests, file writes and API costs before execution. Local results in 003 and 004 use fixed examples for external services and model replies.

[GitHub · 23961cff](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/tot/tot.ipynb) · [Source notes](来源与版本说明.md) · [Local dependencies](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)
