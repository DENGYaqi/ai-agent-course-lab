# Agent 系列之 LLM Compiler框架解析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138284351) · 2024-04-28 · [回到 LLMCompiler 学习目录](../README.zh-CN.md) · [技术术语表](LLMCompiler技术术语表.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保留原文顺序、署名、链接及所有配图。将网页排版转为 Markdown，配图使用本地相对路径。整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。原图中标示的来源和各自署名保持不变。文末的译注与对照由整理者编写，和作者正文分开标识。

## 原文

An LLM Compiler for Parallel Function Calling论文详细介绍了一种名为LLMCompiler的新方法，用于在语言模型中并行执行多个函数调用，以提高效率和准确性。

### <strong>论文摘要</strong>

【论文标题】：《An LLM Compiler for Parallel Function Calling》；

【发布时间】：2023.12.04；

【论文链接】：https://arxiv.org/abs/2312.04511；

【内容摘要】

这篇论文介绍了一种名为LLMCompiler的新方法，用于在语言模型中并行执行多个函数调用，以提高效率和准确性。该方法基于经典编译器的原则，包括规划、任务获取和执行三个组件。通过自动优化执行计划，LLMCompiler可以与开源和私有模型一起使用，并已在各种任务上进行了测试，取得了比现有方法更高的速度、成本节省和准确性的结果。

![电影推荐中的函数调用次数](../images/CSDN-138284351-01.png)

### <strong>主要内容</strong>

#### 方法描述

![规划器、任务获取单元与执行器](../images/CSDN-138284351-02.png)

LLMCompiler，旨在通过自动识别任务之间的依赖关系来优化大规模多模态推理问题的执行效率。该方法包括三个组件：一个LLM规划器（LLM Planner），一个任务获取单元（Task Fetching Unit）和一个执行器（Executor）。其中，LLM规划器负责生成一系列任务及其依赖关系，并使用预定义的提示引导其创建依赖并确保正确的语法；任务获取单元根据策略将任务分配给执行器，同时替换变量为前一任务的实际输出；执行器异步地执行任务，并将结果传递给后续任务。

此外，该方法还支持动态重新规划，即在未知中间结果的情况下适应执行流程。当出现复杂的分支结构时，执行器会将中间结果发送回LLM规划器，以便重新计划和分派任务。

#### 解决的问题

LLMCompiler的目标是优化大规模多模态推理问题的执行效率。传统的工具增强型LLMs通常需要手动指定任务之间的依赖关系，这可能会导致计算效率低下。而LLMCompiler则可以自动识别任务之间的依赖关系，并将其转化为执行顺序，从而实现更高效的计算。此外，LLMCompiler还支持动态重新规划，可以在未知中间结果的情况下适应执行流程，进一步提高了计算效率。

![按调用次数分组的准确率](../images/CSDN-138284351-03.png)

### <strong>LangChain实现</strong>

![流式调度与重新规划](../images/CSDN-138284351-04.png)

LLMCompiler 有以下主要组件：

Planner：流式传输任务的 DAG。每个任务都包含一个工具、参数和依赖项列表。

Task Fetching Unit：调度并执行任务。一旦满足任务的依赖性，该单元就会安排任务。由于许多工具涉及对搜索引擎或 LLM 的其他调用，因此额外的并行性可以显着提高速度（论文声称提高了 3.6 倍）。

Joiner：由LLM根据整个历史记录（包括任务执行结果）动态重新计划或结束，决定是否响应最终答案或是否将进度传递回（重新）计划代理以继续工作。

代码不贴了，可参考github：https://github.com/langchain-ai/langgraph/blob/main/examples/llm-compiler/LLMCompiler.ipynb?ref=blog.langchain.dev

<strong>总结一下，LLM Compiler与AcWOO类似，都通过宏观的计划与执行减少了Prompt内容，但LLM Compiler通过支持任务并发执行实现效率的显著提升。</strong>

---

关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。

<strong>Agent系列文章已经逐步更新：</strong>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-138284351-05.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-138284351-05.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-138284351-05.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-138284351-05.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-138284351-05.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

