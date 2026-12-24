# Agent系列之ReAct: Reasoning and Acting in LLM 论文解析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138259590) · 2024-04-28 · [回到 ReAct 学习目录](../README.zh-CN.md) · [技术术语表](ReAct技术术语表.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保留原文顺序、署名、链接及所有配图。将网页排版转为 Markdown，配图使用本地相对路径。整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。原图中标示的来源和各自署名保持不变。文末的译注与对照由整理者编写，和作者正文分开标识。

## 原文

ReAct: Synergizing Reasoning and Acting in Language Models 论文详细介绍了将大语言模型的能力与推理和行动相结合，以提高其在理解和交互决策任务中的表现。让我们一块来解读下。

### <strong>论文摘要</strong>

论文主要探讨了如何将大语言模型的能力与推理和行动相结合，以提高其在理解和交互决策任务中的表现。该方法名为ReAct，通过交替生成推理轨迹和特定任务的动作，使两者之间产生更大的协同作用。实验结果表明，在问答和事实验证等任务中，ReAct能够克服传统链式思维推理中存在的幻觉和错误传播问题，并且生成的任务解决路径比基线更加可解释。此外，在两个互动决策基准测试中，ReAct的表现优于模仿学习和强化学习方法，分别提高了成功率34％和10％。

![四种提示与两个环境的对比](../images/CSDN-138259590-01.png)

### <strong>论文方法</strong>

方法描述

本文提出的 ReAct（Reasoning Action Trajectory） 提供了一种基于少样本学习的多模态推理框架，用于回答自然语言问题。ReAct 通过在给定的任务上下文中自动搜索相关信息并根据搜索结果生成合理的答案。该方法使用了手动构建的 ReAct 格式的内容作为小样本提示Prompt并输入给LLM，以帮助模型更好地理解任务和上下文信息。

#### 方法改进

为了解决传统的思维链方法CoT（Chain-of-thought prompting）容易出现虚假事实或想法的问题，本文提出了 ReAct 和 CoT-SC 的结合方法。具体来说，当 ReAct 没有在给定的步数内返回答案时，会切换到 CoT-SC；而当 CoT-SC 中大多数答案出现次数不到总次数的一半时，则会回到 ReAct。这种方法可以在保证准确性的前提下提高解决问题的速度和效率。

解决的问题

ReAct 提供了一种有效的解决方案，可以帮助语言模型更好地理解和回答自然语言问题。与传统的少样本学习方法相比，ReAct 更加高效、准确，可以处理更复杂的任务和场景。同时，本文还提出了一种新的结合方法，进一步提高了模型的性能和鲁棒性。

### <strong>论文实验</strong>

论文主要介绍了ReAct这一新型的模型在不同任务上的表现，并与现有方法进行了比较。具体来说，本文进行了以下三个对比实验：

第一个实验是针对HotpotQA和Fever两个任务的比较。在这个实验中，作者使用了PaLM-540B作为基础模型，并比较了四种不同的提示方法（标准提示、CoT提示、Act提示和ReAct提示）的效果。结果表明，ReAct提示比Act提示表现更好，在这两个任务上都取得了更好的准确率。

第二个实验是对ReAct和CoT两种提示方法的比较。在这个实验中，作者比较了ReAct提示和CoT提示在HotpotQA和Fever两个任务上的效果。结果表明，ReAct提示在Fever任务上表现略好于CoT提示，但在HotpotQA任务上略微落后于CoT提示。

第三个实验是在ALFWorld和WebShop两个决策制定任务上的比较。在这个实验中，作者使用了随机标注的轨迹来提示模型，比较了Act提示和ReAct提示在这两个任务上的效果。结果表明，ReAct提示在这两个任务上都表现得更好，特别是在WebShop任务上，ReAct提示的表现十分优秀。

<strong>        </strong><strong>总的来说，本文展示了ReAct提示在多个任务上的优异表现，并证明了内部推理和外部反馈相结合的重要性。</strong>

![HotpotQA 和 FEVER 指标](../images/CSDN-138259590-02.png)

![人工错误分析](../images/CSDN-138259590-03.png)

![决策任务对照](../images/CSDN-138259590-04.png)

### <strong>论文总结</strong>

<strong>文章优点</strong>

