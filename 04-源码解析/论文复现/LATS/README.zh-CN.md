# LATS · 论文与实现对照

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ 项目首页](../../../README.zh-CN.md) · [LangGraph 官方教程](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/README.zh-CN.md) · [搜索与规划原理](../../../03-核心技术/07-Planning/LATS/README.zh-CN.md)

**[Language Agent Tree Search Unifies Reasoning, Acting, and Planning in Language Models](https://proceedings.mlr.press/v235/zhou24r.html)**

跟踪一条候选路径，看看论文中的选择、扩展、评估、模拟、反向传播和反思，怎样落到 LangGraph 的两个执行节点里。搜索树保存在状态中，不同候选无需各自成为图节点。

这里提供论文与代码的对应关系，以及本地实验入口。尚未复现论文的基准测试。早期预印本与会议正式版的 HumanEval 数值不同，引用前请查看版本对照表。

[原始论文索引](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS原始论文索引.md) · [arXiv v3](https://arxiv.org/abs/2310.04406v3) · [GitHub · andyz245](https://github.com/andyz245/LanguageAgentTreeSearch)

## 沿着搜索树读代码

- **C07**　查看选择规则、评分与奖励回传
- **C15–C20**　追踪初始生成、工具执行与反思
- **C22–C27**　扩展一条路径并判断是否停止
- **C30–C33**　读取上游运行记录和最终答案

[代码逐段精讲](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [执行流程验证](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) · [原生 Python 完整实现](../../../03-核心技术/07-Planning/LATS/03-独立实现/001%20原生Python实现LATS.ipynb)

查时长时，候选宽度为 5 的实验扩展两轮，共 11 个节点，得到 **55:50**。根节点直接找到答案时，不会经过扩展节点。一直未解的案例在树高达到 6 时停止。读取结果前要确认是否真的存在已解决的叶节点。
