# P008 · Agent 开发典型范式

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← 课程首页](../../README.zh-CN.md)　·　[项目首页](../../../../../README.zh-CN.md)　·　[学习笔记与验证记录](学习笔记.md)　·　[分集目录 CSV](../../课程目录.csv)

[视频 · P008](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8)　·　[Agent Supervisor · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)

视频约 44:00 处介绍 Agent Supervisor。以下实验用课程目录重现委派机制，示例代码由本项目编写。模型按照规则生成消息，LangChain 实际执行专员委派和本地工具。无需密钥。

## 从第一个实验开始

双击根目录的 `打开 JupyterLab.cmd`，选择 **AI Agent Course Lab (Python 3.12)** 内核。按 `Shift + Enter` 逐格运行，最后使用「重启内核并运行所有单元」检查是否依赖了上一次运行留下的状态。结束时在启动窗口按 `Ctrl+C`，按提示确认。

先打开 001，运行到 `P8 时长`，预测谁会读取数据，再看 005 的回调。只想弄清程序如何停止，可以直接打开 006。002–008 通过 `%run` 自动载入同目录的 001，请把这组笔记放在一起。

## 本节笔记

| 笔记 | 要解决的问题 |
| --- | --- |
| [001 Agent Supervisor 完整示例](001%20Agent%20Supervisor完整示例.ipynb) | 同一分集的标题和时长分别由谁查询？ |
| [002 工具函数定义与调用](002%20工具函数定义与调用解析.ipynb) | 3350 秒怎样转换成 55:50？ |
| [003 模型与工具绑定机制](003%20模型与工具绑定机制解析.ipynb) | 绑定工具后，谁生成请求，谁执行？ |
| [004 单个 Agent 执行流程](004%20单个Agent执行流程解析.ipynb) | 如何读出一次调用中的四条消息？ |
| [005 多 Agent 委派机制](005%20多Agent委派机制解析.ipynb) | 为什么外层看不到专员内部的工具消息？ |
| [006 Agent 循环与停止条件](006%20Agent循环与停止条件解析.ipynb) | 空工具请求和步数上限各自会发生什么？ |
| [007 不同调用方式对照实验](007%20不同调用方式对照实验.ipynb) | 相同答案背后各有多少次模型调用？ |
| [008 异常情况与验证实验](008%20异常情况与验证实验.ipynb) | 如何发现结果正确但工具顺序错误？ |

## 验证结果

三条路径都得到 **55:50**。直接调用工具、调用专员、由主管委派分别触发 **0、2、4** 次离线模型调用。4 项回归验证全部通过，覆盖标题、时长、未收录分集和不支持的字段。这些结果仅适用于当前规则，未测真实模型的理解能力或费用。

```text
P8 标题
ask_title(P8)
  read_title(P8)
【Agent方法论】07.Agent开发典型范式

P8 时长
ask_duration(P8)
  read_duration(P8)
55:50
```

## Python 与 Jupyter 环境

Python 3.12.10 · LangChain 1.7.1 · langchain-core 1.9.6 · LangGraph 1.3.5

[Python 与 Jupyter 环境 · 学习规范](../../../../../README.zh-CN.md)