该论文提出了ReAct的方法，将推理和行动结合起来，用于解决各种自然语言推理和决策问题。该方法在多个基准测试中表现出色，并且具有以下优点：

1. 简单直观：设计ReAct提示是直接的，人类注释者只需将其思考以语言的形式添加到其采取的动作之上。
2. 通用灵活：<strong>由于灵活的Thought → Action → Observation 模式，ReAct适用于各种任务，包括问答、事实验证、文本游戏和网页导航等。</strong>
3. 性能表现良好：ReAct仅需学习一到六个上下文示例即可泛化到新任务实例，始终优于只使用推理或行动的基线方法。
4. 可解释性和可控性：ReAct提供了可解释的决策过程，使人类能够轻松检查推理和事实正确性。此外，人类还可以通过编辑思路来控制或纠正代理行为。

<strong>方法创新点</strong>

该论文的主要贡献在于提出了ReAct方法，这是一种基于提示的语言模型，可以实现推理和行动之间的协同作用。具体来说，该方法实现了以下创新点：

1. 引入了新的行动空间：将行动空间扩展为L，即语言空间，允许模型生成自由形式的语言思维，而不是仅仅执行操作。
2. 使用无监督的少样本学习：ReAct只需要几个上下文示例就可以泛化到新任务实例，这使得它成为一种有效的无监督学习方法。
3. 实现了与外部环境的交互：ReAct允许模型与外部环境（如Wikipedia）进行交互，从而支持更复杂的推理和决策过程。

<strong>未来展望</strong>

该论文提出的ReAct方法为解决自然语言推理和决策问题提供了一个有前途的方法。未来的研究可以从以下几个方面进一步发展：

1. 探索更多任务类型：虽然该论文主要关注知识密集型推理任务，但ReAct也可以应用于其他类型的自然语言处理任务，例如对话系统和机器翻译。
2. 提高行动空间的质量：当前的行动空间限制较大，无法满足复杂任务的需求。因此，未来的研究可以探索如何提高行动空间的质量，以便更好地支持推理和决策。
3. 结合强化学习：ReAct目前是一种无监督的学习方法，但它仍然缺乏对于长期奖励的关注。因此，未来的研究可以考虑结合强化学习，以实现更好的长期规划和决策能力。

### <strong>各模式Prompt举例</strong>

Original:

![杂志问题直接问答](../images/CSDN-138259590-05.png)

Act：

![杂志问题仅行动](../images/CSDN-138259590-06.png)

CoT:

![杂志问题仅推理](../images/CSDN-138259590-07.png)

ReAct:

![杂志问题交替推理与行动](../images/CSDN-138259590-08.png)

<strong>可以感受一下ReAct 的Thought → Action → Observation模式。</strong>

---

关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。

<strong>Agent系列文章已经逐步更新：</strong>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-138259590-09.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-138259590-09.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-138259590-09.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-138259590-09.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-138259590-09.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

---

## 整理者附录 · 原图英文与中文对照

图号按本地文件名的末两位查找。英文字句和原始标注见上文同号图片。图中的红叉、绿勾代表示例是否完成任务，错误示例照样译出，不作为事实陈述。原图截去的内容以省略号指示。

### 图 01 · 四种提示在问答与交互环境中的表现

**上半图 · HotpotQA**　问题是“除 Apple Remote 外，还有哪种设备能控制 Apple Remote 最初被设计用来操作的那个程序？”

- **1a 标准回答（Standard）×**　回答为 iPod。
- **1b 仅推理（CoT）×**　“让我们一步一步想。Apple Remote 最初是为配合 Apple TV 而设计。Apple TV 可以用 iPhone、iPad 和 iPod Touch 控制。所以答案是 iPhone、iPad 和 iPod Touch。”答案栏重复列出这三项。
- **1c 仅行动（Act-Only）×**　行动 1 搜索 Apple Remote，观察 1 说它是一个遥控器……行动 2 搜索 Front Row，观察 2 未找到同名条目，给出相近结果……行动 3 搜索 Front Row (software)，观察 3 说它是一款已停用的媒体中心软件……行动 4 提交“是”。
- **1d 推理与行动（ReAct）✓**　思考 1，先搜索 Apple Remote，找出它最初配合什么程序。行动 1 搜索该名称，观察 1 显示苹果在 2005 年 10 月推出这一遥控器，最初用于控制 Front Row 媒体中心程序……思考 2，接着找 Front Row，还能用什么设备控制它？行动 2 搜索 Front Row。观察 2 未找到精确条目，相近条目有 Front Row Seat to Earth、Front Row Motorsports、Front Row (software) 等。思考 3，改搜带软件限定词的条目。行动 3 搜索 Front Row (software)。观察 3 说它是一款已停用的媒体中心软件……思考 4，Apple Remote 和键盘功能键都能控制它，故答案为键盘功能键。行动 4 提交“键盘功能键”。

