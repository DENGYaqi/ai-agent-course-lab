# TNT-LLM 原始论文索引

[学习目录](../README.zh-CN.md) · [术语表](TNT-LLM技术术语表.md)

## 论文与版本

**TnT-LLM: Text Mining at Scale with Large Language Models**

中文题名译作《TnT-LLM：利用大语言模型进行大规模文本挖掘》。作者为 Mengting Wan、Tara Safavi、Sujay Kumar Jauhar、Yujin Kim、Scott Counts、Jennifer Neville、Siddharth Suri、Chirag Shah、Ryen W White、Longqi Yang、Reid Andersen、Georg Buscher、Dhruv Joshi、Nagu Rangan。

2024-03-18 首次提交 · [arXiv 版本记录](https://arxiv.org/abs/2403.12173) · [论文 PDF](https://arxiv.org/pdf/2403.12173)

## 对照教程

- 文本挖掘与标签分类　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/06-应用实战/04-TNT-LLM/001%2004-TNT-LLM官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/tnt-llm/tnt-llm.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/06-应用实战/04-TNT-LLM/LICENSE)

下文按原始 Notebook 的文件顺序定位，Markdown 与代码单元一起从 1 计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 怎样从无标签对话得到可反复使用的分类器

论文题名用 TnT-LLM，教程标题及本地目录写作 TNT-LLM。论文按两个阶段组织，一是生成并迭代改进分类体系，二是用大模型标注样本，为轻量监督分类器提供训练数据。教程为说明部署过程，将后半段进一步拆开，列出生成分类体系、标注、训练与部署三个环节。

| 教程位置 | 实现 | 读代码时应区分 |
| --- | --- | --- |
| 第 6–20 单元 | 摘要、分批、生成分类体系、更新和复审 | 第 20 单元根据 clusters 里已有修订记录数与 minibatches 数目判断是否继续更新。这里数的是历次体系版本，不能当成类别数。 |
| 第 23、26、28 单元 | 从配置的 LangSmith 项目获取记录，抽取至多 1,000 条，展示最终分类表 | 示例并没有附上论文使用的全部 Bing Copilot 原始对话。 |
| 第 30、31 单元 | 大模型根据分类体系给文档贴标签 | parse_labels 提取 category，多条时记录警告并选第一条。若没有匹配项，直接索引第一项会失败。 |
| 第 33、35 单元 | 生成嵌入，按 80% 与 20% 划分训练和测试数据，训练有类别权重的逻辑回归模型 | 测试准确率与加权 F1 的标签来自上游伪标注。它们衡量对这些标签的符合程度，不能直接解释成人工标注正确率。 |
| 第 37、39、41、42 单元 | 保存模型与类别顺序，重新装载，编码新输入并预测类别 | 后续应用仍需兼容的向量编码器。此处示范如何调用分类链，未证明已经部署了在线服务。 |

### 先确认训练目标，再读指标

先选几条已知意图的匿名样本，检查分类体系能否区分它们。再检查大模型分配的标签，最后看轻量分类器能否复现这些标签。即使最后一步完全一致，若两个原始类别就定义得含混，仍需先回去修改分类体系。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
