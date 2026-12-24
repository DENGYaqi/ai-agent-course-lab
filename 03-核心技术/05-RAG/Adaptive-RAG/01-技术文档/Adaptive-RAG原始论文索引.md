# Adaptive-RAG 原始论文索引

[学习目录](../README.zh-CN.md) · [术语表](Adaptive-RAG技术术语表.md)

## 论文与版本

**Adaptive-RAG: Learning to Adapt Retrieval-Augmented Large Language Models through Question Complexity**

中文题名译作《Adaptive-RAG：根据问题复杂度调整检索增强语言模型的策略》。作者为 Soyeong Jeong、Jinheon Baek、Sukmin Cho、Sung Ju Hwang、Jong C. Park。

NAACL 2024。2024-03-21 首次提交，2024-03-28 更新至 v2 · [arXiv 版本记录](https://arxiv.org/abs/2403.14403) · [论文 PDF](https://arxiv.org/pdf/2403.14403)

## 对照教程

- 在线教程　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/02-自适应RAG/001%2002-自适应RAG官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_adaptive_rag.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/02-自适应RAG/LICENSE)
- 本地模型教程　[本地官方原版](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/03-本地自适应RAG/001%2003-本地自适应RAG官方原版.ipynb) · [固定版本源码](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/rag/langgraph_adaptive_rag_local.ipynb) · [原版 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/05-检索增强/03-本地自适应RAG/LICENSE)

下文按原始 Notebook 的文件顺序定位，Markdown 与代码单元一起从 1 计数。 这些定位对应 LangGraph 提交 `23961cff61a42b52525f3b20b4094d8d2fba1744`。

## 到底是选择检索次数，还是选择资料来源

论文训练较小的分类模型，根据问题复杂度在不检索、一次检索和迭代检索之间选择。训练标签来自模型结果及已有数据集特征。两个 LangGraph 教程把这个思路用于**选择资料来源**，起点是在网络搜索和向量库之间路由。不能仅凭题为 Adaptive RAG 就认定完成了论文的三类复杂度分类训练。

| 路径 | 在线版第 26、28 单元 | 本地模型版第 21、23 单元 |
| --- | --- | --- |
| 初次决策 | `web_search` 或 `vectorstore` | `websearch` 或 `vectorstore`，名称少了下划线。 |
| 索引文档质量不足 | 过滤后没有可用文档时改写问题，回到检索 | 一旦遇到不相关的文档，标志可设成 Yes，随后转外部搜索。 |
| 答案缺少证据支持 | 返回生成节点重新回答 | 重试预算允许时重新生成。 |
| 答案有据但未解决问题 | 改写问题重新检索 | 预算允许时转外部搜索。 |
| 退出 | `useful` 到 END | `useful` 或 `max retries` 到 END。 |

### 观察一次混合检索

假设向量库给出一篇相关、一篇不相关的文档。在线版保留相关文档并可继续生成，本地模型版可能触发额外搜索。比较两份实现时，先看过滤后的文档和搜索标记，再看答案。即便语言模型在本机运行，图中仍有网络搜索分支。

## 证据范围

这里对照了论文记录与上述版本的代码。论文实验、官方文件保存的示例输出和本地执行结果需分别引用。本页不主张已重新运行论文基准或调用外部服务。
