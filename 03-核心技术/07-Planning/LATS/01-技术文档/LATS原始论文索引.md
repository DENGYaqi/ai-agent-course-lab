# LATS 原始论文索引

[核心技术目录](../README.zh-CN.md) · [论文与实现对应关系](../../../../04-源码解析/论文复现/LATS/README.zh-CN.md) · [官方教程译本](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/002%20LATS官方教程中文版.ipynb)

**Language Agent Tree Search Unifies Reasoning, Acting, and Planning in Language Models**

中文题名译作《语言智能体树搜索将语言模型的推理、行动与规划统一起来》。

- 作者为 Andy Zhou、Kai Yan、Michal Shlapentokh-Rothman、Haohan Wang、Yu-Xiong Wang。
- 正式发表在第 41 届国际机器学习大会（ICML 2024），PMLR 第 235 卷，第 62138–62160 页。
- [会议论文页面](https://proceedings.mlr.press/v235/zhou24r.html) · [论文 PDF](https://proceedings.mlr.press/v235/zhou24r/zhou24r.pdf) · [arXiv 版本记录](https://arxiv.org/abs/2310.04406) · [作者代码仓库](https://github.com/andyz245/LanguageAgentTreeSearch)

## 为什么中文文章和正式论文的数字不同

| 稿本 | 日期 | 摘要中的 HumanEval 数字 |
| --- | --- | --- |
| [arXiv v1](https://arxiv.org/abs/2310.04406v1) | 2023-10-06 | 94.4% |
| [arXiv v2](https://arxiv.org/abs/2310.04406v2) | 2023-12-05 | 94.4% |
| [CSDN 解读](LATS框架解析-CSDN.md) | 2024-05-03 | 94.4% |
| [arXiv v3](https://arxiv.org/abs/2310.04406v3) | 2024-06-06 | 92.7% pass@1 |
| [ICML 2024 正式版](https://proceedings.mlr.press/v235/zhou24r.html) | 2024 | 92.7% pass@1 |

中文文章发表于 v3 之前，原文数字与早期版本的摘要一致。阅读实验结论时需要注明版本、评测指标、模型和任务，不能只对比两个百分比。本项目没有据此推断数值变化的原因，也没有在本地重跑这一基准。

## 阅读路线

1. 先看论文的搜索结构图，辨认一条轨迹中模型的行动、环境返回的观察与奖励。
2. 再按选择、扩展、评估、模拟、反向传播和反思检查论文算法。在 LangGraph 教程中，这些工作分布于模型链、工具节点、树节点和路由函数。
3. 比较论文作者的实验与教程里的两次示例调用。前者对任务表现作评测，后者展示图如何运行。本地实验另外用固定的课程时长数据检验实现细节。

本页是资料索引和版本核对记录。需要逐页阅读论文时，使用上方正式版 PDF。
