# Agent系列之LATS（Language Agent Tree Search）框架解析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138418668) · 2024-05-03 · [回到 LATS 学习目录](../README.zh-CN.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保持中文原文顺序、原始链接和图中署名。将网页排版转为 Markdown，配图改为本地相对路径。此整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。下方另附的图中文字译注与版本对照不属于作者正文。图片的来源和各自署名以原图为准。

## 原文

LATS:Language Agent Tree Search Unifies Reasoning Acting and Planning in Language Models,该框架将语言模型在规划、行动和推理方面的优势结合起来，以增强决策能力。

### 论文摘要

这篇论文介绍了一种名为LATS（Language Agent Tree Search）的框架，它将语言模型在规划、行动和推理方面的优势结合起来，以增强决策能力。LATS借鉴了基于模型强化学习中常用的蒙特卡罗树搜索方法，并利用环境提供外部反馈，从而实现更明智和适应性更强的问题解决机制。实验结果表明，在编程、HotPotQA和WebShop等不同领域中，LATS能够有效地进行决策并保持竞争性的推理性能。例如，在HumanEval上使用GPT-4时，LATS取得了94.4%的编程成绩；在WebShop上使用GPT-3.5时，平均得分为75.9。这证明了该方法的有效性和通用性。

### 主要内容

#### 方法描述

本文提出的LATS是一种基于蒙特卡罗树搜索（MCTS）的推理决策框架，旨在支持自然语言任务中的推理和决策。该框架通过将一个思考序列作为节点，使用预训练的语言模型来评估每个节点的价值，并根据环境反馈更新价值函数。同时，它还具有自我反思功能，可以从失败的轨迹中学习并提高其决策能力。

![相关方法的五项能力比较](../images/CSDN-01.png)

<em>表1：关于推理、行动和规划的相关工作的总结。LATS 是第一个结合了这三个领域的设计的工作，使其能够应用于所有相应的任务。</em><em>我们把搜索算法的使用称为规划，将语言模型生成的反馈用于自我反思，将过去文本语境的存储视为外部记忆，以供将来对解决方案进行更新</em><em>。</em>

从上表中可以看出LATS充分融合了计划、思考、行动、反思与记忆，效果也会更好。

#### 方法改进

与传统的基于MCTS的推理决策框架相比，LATS的主要改进在于：

1. 使用了蒙特卡罗树搜索算法，可以有效地探索可能的解决方案。
2. 利用了预训练的语言模型来评估节点的价值，从而更好地指导搜索过程。
3. 引入了自我反思机制，可以从失败的轨迹中学习并提高决策能力。

#### 解决的问题

本文主要解决了自然语言任务中的推理和决策问题。具体来说，它可以用于以下场景：

1. 推理问题：当输入一个问题时，可以通过LATS生成一系列中间想法（思考序列），最终得到答案。
2. 决策问题：当需要在多个选项之间做出选择时，LATS可以根据不同的情况生成不同的决策路径，并从中选择最优解。

总之，LATS提供了一种灵活、高效且可扩展的方式来处理自然语言任务中的推理和决策问题。

### 实现解析

![LATS 的六项操作](../images/CSDN-02.png)

我们先拆解下LATS主要内容，包含了节点选择、拓展、评分、执行、反向传播、反思。选择节点后进行拓展子节点，每个子节点通过LLM评分。任务不断执行直到达到设定的指定步数或获取最优质的结果，再将结果反向传播给各父节点进行更新。而输出内容经过LLM进行反思更新结果。

让我们看下LangChain中怎么实现的：

![语言智能体树搜索示例](../images/CSDN-03.png)

主要有四个主要步骤：

1. 选择：根据下面步骤 (2) 中的总奖励选择最佳的下一步行动。要么做出响应（如果找到解决方案或达到最大搜索深度），要么继续搜索。
2. 扩展和执行：生成 N（在我们的例子中为 5）个潜在操作以并行执行并执行它们。
3. 反思+评估：观察这些行动的结果并根据反思（以及可能的外部反馈）对决策进行评分。
4. 反向传播：根据结果更新根轨迹的分数。

总结一下，选择当前节点，行动、反思、评分，并将结果反向传播给父节点，同时根据节点数量是否达到上限以及结果情况决定是否继续向下延伸或输出结果。

