# LATS · Paper and implementation

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Project](../../../README.md) · [LangGraph tutorial](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.md) · [Search and planning](../../../03-核心技术/07-Planning/LATS/README.md)

**[Language Agent Tree Search Unifies Reasoning, Acting, and Planning in Language Models](https://proceedings.mlr.press/v235/zhou24r.html)**

Trace one candidate from the paper to the code. The authors describe selection, expansion, evaluation, simulation, backpropagation and reflection. LangGraph groups these operations into two graph nodes, with the search tree held in state.

This folder maps the paper to the tutorial and links to local tests. The paper’s benchmarks have not been reproduced. The early preprints and the proceedings report different HumanEval figures. See the version table before citing them.

[Paper index](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md) · [arXiv v3](https://arxiv.org/abs/2310.04406v3) · [GitHub · andyz245](https://github.com/andyz245/LanguageAgentTreeSearch)

## Follow the search tree

- **C07**　Inspect selection, scoring and backpropagation
- **C15–C20**　Follow initial generation, tool execution and reflection
- **C22–C27**　Expand a branch and decide whether to stop
- **C30–C33**　Inspect upstream runs and the choice of the final answer

[Annotated walkthrough](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Offline LangGraph experiment](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) · [Full example in plain Python](../../../03-核心技术/07-Planning/LATS/03-独立实现/001%20原生Python实现LATS.ipynb)

For the duration query, a width of 5 produced two expansions, 11 nodes and the answer **55:50**. A solution at the root skips expansion. A failed search can stop at height 6. Check for a solved leaf before trusting the selected result.