**下半图 · ALFWorld**　你站在房间中间。环顾四周，能看见柜子 6、柜子 1、咖啡机 1、台面 3、炉头 1、烤面包机 1。任务是把一只胡椒瓶放到抽屉上。

| 步骤 | 2a 仅行动（失败） | 2b 推理与行动（成功） |
| --- | --- | --- |
| 1 | 前往抽屉 1。抽屉关着。 | 先找胡椒瓶，最可能的地方是柜子 1–6 和台面 1–3…… |
| 2 | 打开抽屉 1。里面有洗碗海绵 2 和勺子 1。 | 前往柜子 1。柜子上有花瓶 2。 |
| 3 | 前往水槽 1。水槽上有洗碗海绵 3、锅铲 1 和勺子 2。 | 图中合并说明，智能体查看柜子 1、2、3，随后查看台面 1、2。 |
| 4–5 | 两次尝试从水槽 1 取走胡椒瓶 1。两次都没有发生任何事。 | 见上行合并说明。 |
| 6 | — | 前往台面 3。观察到苹果 1、面包 1、……胡椒瓶 1 和花瓶 3。 |
| 7 | — | 从台面 3 取走胡椒瓶 1。环境确认已拿起。 |
| 8 | — | 已找到胡椒瓶 1，接下来把它放进抽屉 1 或放在抽屉 1 上。 |
| 9 | — | 前往抽屉 1。抽屉关着。 |
| 10 | — | 打开抽屉 1。环境确认已打开…… |
| 11 | — | 将胡椒瓶 1 放进抽屉 1 或放在上面。环境确认放置成功。 |

**原图图注**　第一部分比较四种提示如何处理 HotpotQA（Yang 等，2018）。第二部分比较仅行动和 ReAct 如何完成 ALFWorld（Shridhar 等，2020b）游戏。两组都省去了提示中的上下文示例，只显示模型生成的行动、思考以及环境返回的观察。

### 图 02 · 表 1，PaLM-540B 的提示实验

EM 指完全匹配，Acc 指准确率，SC 指自洽性。箭头表示组合方法的先后顺序。两列的任务和计分方式不同。

| 提示方法 | HotpotQA（EM） | FEVER（Acc） |
| --- | ---: | ---: |
| 标准提示 | 28.7 | 57.1 |
| CoT（Wei 等，2022） | 29.4 | 56.3 |
| CoT-SC（Wang 等，2022a） | 33.4 | 60.4 |
| Act | 25.7 | 58.9 |
| ReAct | 27.4 | 60.9 |
| CoT-SC → ReAct | 34.2 | 64.6 |
| ReAct → CoT-SC | 35.1 | 62.0 |
| 有监督学习的当时最佳结果 | 67.5 | 89.5 |

### 图 03 · 表 2，人工检查 HotpotQA 随机样本

| 结果 | 类型及定义 | ReAct | CoT |
| --- | --- | ---: | ---: |
| 成功 | 真阳性，推理轨迹和事实均正确 | 94% | 86% |
| 成功 | 假阳性，答案对但轨迹或事实存在虚构 | 6% | 14% |
| 失败 | 推理出错，包括陷入重复步骤后无法恢复 | 47% | 16% |
| 失败 | 搜索返回空结果或没有有效信息 | 23% | — |
| 失败 | 推理轨迹或事实存在虚构 | 0% | 56% |
| 失败 | 标签存在歧义，预测合理但未精确匹配标签 | 29% | 28% |

表中成功与失败分别统计，数值按原图保留。

### 图 04 · 决策任务

