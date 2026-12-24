# ToT 原始论文索引

[学习目录](../README.zh-CN.md) · [术语表](ToT技术术语表.md)

## 论文与版本

**Tree of Thoughts: Deliberate Problem Solving with Large Language Models**

中文题名译作《思维树：用大语言模型审慎求解问题》。作者为 Shunyu Yao、Dian Yu、Jeffrey Zhao、Izhak Shafran、Thomas L. Griffiths、Yuan Cao、Karthik Narasimhan。

2023-05-17 首次提交，2023-12-03 的 v2 为 NeurIPS 2023 定稿 · [arXiv 版本记录](https://arxiv.org/abs/2305.10601) · [论文 PDF](https://arxiv.org/pdf/2305.10601)

## 对照教程

- 24 点搜索　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ToT/001%20ToT官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/tot/tot.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ToT/LICENSE)

下文按原始 Notebook 的文件顺序定位，Markdown 与代码单元一起从 1 计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 怎样从许多候选中挑出一个解

论文把有意义的中间步骤当作搜索单位。多条路径可以被比较、评估，必要时回退。论文考察了 24 点、创意写作和迷你填字题。本教程聚焦 24 点，以可计算的公式给候选打分。教程首段称之为广度优先搜索，具体实现每层只留下评分靠前的若干项，具有束搜索的宽度限制。

| 位置 | 可以沿着变量核对的事实 |
| --- | --- |
| 第 5 单元 | `Equation.compute` 按逆波兰表达式读入数字和运算符。两个操作数弹栈时先取右侧数，再取左侧数，减法和除法要看顺序。 |
| 第 11 单元 | 比较候选用到的数字和题目数字，排序后必须一致。计算成功时得分为 `1 / (1 + abs(24 - result))`，异常或者数字不符时为 0。 |
| 第 13 单元 | `expand` 请求候选，`score` 评分，`prune` 降序选取并增加深度。默认 k 为 5、保留宽度为 3、阈值为 0.9、最大深度为 10。 |

### 读图时容易漏掉的三个边界

1. 满足阈值与精确等于 24 是两个判定。结果为 24 时得 1，结果为 23.9 时约得 0.909，也会超过默认阈值。到达深度上限同样会停止，不能把终止当作必然求解成功。
2. 原版 `expand` 读取 `seed`，而 `should_terminate` 构造的 Send 写入 `somevalseed`。静态代码中这两个名字没有对齐。因此图上有多条扩展边，也不保证各分支能按预期读到各自的候选。
3. `should_terminate` 直接取第一个候选的分数。如果生成异常导致整层没有候选，需要单独处理空列表。原版函数没有在这个位置先做判空。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
