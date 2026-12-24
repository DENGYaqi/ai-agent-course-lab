# Agent系列之LangChain中ReAct的实现原理浅析

[letsgogo7](https://blog.csdn.net/letsgogo7) · [CSDN 原文](https://blog.csdn.net/letsgogo7/article/details/138197137) · 2024-04-28 · [回到 ReAct 学习目录](../README.zh-CN.md) · [技术术语表](ReAct技术术语表.md)

> 版权声明：本文为博主原创文章，遵循[CC 4.0 BY-SA](https://creativecommons.org/licenses/by-sa/4.0/)版权协议，转载请附上原文出处链接和本声明。
>
> **本地整理说明**　正文保留原文顺序、署名、链接及所有配图。将网页排版转为 Markdown，配图使用本地相对路径。整理版沿用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.zh-hans)。原图中标示的来源和各自署名保持不变。文末的译注与对照由整理者编写，和作者正文分开标识。

## 原文

上一篇我们拆解了ReAct论文的主要内容，了解了以Thought → Action → Observation为主要内容的框架。那么在实际场景中如何使用呢，主要原理是什么，让我们看看在LangChain中ReAct的实现，通过分析代码简单解读下。

## <strong>上代码</strong>

参考Sam Witteveen 的分享，YT_Exploring_ReAct_on_Langchain，通过LangChain框架创建ReAct的Agent，导入OpenAI和Wiki模块，实现与Wikipedia文档库进行交互，并利用OpenAI的文本生成功能。

![旧版接口初始化示例](../images/CSDN-138197137-01.png)

看一下执行的情况：

![总统年龄的历史输出](../images/CSDN-138197137-02.png)

输入的问题是：美国总统多大年纪。

结合问题使用ReAct框架按照Thought、Action、Observation 进行分析处理。

1. <em>Thought（对问题进行思考规划）：搜索美国总统，查找他的年龄然后结束。</em>
2. <em>Action（执行）:调用工具搜索美国总统。</em>
3. <em>Observation（获得执行结果）:美国总统介绍的检索结果，内容太多不过多描述了。</em>
4. <em>Thought：针对执行结果思考当前内容和最初问题目标是否匹配，以便于下一步规划。可以看出当前内容已经可以得到答案，所以决定输出。</em>
5. <em>Action（执行）:输出最终结果。</em>

## <strong>看看Prompt如何</strong>

![少样本提示一和二](../images/CSDN-138197137-03.png)

![少样本提示三至五](../images/CSDN-138197137-04.png)

![第六个样本与用户输入](../images/CSDN-138197137-05.png)

从上图，我们可以看出按照Question→Thought→Action→Observation(T→A→O可能循环执行n次)→Thought→Action结构，制定了一些内容示例（共6个）作为prompt内容输入给了LLM，以便于LLM能够了解学习并按照此方式进行问题的分析处理。那么执行过程如何，我们接着往下拆解。

## <strong>实现步骤解析</strong>

那么实际执行过程如何，继续上代码：

![电影多跳问答的两轮搜索](../images/CSDN-138197137-06.png)

-----这段Observation太长，截断了(后续prompt场景也同样处理)-----

![影片及导演的返回值](../images/CSDN-138197137-07.png)

可以看出针对问题经历了三轮Thought→Action→Observation循环然后输出了问题的结果，那么基于langchain是如何实现的呢，我们继续往下看（代码太长我们分段解析）：

![第一轮模型输入](../images/CSDN-138197137-08.png)

![第一轮模型返回](../images/CSDN-138197137-09.png)

首先根据输入的问题开启了chain，将预设的6个问题作为小样本提示与输入的问题一并喂给了LLM，LLM认真思考并制定了规划输出了Thought与Action，chain 得到了Thought与Action后结束。

![第一次工具调用](../images/CSDN-138197137-10.png)

![第二轮模型与工具调用](../images/CSDN-138197137-11.png)

chain结束后调用了tool工具针对关键内容信息进行了检索并获得结果后，开启了一个新的chain,将问题作为input，所有与这个问题相关的Thought、Action、Observation作为agent scrathpad进行输入；LLM依旧是将小样本提示内容+agent scrathpad 内容作为prompt作为输入，思考并输出。由于问题目前没有得到解决，需要再次执行Thought→Action→Observation的循环，chain收到LLM的输出后再次调用tool工具执行任务（信息检索）。

![第三轮模型链接收输入](../images/CSDN-138197137-12.png)

![第三轮提示的前后片段](../images/CSDN-138197137-13.png)

![模型提交结果与执行器返回](../images/CSDN-138197137-14.png)

tool工具执行完成后，同样将结果通过chain传给了LLM，LLM判定可以获得符合条件的结果，chain关闭并输出了最终的问题结果。

看起来有点绕，我们简化并总结下流程：

![链、模型与工具的关系](../images/CSDN-138197137-15.png)

读一次可能不太容易搞懂，可以尝试多读几次，你会发现整个流程并不繁琐。

---

关于我：AI产品经理（目前在寻找新机会），主要关注AI Agent 应用。公众号：AI奋进者。如有好的想法欢迎一起沟通交流。

<strong>Agent系列文章已经逐步更新：</strong>

[Agent 系列之 ReWOO框架解析](https://blog.csdn.net/letsgogo7/article/details/138259507)　![链接图标](../images/CSDN-138197137-16.png) <https://blog.csdn.net/letsgogo7/article/details/138259507>

[Agent系列之 Plan-and-Solve Prompting 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259154)　![链接图标](../images/CSDN-138197137-16.png) <https://blog.csdn.net/letsgogo7/article/details/138259154>

[Agent系列之LangChain中ReAct的实现原理浅析](https://blog.csdn.net/letsgogo7/article/details/138197137)　![链接图标](../images/CSDN-138197137-16.png) <https://blog.csdn.net/letsgogo7/article/details/138197137>

[Agent系列之ReAct: Reasoning and Acting in LLM 论文解析](https://blog.csdn.net/letsgogo7/article/details/138259590)　![链接图标](../images/CSDN-138197137-16.png) <https://blog.csdn.net/letsgogo7/article/details/138259590>[Agent 系列之 LLM Compiler框架解析](https://blog.csdn.net/letsgogo7/article/details/138284351)　![链接图标](../images/CSDN-138197137-16.png) <https://blog.csdn.net/letsgogo7/article/details/138284351>

---

## 整理者附录 · 截图代码与英文逐图对照

原代码和日志均以图片形式发表。下文按照图号将可见代码转录为可复制的文字，并对同一提示中反复出现的示例做交叉引用。截图保留作者当时的接口、模型与事实陈述。年龄、任职信息等均为历史输出，不应当作当前事实。

### 图 01　ReACT，语言模型中推理与行动的协同

图题引述 Shunyu 等（2022）。下方按图转录，整理了缩进和换行，适合核对原图。代码依赖旧版 LangChain 和外部服务，本次没有执行这些调用。

```python
from langchain import OpenAI, Wikipedia
from langchain.agents import initialize_agent, Tool
from langchain.agents import AgentType
from langchain.agents.react.base import DocstoreExplorer

docstore=DocstoreExplorer(Wikipedia())

tools = [
    Tool(
        name="Search",
        func=docstore.search,
        description="useful for when you need to ask with search"
    ),
    Tool(
        name="Lookup",
        func=docstore.lookup,
        description="useful for when you need to ask with lookup"
    )
]

llm = OpenAI(temperature=0, model_name="text-davinci-003")
react = initialize_agent(tools, llm, agent=AgentType.REACT_DOCSTORE, verbose=True)

question = "How old is the president of the United States?"
react.run(question)
```

`Search` 的描述为“需要搜索来回答问题时使用”，`Lookup` 为“需要在条目中查找信息时使用”。问题为“美国总统几岁？” `verbose=True` 使执行过程可见。

### 图 02　总统年龄查询的历史输出

**进入新一轮 AgentExecutor 链。** 思考，需要搜索美国总统，查出年龄，然后完成任务。行动，搜索“美国总统”。

**观察的译文**

美国总统（POTUS）是美利坚合众国的国家元首兼政府首脑，领导联邦政府行政部门，并担任美军总司令。

自首任总统乔治·华盛顿于 1789 年就任以来，总统职位的权力大幅增长。尽管权力有涨有落，自 20 世纪初以来，总统在美国政治生活中的作用越来越重要，富兰克林·D. 罗斯福任内尤为明显。在这段材料描述的时代，总统是世界上最有权势的政治人物之一，领导当时仅存的全球超级大国。作为按名义 GDP 衡量的最大经济体的领导人，总统在国内外拥有相当大的硬实力和软实力。

宪法第二条设立了联邦政府的行政部门，将行政权赋予总统。其中包括执行联邦法律以及任命联邦行政、外交、监管和司法官员。根据授权总统任命与接受大使、与其他国家缔结条约的宪法条款及国会后续立法，现代总统主要负责美国外交政策。职责还包括指挥一支经费居世界首位、核武库规模居世界第二的军队。

总统也在联邦立法和国内政策制定中发挥主导作用。作为权力分立制度的一部分，宪法第一条第七款赋予总统签署或否决联邦立法的权力。由于现代总统通常被视为所属政党的领袖，总统选举结果会深刻影响重大政策的制定。总统会积极向国会议员推介优先政策，而议员的选情往往也受总统影响。最近几十年，总统还越来越多地通过行政命令、行政部门规章和司法任命影响国内政策。

总统与副总统经由选举人团间接选出，任期四年。根据 1951 年批准的宪法第二十二修正案，已经两次当选总统的人不能第三次当选。此外，九位副总统因总统在任期内去世或辞职而继任。原文记载，共 45 人担任过 46 届总统，跨越 58 个四年任期。乔·拜登于 2021 年 1 月 20 日就职，在这段旧材料中被称为第 46 任、时任美国总统。

**模型后续输出**　“现任总统是乔·拜登，于 2021 年 1 月 20 日就职。所以现任总统 78 岁。”行动为 `Finish[78 years old]`。链结束，输出“78 岁”。

**读图提醒**　观察里提供的是就职日期，缺少生日和提问日期。单凭这段观察无法确定提问时的年龄。

### 图 03–05　原始提示中的六个问答样本

每段的 Question 是问题，Thought 是示例中的文字推理，Action 是行动，Observation 是观察，Result 1 / 1 是第 1 条、共 1 条结果。

**样本 1 · 科罗拉多造山运动**

问题为“科罗拉多造山运动东部延伸到的地区，海拔范围是多少？”

1. 需要先搜索科罗拉多造山运动，找出东部延伸到哪里，再查海拔范围。搜索 Colorado orogeny。观察为该造山事件发生在科罗拉多及周边地区。
2. 结果没提到东部，因而在条目内查找 eastern sector。第 1/1 条说东部延伸到高平原，称为中央平原造山运动。
3. 已知东部延伸到高平原，搜索 High Plains 以查海拔。观察为这一名称可指两个不同的陆地区域之一。
4. 改搜 High Plains (United States)。观察为高平原属于大平原，从东向西海拔从约 1,800 英尺升至 7,000 英尺（550 至 2,130 米）[3]。
5. 根据这一范围提交 1,800 至 7,000 英尺。

**样本 2 · 米尔豪斯的名字**

问题为“音乐人兼讽刺作家 Allie Goertz 曾为《辛普森一家》中的米尔豪斯写歌，马特·格罗宁是以谁的名字给他命名的？”

1. 简化成“米尔豪斯以谁命名”，搜索 Milhouse。观察为 Milhouse Mussolini Van Houten 是福克斯动画电视剧《辛普森一家》的常驻角色，由 Pamela Hayden 配音、马特·格罗宁创作。
2. 这一段没给出名字的出处，查找 named after。第 1/1 条说角色得名于美国总统理查德·尼克松，他的中间名是 Milhous。
3. 因此提交理查德·尼克松。

**样本 3 · 芬兰摇滚乐队纪录片**

问题为“《Adam Clayton Powell》和《The Saimaa Gesture》中，哪一部讲芬兰摇滚乐队？”

1. 准备搜索两个名字，先搜索 Adam Clayton Powell。没有精确结果，相似条目包括 Adam Clayton Powell III、第七大道（曼哈顿）、小亚当·克莱顿·鲍威尔州办公楼、Isabel Washington Powell、Adam Powell、电影《Adam Clayton Powell》、Giancarlo Esposito。
2. 为找纪录片改搜 Adam Clayton Powell (film)。观察为该片是 Richard Kilberg 执导的 1989 年美国纪录片，描述颇有影响的非裔美国政治人物小亚当·克莱顿·鲍威尔的兴衰 [3][4]，后来在 PBS《美国经历》系列中播出。
3. 这部片讲的是政治人物，因此另一部才是关于芬兰摇滚乐队的纪录片。提交《The Saimaa Gesture》。

**样本 4 · 两人的共同职业**

问题为“尼古拉斯·雷和伊利亚·卡赞有哪些共同职业？”

1. 先分别查职业，再找交集。搜索 Nicholas Ray。观察为原名 Raymond Nicholas Kienzle Jr. 的尼古拉斯·雷（1911 年 8 月 7 日至 1979 年 6 月 16 日）是美国电影导演、编剧和演员，以 1955 年的《无因的反叛》闻名。
2. 记下导演、编剧、演员，再搜索 Elia Kazan。观察为他是美国电影及戏剧导演、制片人、编剧和演员。
3. 比较两个列表，提交导演、编剧、演员。

**样本 5 · 哪一本杂志创刊更早？**

问题涉及《Arthur’s Magazine》和《First for Women》。先搜第一本，观察为它是 19 世纪在费城发行的美国文学期刊，存续于 1844–1846 年。记下 1844 年，再搜第二本，观察为它是鲍尔媒体集团在美国出版的一本女性杂志 [1]，创刊于 1989 年。比较得出 1844 早于 1989，提交《Arthur’s Magazine》。

**样本 6 · 两人的研究领域**

问题为“Pavel Urysohn 和 Leonid Levin 是否以同一类工作闻名？”

1. 先查两人从事何种工作再比较。搜索 Pavel Urysohn。观察为 Pavel Samuilovich Urysohn（1898 年 2 月 3 日至 1924 年 8 月 17 日）是一位苏联数学家，以对维数理论的贡献闻名。
2. 已知前者是数学家，接着搜索 Leonid Levin。观察为 Leonid Anatolievich Levin 是苏联裔美国数学家和计算机科学家。
3. 后者也从事数学研究，示例提交“是”。

样本之后的 `Question: {input}` 是待替换的用户问题，`{agent_scratchpad}` 是当前任务已有的行动记录。

### 图 06–07　多跳查询

```python
# multi hop example
question = "What is the first film that Russell Crowe won an Oscar for, and who directed that movie?"
react.run(question)
```

问题为“罗素·克劳首次获得奥斯卡奖凭借的是哪部影片？该片由谁执导？”

**图 06**　进入新的 AgentExecutor 链。先搜索罗素·克劳，找出他首次获奖的影片，再找导演。第一次搜索 Russell Crowe 没找到精确条目，相似结果包括罗素·克劳本人、作品目录、《教皇的驱魔人》、《精神错乱》（2020）、《罗宾汉》（2010）、罗素·克劳的护裆、Dave Crowe、《热血无赖》（筹备中的电影）、罗素·克劳获奖及提名列表、《角斗士》（2000）。

为了找到他首次获奖的影片，接着搜索 Gladiator (2000 film)。观察中写道，《角斗士》是雷德利·斯科特执导的 2000 年史诗历史剧情片，由 David Franzoni、John Logan 和 William Nicholson 编剧，环球影业制作，梦工厂负责发行……原图在这里截断。

**图 07**　图中文字再次给出影片年份、导演与三位编剧。演员包括 Russell Crowe、Joaquin Phoenix、Connie Nielsen、Tomas Arana、Ralf Möller、Oliver Reed（遗作）、Djimon Hounsou、Derek Jacobi、John Shrapnel、Richard Harris 和 Tommy Flanagan。克劳饰演罗马将军马克西穆斯·德西穆斯·梅里迪乌斯。马可·奥勒留皇帝野心勃勃的儿子康茂德杀父篡位，将军遭到背叛，沦为奴隶，成为角斗士，在竞技场中逐步崛起，为家人和皇帝复仇。图中接着写道，《角斗士》在第 73 届奥斯卡上获五项大奖，包括最佳影片以及克劳的最佳男主角。行动为提交“《角斗士》，雷德利·斯科特”，链结束，显示同一答案。

### 图 08–14　按调试日志还原三次模型调用

`chain/start`、`llm/start`、`tool/start` 分别表示链、模型、工具开始执行，`end` 表示相应的一次执行返回。日志的 `input` 是图 06 的同一问题，`prompts` 是包含图 03–05 六个样本的提示列表。以下对照按图保留重复输入所引用的内容和原图已给出的计量数值。

| 图 | 执行事件 | 对应中文内容 |
| --- | --- | --- |
| 08 | 第 1 个执行器 → 第 2 个模型链 → 第 3 个模型调用 | 输入电影问题。初始草稿为空，停止序列为换行加 `Observation:`。模型提示从图 03 的科罗拉多造山运动问题开始，画面截断。 |
| 09 | 第 3 个模型返回，第 2 个链返回 | 提示结尾是图 05 的“相同工作、提交是”，紧接着为电影问题。模型答“我需要搜索罗素·克劳，找出首次为他赢得奥斯卡的影片，再查导演”，请求搜索 Russell Crowe。链输出同样的文本。 |
| 10 | 第 4 个工具 → 第 5 个链 → 第 6 个模型 | 搜索 Russell Crowe，用时 218.84 毫秒。返回图 06 中的十条相似结果。新草稿写入上一轮思考、行动、未找到精确结果的观察与相似条目，末尾为下一轮思考提示。停止序列不变，模型提示仍以科罗拉多问题开头。 |
| 11 | 第 6 个模型及第 5 个链返回，第 7 个工具执行 | 提示末尾重复样本 6、电影问题和上轮记录。回复为“为找出罗素·克劳首次获奥斯卡奖的影片，可搜索《角斗士》（2000）”。工具以该电影条目为输入，用时约 670.916 毫秒，返回影片年份、导演、编剧、制作公司及梦工厂在北美发行的介绍，图在此处截断。 |
| 12 | 第 8 个链开始 | 再次输入原电影问题，草稿从搜索罗素·克劳的思考、行动和观察开始，画面截断。 |
| 13 | 第 8 个链的输入末段 → 第 9 个模型 | 图中可见的结尾为“……预定于 2024 年 11 月 22 日在美国上映”，随后是下一轮思考提示。停止序列相同。提示从科罗拉多问题、检索和观察开始。 |
| 14 | 第 9 个模型、第 8 个链、第 1 个执行器分别返回 | 提示末尾同图 13。回复“罗素·克劳凭《角斗士》（2000）获奥斯卡奖，该片由雷德利·斯科特执导”，随后提交影片及导演。链原样返回这段文本，执行器在 11.54 秒后返回 `Gladiator (2000 film), Ridley Scott`，输出栏重复显示。 |

| 模型调用 | 用时 | 提示词元 | 生成词元 | 总词元 |
| --- | ---: | ---: | ---: | ---: |
| 3 | 3.19 秒 | 1481 | 37 | 1518 |
| 6 | 4.69 秒 | 1618 | 32 | 1650 |
| 9 | 2.76 秒 | 2321 | 33 | 2354 |

三次 `generations`（生成结果）都含 `text`（文本）和 `generation_info`（生成信息）。`finish_reason` 均为 `stop`，`logprobs` 和 `run` 均为 `null`。模型名均为 `text-davinci-003`。前两次生成后工具仍继续执行，所以单次模型停止与整个执行器返回需要分开判断。

### 图 15　简化流程图

输入（input）先后进入执行链和模型链（chain），以少量样例和智能体草稿（Agent Scratchpad）作为提示（prompt）发给大语言模型（LLM）。模型给出思考与行动，内层链结束，行动进入工具（Tool）。工具结果作为观察回到下一条链。新提示将问题、思考、行动、观察（Q、T、A、O）交给模型。满足结束条件后，返回文本（text），内外两层链依次结束，得到输出（output）。右下角的来源和二维码保留在原图。

图 16 为正文链接图标。对照新版消息路由与本文历史写法时见 [ReAct 原始论文索引](ReAct原始论文索引.md)。


**图片原始链接（按首次出现顺序）**

[图 01](https://i-blog.csdnimg.cn/blog_migrate/a4a8bbb56c49ef78e88ec23901e69ba3.png) · [图 02](https://i-blog.csdnimg.cn/blog_migrate/df9d47cece7f92e2dbb5db93e79aaf07.png) · [图 03](https://i-blog.csdnimg.cn/blog_migrate/a7c0fb7532241280ac974a8e2bd207c1.png) · [图 04](https://i-blog.csdnimg.cn/blog_migrate/4c40c9282de978a3a656d385e7a0c872.png) · [图 05](https://i-blog.csdnimg.cn/blog_migrate/5c5f3fa805562ceb88bc60f71dd76b1f.png) · [图 06](https://i-blog.csdnimg.cn/blog_migrate/c5ae1f15d451801b878bec8797477c1b.png) · [图 07](https://i-blog.csdnimg.cn/blog_migrate/b1825b68d7b0703aae2e06f11289bc2e.png) · [图 08](https://i-blog.csdnimg.cn/blog_migrate/c9e5f8d3978a9a59701f2da398afd8d6.png) · [图 09](https://i-blog.csdnimg.cn/blog_migrate/f5efb61cb90791e8e4d4b61f3a497d93.png) · [图 10](https://i-blog.csdnimg.cn/blog_migrate/0b99b1c0c64755aa8f710563684fc513.png) · [图 11](https://i-blog.csdnimg.cn/blog_migrate/ec0bfc0f49bffc128b83136bbad821be.png) · [图 12](https://i-blog.csdnimg.cn/blog_migrate/49ab6084ab08864b112bd747c81fd306.png) · [图 13](https://i-blog.csdnimg.cn/blog_migrate/d63498bcb0fc22d11a9560ab2ffb1774.png) · [图 14](https://i-blog.csdnimg.cn/blog_migrate/07e123e0beba4ccedb983dd43ef6bcff.png) · [图 15](https://i-blog.csdnimg.cn/blog_migrate/8a883e2433ac9e8b425c72066afb10e0.png) · [图 16](https://i-blog.csdnimg.cn/blog_migrate/003a2ce7eb50c2e24a8c624c260c5930.png)
