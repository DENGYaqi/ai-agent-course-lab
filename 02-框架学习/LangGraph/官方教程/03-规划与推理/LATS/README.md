# LATS · LangGraph tutorial

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../../../README.md) · [Search and planning](../../../../../03-核心技术/07-Planning/LATS/README.md) · [Paper and implementation](../../../../../04-源码解析/论文复现/LATS/README.md)

LATS explores several candidate answers to one question. The model proposes an action, a tool can return evidence, and a score travels back to earlier nodes. The graph chooses whether to expand again or stop.

**[Read English and Chinese side by side](LATS中英对照.html)**

Read 001 and 002 without running them. They contain package upgrades, credential prompts and calls to external services that may incur charges. The HTML reader works offline and never executes Python.

| Notebook | What to look for |
| --- | --- |
| [001 Official original](001%20LATS官方原版.ipynb) | Pinned source with the original two embedded diagrams, one rendered graph and seven saved output groups. |
| [002 Chinese translation](002%20LATS官方教程中文版.ipynb) | All 15 Markdown cells translated. All 19 code cells, execution counts and outputs preserved. Added notes cover prompts, comments, images, the bird table and all chess moves. |
| [003 Annotated walkthrough](003%20LATS代码逐段精讲.ipynb) | Use the original cell and line numbers to follow selection, scoring, tool routing and the final answer. |
| [004 Offline LangGraph experiment](004%20LATS执行流程验证.ipynb) | Run the graph with scripted candidates, local tools and deterministic feedback. Check the actual transitions. |

## Follow the search tree

Open JupyterLab from the project root and select **AI Agent Course Lab (Python 3.12)**. Restart the kernel and run all cells in 003 or 004. Keep 001 in place. The walkthrough reads its original bytes. Neither lesson requires an API key.

For the duration query, a width of 5 produced two expansions, 11 nodes and the answer **55:50**. A solution at the root skips expansion. A failed search can stop at height 6. Check for a solved leaf before trusting the selected result.

## Key references

[Source notebook](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/lats/lats.ipynb) · [Source and version notes](来源与版本说明.md) · [Local dependencies](requirements.txt) · [MIT · LangChain, Inc.](LICENSE)

[CSDN article in Chinese](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS框架解析-CSDN.md) · [Glossary](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS技术术语表.md) · [Paper index](../../../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md)

Course examples and local tests are separate from upstream results. The CSDN article keeps its own attribution and license.
