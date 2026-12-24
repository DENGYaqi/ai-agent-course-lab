# ReAct · Principes

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Projet](../../../README.fr.md) · [Sommaire](../../../02-框架学习/LangGraph/官方教程/README.fr.md) · [Lecture hors ligne](../../../02-框架学习/LangGraph/官方教程/index.html)

**Quand ReAct cesse-t-il d’appeler les outils ?**

[Lecture bilingue](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/ReAct中英对照.html) · [Lecture du code](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/003%20ReAct代码逐段精讲.ipynb) · [Tests d’exécution](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/ReAct/004%20ReAct执行流程验证.ipynb)

[Recherche et implémentation](../../../04-源码解析/论文复现/ReAct/README.fr.md)

[Sources de recherche](01-技术文档/ReAct原始论文索引.md) · [Glossaire](01-技术文档/ReAct技术术语表.md)

- [LangChain中ReAct的实现原理浅析-CSDN.md](01-技术文档/LangChain中ReAct的实现原理浅析-CSDN.md)
- [ReAct论文解析-CSDN.md](01-技术文档/ReAct论文解析-CSDN.md)

## Vérifications pas à pas

Chaque carnet fonctionne avec des données locales. Prévoyez les branches et les conditions d’arrêt, vérifiez les valeurs et les assertions puis exécutez l’ensemble en Python.

- [001 消息状态与增量合并.ipynb](02-原理解析/001%20消息状态与增量合并.ipynb)
- [002 工具绑定与调用请求.ipynb](02-原理解析/002%20工具绑定与调用请求.ipynb)
- [003 多工具执行与消息配对.ipynb](02-原理解析/003%20多工具执行与消息配对.ipynb)
- [004 条件路由与循环终止.ipynb](02-原理解析/004%20条件路由与循环终止.ipynb)

**[Implémentation Python complète](03-独立实现/001%20原生Python实现ReAct.ipynb)**