---

## 整理者附录 · 原图英文与中文对照

论文题名 An LLM Compiler for Parallel Function Calling 译为《用于并行函数调用的大语言模型编译器》。图 05 是链接图标，原始出处与实现差异另见 [LLMCompiler 原始论文索引](LLMCompiler原始论文索引.md)。

### 图 01　图 A.1，电影推荐中的函数调用次数分布

横轴 # Function Calls 是函数调用次数（4 至 8）。纵轴是相应比例。左图为 ReAct，中图为 ReAct 加额外提示，右图为 LLMCompiler。

**图注译文**　电影推荐基准的三组函数调用次数分布，分别来自 ReAct、加入专门提示以避免过早停止的 ReAct（对应表 1 中带 † 的 ReAct），以及 LLMCompiler。右图显示 LLMCompiler 每次都完成全部八部电影的搜索。左图显示 ReAct 容易提前退出，约 85% 的样例提前停止。定制提示将中图的分布推向更高的调用次数，但仍无法保证搜全八部电影。该实验采用 gpt-3.5-turbo。

### 图 02　从用户输入到任务执行器

用户输入（User Input）为“微软的市值需要增加多少才能超过苹果的市值？”大语言模型规划器（LLM Planner）输出任务有向无环图（DAG of Tasks）。图中变量和表达式按原样转录。

```text
$1 = search(Microsoft Market Cap)
$2 = search(Apple Market Cap)
$3 = math($1 / $2)
$4 = llm($3)
```

第一步查微软市值，第二步查苹果市值，第三步计算前两步的商，第四步把计算结果交给语言模型。图中的除法只给出比值，未单独写出对“需要增加多少”的最终换算。

任务获取单元（Task Fetching Unit）获取任务（Fetches Task）、解析依赖（Resolves Dependency）。右侧是执行器（Executor）。每个函数调用单元（Function Calling Unit）都画出了工具（Tool）与记忆（Memory）的双向联系。可用工具包括搜索（search）、数学计算（math）和语言模型（llm）。

### 图 03　图 A.2，按 ReAct 调用次数分组的准确率

绿色圆点代表 ReAct，紫色星号代表 LLMCompiler。纵轴 Accuracy (%) 是准确率。横轴 # Function Calls on ReAct 特指同一批样例在 **ReAct 下** 的调用次数，不代表两条曲线都只调用了这么多次。

**图注译文**　按 ReAct 函数调用次数给电影推荐样例分组，再用 ReAct 和 LLMCompiler 分别测量每组的准确率。图中 ReAct 调用次数减少与准确率降低相关，作者将其归因于提前退出。LLMCompiler 做出决定前确保完成全部八部电影的搜索，在相同样例上得到更高、更稳定的准确率。实验使用 gpt-3.5-turbo，结果取三次运行的平均值。

### 图 04　LangGraph 的执行与重新规划

1. 用户请求（User Request）交给规划器（Planner）。
2. 流式输出任务有向无环图（Stream Task DAG）。任务获取单元收到结果后尽快调度和并行执行任务。A 的结果 `${1}` 供 B、C 同时使用，D 等待 B 的 `${2}` 和 C 的 `${3}`。
3. 用任务结果更新状态（Update state with task results），交给汇总器（Joiner），它也承担重新规划的决策。
4. 4a 向用户答复（Respond to user）。4b 重新规划更多任务（Re-plan more tasks），进入下一轮。


**图片原始链接（按首次出现顺序）**

[图 01](https://i-blog.csdnimg.cn/blog_migrate/4c34e103afd74dc510eeffff2c3c598f.png) · [图 02](https://i-blog.csdnimg.cn/blog_migrate/01e4a1bad37fdaf8dbcbd320a5879b1c.png) · [图 03](https://i-blog.csdnimg.cn/blog_migrate/19ca8cf97ce51997d386670ffaa9ebe2.png) · [图 04](https://i-blog.csdnimg.cn/blog_migrate/8d5a79c0591d17411bd993551d52c7e8.png) · [图 05](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
