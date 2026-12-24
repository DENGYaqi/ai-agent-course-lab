# Reflexion 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](Reflexion技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/001%20Reflexion官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/Reflexion/LICENSE)

## 论文及版本

**Reflexion: Language Agents with Verbal Reinforcement Learning**

中文题名译作《Reflexion：使用语言强化学习的语言智能体》。NeurIPS 会议页面列出 Noah Shinn、Federico Cassano、Ashwin Gopinath、Karthik Narasimhan、Shunyu Yao。arXiv v4 的作者栏还列有 Edward Berman。引用时请采用所读版本所列的署名。

2023-03-20 首次提交，2023-10-10 更新至 v4。[NeurIPS 2023 正式版](https://proceedings.neurips.cc/paper/2023/hash/1b44b878bb782e6954cd888628510e90-Abstract-Conference.html) · [arXiv v4](https://arxiv.org/abs/2303.11366v4) · [arXiv 版本记录](https://arxiv.org/abs/2303.11366) · [论文 PDF](https://arxiv.org/pdf/2303.11366)

[中文文章、历史代码截图及译注](Reflection框架解析-CSDN.md) · [LangChain 反思智能体说明](https://www.langchain.com/blog/reflection-agents) · [基础 Reflection 对照](../../Reflection/01-技术文档/Reflection原始论文索引.md)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/reflexion/reflexion.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**一次失败如何影响下次尝试？** 论文把反馈转化为语言经验，存入情景记忆，供后续尝试参考。该机制可在不更新模型权重的情况下改变后续行为。中文文章标题写作 Reflection，但正文所列的论文题名和 arXiv 编号均指向 Reflexion。

| 对照对象 | 机制 | 需要分开的概念 |
| --- | --- | --- |
| 论文及原图 01 | 行动者、评估器与自我反思模块共享反馈和经验 | 图中的 short-term memory、long-term memory 指保存的轨迹与经验，不足以证明采用了 LSTM 循环神经网络。 |
| 中文文章截图 | 旧版 ToolExecutor 批量查找，初答和修订都受格式校验 | 原图 05 的三次机会是格式重试。是否已有可验证的事实仍需另外判断。 |
| 固定 LangGraph 教程 | 第 11、12、15 单元定义作答和修订结构。第 18 单元用 ToolNode 及两个绑定名称调用同一个批量查询函数 | 第 20 单元形成草稿、工具、修订循环。它是搜索辅助写作示例，不能据此推断已重现论文的全部评估与跨试验记忆。 |

### 不要把上限 5 当成五次修订

第 20 单元 `_get_num_iterations` 从后向前统计连续的 tool、ai 消息，碰到其他类型就停止。条件 `num_iterations > MAX_ITERATIONS` 中的上限为 5。假定每步恰好写一条，初稿后第一轮修订时计 3，第二轮计 5，第三轮计 7 才停止。若一轮产生多条工具消息，到达上限的时点也会变化。检查图的消息序列，比直接按变量名猜测更可靠。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