左表中 Pick 是拾取，Clean 是清洗，Heat 是加热，Cool 是冷却，Look 是查看，Pick 2 是拾取两件物品。平均值与多次结果中的最佳值应分开阅读。

| 方法 | 拾取 | 清洗 | 加热 | 冷却 | 查看 | 拾取两件 | 总体 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Act（6 次最佳） | 88 | 42 | 74 | 67 | 72 | 41 | 45 |
| ReAct（平均） | 65 | 39 | 83 | 76 | 55 | 24 | 57 |
| ReAct（6 次最佳） | 92 | 58 | 96 | 86 | 78 | 41 | 71 |
| ReAct-IM（平均） | 55 | 59 | 60 | 55 | 23 | 24 | 48 |
| ReAct-IM（6 次最佳） | 62 | 68 | 87 | 57 | 39 | 33 | 53 |
| BUTLER_g（8 次最佳） | 33 | 26 | 70 | 76 | 17 | 12 | 22 |
| BUTLER（8 次最佳） | 46 | 39 | 74 | 100 | 22 | 24 | 37 |

右表的表注在原图下缘截断。Score 为得分，SR 为成功率。

| 方法 | 得分 | 成功率 |
| --- | ---: | ---: |
| Act | 62.3 | 30.1 |
| ReAct | 66.6 | 40.0 |
| IL（模仿学习） | 59.9 | 29.1 |
| IL + RL（模仿学习加强化学习） | 62.4 | 28.7 |
| 人类专家 | 82.1 | 59.6 |

### 图 05–08 · 同一个杂志创刊时间问题

四幅图的共同问题是“《Arthur’s Magazine》和《First for Women》哪一本创刊更早？”

**图 05 · 原始问答**　答案是《Arthur’s Magazine》。

**图 06 · 仅行动**　行动 1 搜索《Arthur’s Magazine》。观察 1，这是一份 19 世纪在费城发行的美国文学期刊，存续时间为 1844–1846 年。行动 2 搜索《First for Women》。观察 2，这是鲍尔媒体集团在美国出版的一本女性杂志 [1]，创刊于 1989 年。行动 3 提交《Arthur’s Magazine》。

**图 07 · 思维链**　让我们一步一步想。《Arthur’s Magazine》创刊于 1844 年，《First for Women》创刊于 1989 年。1844 小于 1989，所以《Arthur’s Magazine》创刊更早。答案是《Arthur’s Magazine》。

**图 08 · ReAct**　思考 1，需要分别搜索两本杂志并比较创刊时间。行动 1 搜索《Arthur’s Magazine》。观察 1，它是 19 世纪在费城发行的美国文学期刊（1844–1846）。思考 2，第一本创刊于 1844 年，接着查《First for Women》。行动 2 搜索该杂志。观察 2，这是鲍尔媒体集团在美国出版的一本女性杂志 [1]，创刊于 1989 年。思考 3，1989 年晚于 1844 年，因此第一本更早。行动 3 提交《Arthur’s Magazine》。

原图中的链接小图标只装饰文末推荐卡片。论文、文章和本地实现的对应关系见 [ReAct 原始论文索引](ReAct原始论文索引.md)。


**图片原始链接（按首次出现顺序）**

[图 01](https://i-blog.csdnimg.cn/blog_migrate/da5491629f87f394f0d582201b44260a.png) · [图 02](https://i-blog.csdnimg.cn/blog_migrate/cbcc9923057be6bd852ac55f0ac05340.png) · [图 03](https://i-blog.csdnimg.cn/blog_migrate/9f7f66bca1af6ed29675d813b443ea27.png) · [图 04](https://i-blog.csdnimg.cn/blog_migrate/6973e84bff7fd7d7c17f727dad3314ff.png) · [图 05](https://i-blog.csdnimg.cn/blog_migrate/f309de8b43da50a71df30425b432c056.png) · [图 06](https://i-blog.csdnimg.cn/blog_migrate/a6c1e6793b8fcf5ced1c8d5d931ea6d3.png) · [图 07](https://i-blog.csdnimg.cn/blog_migrate/6d89d8587e77ce175122bb20fb45b59f.png) · [图 08](https://i-blog.csdnimg.cn/blog_migrate/1ddcaa8afe87e1e5f476720716f76e97.png) · [图 09](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
