# LLMCompiler 原始论文索引

[核心技术目录](../README.zh-CN.md) · [技术术语表](LLMCompiler技术术语表.md) · [本地官方教程原件](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/001%20LLMCompiler官方原版.ipynb) · [官方代码的 MIT 许可](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LICENSE)

## 论文及版本

**An LLM Compiler for Parallel Function Calling**

中文题名译作《用于并行函数调用的大语言模型编译器》。作者为 Sehoon Kim、Suhong Moon、Ryan Tabrizi、Nicholas Lee、Michael W. Mahoney、Kurt Keutzer、Amir Gholami。

2023-12-07 首次提交，2024-06-05 更新至 v3。[ICML 2024 正式版](https://proceedings.mlr.press/v235/kim24y.html) · [arXiv 版本记录](https://arxiv.org/abs/2312.04511) · [论文 PDF](https://arxiv.org/pdf/2312.04511)

[中文解读、电影推荐实验与依赖图](LLMCompiler框架解析-CSDN.md) · [LangChain 设计说明](https://www.langchain.com/blog/planning-agents)

## 论文、中文文章与实现的对应关系

下文的单元号从 1 开始，按 [LangGraph 固定提交中的原始文件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/llm-compiler/LLMCompiler.ipynb) 计算，Markdown 和代码都计数。运行时的执行计数不用于定位。

**一张图上画了并行分支，两个任务就一定同时启动吗？** 图 04 的 A 完成后，B 和 C 都能拿到输入。是否重叠执行，还取决于调度器怎样启动它们。

| 设计 | 具体位置 | 要核对的行为 |
| --- | --- | --- |
| 规划器输出任务 | 第 11、16 单元 | 计划以流式方式送往调度器，后续任务通过编号引用前面的结果。 |
| 装配输入并调度 | 第 15 单元 | `_resolve_arg` 代入已有观察。`schedule_tasks` 对依赖未满足的任务用线程池等待，等待间隔为 0.25 秒。已就绪的分支直接调用 `schedule_task.invoke`，它旁边的线程池写法被注释掉。 |
| 汇总和重新规划 | 第 22、24、28 单元 | Joiner 在最终回答和重规划之间选择。前者在消息末尾留下 AIMessage，后者留下带反馈的 SystemMessage。条件边检查末条消息的类型。 |

### 如何读实验图

- 图 01 统计完成电影搜索的数量。图 03 按同一批任务在 ReAct 下的调用次数分组，给出两种方法在每组上的正确率。横轴不能直接读成两个系统共同的调用预算。
- 论文中的加速结果取决于工具耗时、依赖结构和调度方式。若要验证本地的并发程度，先记录同一批独立任务的开始和结束时间，再检查时间区间是否重叠。
- 单轮计划是有向无环图。外层图允许汇总器要求下一轮规划，两个层次可以同时存在。

## 使用范围

本页提供原始资料入口和源码阅读定位。论文作者的实验、教程保存的输出、中文作者的演示各有自己的条件。本页没有重新执行论文评测，也没有使用截图中的外部模型或服务。