LangChain的代码就不贴了，可访问查看：[langgraph/examples/lats/lats.ipynb at main · langchain-ai/langgraph · GitHub](https://github.com/langchain-ai/langgraph/blob/main/examples/lats/lats.ipynb?ref=blog.langchain.dev)

### 总结思考

LATS通过融合计划、思考、行动、反思与记忆，使用蒙特卡罗树搜索算法，相较ReAct、ToT、CoT、Reflection等框架具有显著优势，下图为LATS与其他框架的对比。

![三种搜索结构对照](../images/CSDN-04.png)

![树搜索与环境的反馈回路](../images/CSDN-05.png)

<strong>核心亮点之一在于引入了内部反思与外部条件反馈，将内外反馈条件作为记忆存储与利用，以获得更好的效果。</strong>

---

<strong>关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用方向。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。</strong>

以上是Agent系列框架的第7篇内容，欢迎点赞、转发。

<strong> Agent系列文章已经逐步更新：</strong>

[Agent系列之LATS（Language Agent Tree Search）框架解析](https://blog.csdn.net/letsgogo7/article/details/138418668)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138418668>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

[Agent 系列之Reflection框架解析](https://blog.csdn.net/letsgogo7/article/details/138392568)　![链接图标](../images/CSDN-06.png) <https://blog.csdn.net/letsgogo7/article/details/138392568>

---

## 整理者附录 · 原图英文对照

以下五组文字按原图顺序排列。数字和勾叉按图保留，以便对照原文的分类方法。图中出现的其他方法名仅用于读懂本篇 LATS，未在此扩展为其他课程。

### 图 1　推理、行动与规划相关工作的对照

| 方法（Approach） | 推理（Reasoning） | 行动（Acting） | 规划（Planning） | 自我反思（Self Reflection） | 外部记忆（External Memory） |
| --- | --- | --- | --- | --- | --- |
| CoT（Wei 等，2022） | ✓ | × | × | × | × |
| ReAct（Yao 等，2023b） | ✓ | ✓ | × | × | × |
| ToT（Yao 等，2023a） | ✓ | × | ✓ | ✓ | ✓ |
| RAP（Hao 等，2023） | ✓ | × | ✓ | × | ✓ |
| Self-Refine（Madaan 等，2023） | ✓ | × | × | ✓ | × |
| Beam Search（Xie 等，2023） | ✓ | × | × | ✓ | × |
| Reflexion（Shinn 等，2023） | ✓ | ✓ | × | ✓ | ✓ |
| LATS（本文方法） | ✓ | ✓ | ✓ | ✓ | ✓ |

图中表 1 的表注已在原文第一幅图下给出中文版本。该表按论文作者采用的标准分类。这里的“规划”特指使用搜索算法，“自我反思”特指使用语言模型生成的反馈，“外部记忆”指存储过去的文本上下文，以便将来更新解答。

### 图 2　LATS 的六项操作

原图的 Figure 3 从左至右依次为选择（Selection）、扩展（Expansion）、评估（Evaluation）、模拟（Simulation）、反向传播（Backpropagation）和反思（Reflection）。Input 是输入，S 和 S₁、S₂、S₃ 是状态，LM 是语言模型，Value 是价值，Output 是输出。

图注译文：先选择、扩展并评估一个节点，然后进行模拟，直到抵达终端节点。将得到的价值反向传播。如果轨迹失败，便生成反思，将其作为后续尝试的补充上下文。按顺序重复这些操作，直到预算耗尽或任务成功。

### 图 3　语言智能体树搜索

Language Agent Tree Search 为语言智能体树搜索。Generate 为生成，Reflect 为反思，Act 为行动。根节点的评分依次为 0.3、0.6、0.7。图右下角的文字为“重复操作，直到问题解决”。原图的编号依次为 1、2、2、3，分别是选择节点、生成新候选方案、行动并反思和打分、反向传播并更新父节点。

### 图 4　三种树形结构

图例从上到下分别为观察（Observation）、行动（Action）、奖励（Reward）、思考（Thought）。三幅子图依次是 a）思维树（Tree-of-Thoughts），b）通过规划进行推理（Reasoning via Planning），c）语言智能体树搜索（Language Agent Tree Search）。Input 为输入，Output 为输出，Reflection 为反思，Environment 为环境。S₁、S₂、S₃ 表示不同步骤的状态。

### 图 5　环境、反馈与搜索

LLM Agent（大语言模型智能体）把 Actions（行动）发送给 Environment（环境）。环境将 Obs / Reward（观察与奖励）反馈给 Context（上下文）。上下文和 Evaluation / Self-reflection（评估与自我反思）的结果进入 Memory（记忆）。记忆和 Tree Search（树搜索）交换 Values（价值），树搜索将 Best Node（最佳节点）传回智能体。

### 原文、论文与教程中的三个区别

- **实验数值**　原文中的 94.4% 可在 [arXiv v2](https://arxiv.org/abs/2310.04406v2) 查到。[ICML 2024 正式版](https://proceedings.mlr.press/v235/zhou24r.html) 的摘要写的是 92.7% pass@1。两个版本的数值分别保留，本地未复跑 HumanEval。
- **教程版本**　正文中的 GitHub 链接按原文保留。当前整理选用[固定提交的原件](https://github.com/langchain-ai/langgraph/blob/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials/lats/lats.ipynb)，本地可直接查看[中文版](../../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LATS/002%20LATS官方教程中文版.ipynb)。 
- **停止条件**　正文提到节点数量上限。这个版本第 27 单元检查的是根节点的解标志和整棵树的高度。第 32 单元保存的输出中，树高连续三次为 3，可以据此辨别“扩展次数”和“树高”。


**图片原始链接（按正文出现顺序）**

[CSDN-01.png](https://i-blog.csdnimg.cn/blog_migrate/77c32489e789ea929c7b4651b060761c.png) · [CSDN-02.png](https://i-blog.csdnimg.cn/blog_migrate/ca2f287038dda2f3fe978bffb05f8380.png) · [CSDN-03.png](https://i-blog.csdnimg.cn/blog_migrate/2b8b181e2073658101c8455770c44fdc.png) · [CSDN-04.png](https://i-blog.csdnimg.cn/blog_migrate/da6306db0a20596eb1322086f6d927b7.png) · [CSDN-05.png](https://i-blog.csdnimg.cn/blog_migrate/9e719918f6e7d13e784aecce18eadb88.png) · [CSDN-06.png](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
