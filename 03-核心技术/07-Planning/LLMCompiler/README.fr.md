# LLMCompiler · Principes

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Projet](../../../README.fr.md) · [Sommaire](../../../02-框架学习/LangGraph/官方教程/README.fr.md) · [Lecture hors ligne](../../../02-框架学习/LangGraph/官方教程/index.html)

**Ordonnancer les tâches indépendantes et replanifier avec LLMCompiler**

[Lecture bilingue](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [Lecture du code](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [Tests d’exécution](../../../02-框架学习/LangGraph/官方教程/03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb)

[Recherche et implémentation](../../../04-源码解析/论文复现/LLMCompiler/README.fr.md)

[Sources de recherche](01-技术文档/LLMCompiler原始论文索引.md) · [Glossaire](01-技术文档/LLMCompiler技术术语表.md)

- [LLMCompiler框架解析-CSDN.md](01-技术文档/LLMCompiler框架解析-CSDN.md)

## Vérifications pas à pas

Chaque carnet fonctionne avec des données locales. Prévoyez les branches et les conditions d’arrêt, vérifiez les valeurs et les assertions puis exécutez l’ensemble en Python.

- [001 流式解析与任务编号.ipynb](02-原理解析/001%20流式解析与任务编号.ipynb)
- [002 依赖图与参数解析.ipynb](02-原理解析/002%20依赖图与参数解析.ipynb)
- [003 就绪调度与实际并发.ipynb](02-原理解析/003%20就绪调度与实际并发.ipynb)
- [004 汇总决策与增量重规划.ipynb](02-原理解析/004%20汇总决策与增量重规划.ipynb)

**[Implémentation Python complète](03-独立实现/001%20原生Python实现LLMCompiler.ipynb)**
