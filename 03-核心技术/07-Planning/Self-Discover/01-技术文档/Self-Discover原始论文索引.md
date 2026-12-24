# Self-Discover 原始论文索引

[学习目录](../README.zh-CN.md) · [术语表](Self-Discover技术术语表.md)

## 论文与版本

**Self-Discover: Large Language Models Self-Compose Reasoning Structures**

中文题名译作《Self-Discover：大语言模型自主组合推理结构》。作者为 Pei Zhou、Jay Pujara、Xiang Ren、Xinyun Chen、Heng-Tze Cheng、Quoc V. Le、Ed H. Chi、Denny Zhou、Swaroop Mishra、Huaixiu Steven Zheng。

2024-02-06 首次提交。[教程标注的社区实现](https://github.com/catid/self-discover) · [arXiv 版本记录](https://arxiv.org/abs/2402.03620) · [论文 PDF](https://arxiv.org/pdf/2402.03620)

## 对照教程

- 任务推理结构　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Self-Discover/001%20Self-Discover官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/self-discover/self-discover.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Self-Discover/LICENSE)

下文按原始 Notebook 的文件顺序定位，Markdown 与代码单元一起从 1 计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 先确定解题结构，再把结构用到题目上

论文关注模型如何自行挑出若干通用推理模块，把它们组织成适用于一类任务的结构，再用这个结构求解。教程把整个过程串成四个节点。一次运行展示了结构如何形成以及如何生成本题答案，无法单凭这一例比较不同模型间的迁移效果。

| 第 8 单元的节点 | 状态变化 | 需要检查的内容 |
| --- | --- | --- |
| select | 写入 selected_modules | 从原始模块库挑出与任务相符的方法。 |
| adapt | 写入 adapted_modules | 将通用方法改写成可以用于本题的操作。 |
| structure | 写入 reasoning_structure | 组织步骤的次序和结构。 |
| reason | 写入 answer，进入 END | 用前一阶段产出的结构作答。 |

### 读原件时的三个细节

- 第 6 单元从提示仓库读取四个模板。Notebook 固定提交并不会同时锁定远端模板。复现时要另记模板版本和实际内容。
- 第 10 单元先给 `task_example` 赋苹果算术题，随后又赋 SVG 路径选择题。调用 `app.stream` 时使用后者。重跑两题需要分成两次调用。
- 最后一个编号是 39，但原列表实际包含 31 个字符串元素。若干编号被注释掉，还有相邻字符串少了分隔逗号，被 Python 拼成了一个元素。可在不请求模型的情况下查看 `len(reasoning_modules)` 与 `reasoning_modules[-1]`。直接按最大编号统计会高估列表长度。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
