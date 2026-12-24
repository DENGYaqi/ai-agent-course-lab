# Self-RAG 原始论文索引

[学习目录](../README.zh-CN.md) · [术语表](Self-RAG技术术语表.md)

## 论文与版本

**Self-RAG: Learning to Retrieve, Generate, and Critique through Self-Reflection**

中文题名译作《Self-RAG：通过自我反思学习检索、生成与评判》。作者为 Akari Asai、Zeqiu Wu、Yizhong Wang、Avirup Sil、Hannaneh Hajishirzi。

2023-10-17 首次提交 · [arXiv 版本记录](https://arxiv.org/abs/2310.11511) · [论文 PDF](https://arxiv.org/pdf/2310.11511)

## 对照教程

- 在线教程　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/06-自反思RAG/001%2006-自反思RAG官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_self_rag.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/06-自反思RAG/LICENSE)
- 本地模型教程　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/07-本地自反思RAG/001%2007-本地自反思RAG官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_self_rag_local.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/07-本地自反思RAG/LICENSE)

下文按原始 Notebook 的文件顺序定位，Markdown 与代码单元一起从 1 计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 回答错了，应重新生成还是重新找资料

论文训练模型在需要时检索，并通过特殊反思词元判断文档与回答。固定教程用若干模型调用和图的条件边表示类似判断。在线版看第 10、12、13、17、19 单元，本地模型版看第 18、20 单元。两者都从 retrieve 开始，因此都没有直接实现论文中按需选择“完全不检索”的训练机制。

| 检查顺序 | 判断结果 | 两份教程的下一步 |
| --- | --- | --- |
| 文档与问题有关吗 | 相关文档为空 | transform_query 改写问题，再 retrieve。 |
| 文档与问题有关吗 | 至少保留一份 | generate 生成回答。 |
| 回答被资料支持吗 | not supported | 沿用当前证据，返回 generate。 |
| 有支持的回答解决了问题吗 | not useful | 改写并重新检索，改变证据来源。 |
| 两类检查均通过 | useful | END。 |

### 证据支持与答题效果分别检验

假设用户问“这项服务何时上线”，资料给出了上线日期和开发团队。若回答只列团队，内容可以完全有据，却没有回答日期。这是“有依据但没答题”的例子。若回答给出资料未记载的日期，先处理“缺少依据”。这两个分支的返回节点不同。

原图的回路中没有把固定次数写成通过判据。实测时还要检查调用配置、异常和执行上限，图因到达上限退出不能记作 useful。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
