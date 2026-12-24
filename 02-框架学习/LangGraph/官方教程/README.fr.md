# Tutoriels et expériences LangGraph

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[↑ Projet](../../../README.fr.md) · **[Ouvrir la lecture hors ligne](index.html)** · [GitHub · 23961cff](https://github.com/langchain-ai/langgraph/tree/23961cff61a42b52525f3b20b4094d8d2fba1744/docs/docs/tutorials)

39 tutoriels et un guide ReAct issus du même commit. La collection réunit 26 carnets, 14 guides Markdown, l’article sur LATS et six articles associés. Les quatre langues renvoient aux mêmes fichiers.

Lisez l’original 001 et sa traduction chinoise 002. Suivez le code avec 003 et vérifiez les branches et conditions d’arrêt dans 004. Lancez chaque expérience locale dans un noyau neuf du projet. Les fichiers 001 et 002 peuvent installer des paquets, contacter des services, écrire des données ou entraîner des frais.

Les traductions chinoises sont assistées par machine avec révision terminologique. Les sorties d’origine sont séparées des essais locaux. La capture de la cellule 26 de WebVoyager est endommagée à la source.

## 01 · Premiers pas

| Sujet | Fichiers |
| --- | --- |
| [Suivre un message jusqu’à la réponse du robot](01-快速入门/01-基础聊天机器人/README.fr.md) | [Lecture bilingue](01-快速入门/01-基础聊天机器人/01-基础聊天机器人中英对照.html) · [Lecture du code](01-快速入门/01-基础聊天机器人/003%2001-基础聊天机器人代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/01-基础聊天机器人/004%2001-基础聊天机器人执行流程验证.ipynb) |
| [Déclencher une recherche et renvoyer le résultat au modèle](01-快速入门/02-添加工具/README.fr.md) | [Lecture bilingue](01-快速入门/02-添加工具/02-添加工具中英对照.html) · [Lecture du code](01-快速入门/02-添加工具/003%2002-添加工具代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/02-添加工具/004%2002-添加工具执行流程验证.ipynb) |
| [Suivre la mémoire des conversations par identifiant de fil](01-快速入门/03-添加记忆/README.fr.md) | [Lecture bilingue](01-快速入门/03-添加记忆/03-添加记忆中英对照.html) · [Lecture du code](01-快速入门/03-添加记忆/003%2003-添加记忆代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/03-添加记忆/004%2003-添加记忆执行流程验证.ipynb) |
| [Suspendre le graphe et reprendre après une réponse humaine](01-快速入门/04-人工介入/README.fr.md) | [Lecture bilingue](01-快速入门/04-人工介入/04-人工介入中英对照.html) · [Lecture du code](01-快速入门/04-人工介入/003%2004-人工介入代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/04-人工介入/004%2004-人工介入执行流程验证.ipynb) |
| [Réinjecter les champs extraits dans l’état du graphe](01-快速入门/05-自定义状态/README.fr.md) | [Lecture bilingue](01-快速入门/05-自定义状态/05-自定义状态中英对照.html) · [Lecture du code](01-快速入门/05-自定义状态/003%2005-自定义状态代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/05-自定义状态/004%2005-自定义状态执行流程验证.ipynb) |
| [Rejouer depuis un point de contrôle en conservant l’historique](01-快速入门/06-时间旅行/README.fr.md) | [Lecture bilingue](01-快速入门/06-时间旅行/06-时间旅行中英对照.html) · [Lecture du code](01-快速入门/06-时间旅行/003%2006-时间旅行代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/06-时间旅行/004%2006-时间旅行执行流程验证.ipynb) |
| [Comparer enchaînement, parallélisme, routage, orchestration, évaluation et boucles](01-快速入门/07-工作流与智能体/README.fr.md) | [Lecture bilingue](01-快速入门/07-工作流与智能体/07-工作流与智能体中英对照.html) · [Lecture du code](01-快速入门/07-工作流与智能体/003%2007-工作流与智能体代码逐段精讲.ipynb) · [Tests d’exécution](01-快速入门/07-工作流与智能体/004%2007-工作流与智能体执行流程验证.ipynb) |

## 02 · Dialogue et extraction

| Sujet | Fichiers |
| --- | --- |
| [Recueillir les besoins avant de générer une consigne](02-对话与抽取/01-采集需求生成提示词/README.fr.md) | [Lecture bilingue](02-对话与抽取/01-采集需求生成提示词/01-采集需求生成提示词中英对照.html) · [Lecture du code](02-对话与抽取/01-采集需求生成提示词/003%2001-采集需求生成提示词代码逐段精讲.ipynb) · [Tests d’exécution](02-对话与抽取/01-采集需求生成提示词/004%2001-采集需求生成提示词执行流程验证.ipynb) |
| [Corriger les champs invalides et limiter les nouvelles tentatives](02-对话与抽取/02-结构化抽取与重试/README.fr.md) | [Lecture bilingue](02-对话与抽取/02-结构化抽取与重试/02-结构化抽取与重试中英对照.html) · [Lecture du code](02-对话与抽取/02-结构化抽取与重试/003%2002-结构化抽取与重试代码逐段精讲.ipynb) · [Tests d’exécution](02-对话与抽取/02-结构化抽取与重试/004%2002-结构化抽取与重试执行流程验证.ipynb) |

## 03 · Planification et raisonnement

| Sujet | Fichiers |
| --- | --- |
| [Quand ReAct cesse-t-il d’appeler les outils ?](03-规划与推理/ReAct/README.fr.md) | [Lecture bilingue](03-规划与推理/ReAct/ReAct中英对照.html) · [Lecture du code](03-规划与推理/ReAct/003%20ReAct代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/ReAct/004%20ReAct执行流程验证.ipynb) |
| [Planifier avant le retour des outils avec les variables de ReWOO](03-规划与推理/ReWOO/README.fr.md) | [Lecture bilingue](03-规划与推理/ReWOO/ReWOO中英对照.html) · [Lecture du code](03-规划与推理/ReWOO/003%20ReWOO代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/ReWOO/004%20ReWOO执行流程验证.ipynb) |
| [Ordonnancer les tâches indépendantes et replanifier avec LLMCompiler](03-规划与推理/LLMCompiler/README.fr.md) | [Lecture bilingue](03-规划与推理/LLMCompiler/LLMCompiler中英对照.html) · [Lecture du code](03-规划与推理/LLMCompiler/003%20LLMCompiler代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/LLMCompiler/004%20LLMCompiler执行流程验证.ipynb) |
| [Réviser le plan après chaque tâche terminée](03-规划与推理/Plan-and-Execute/README.fr.md) | [Lecture bilingue](03-规划与推理/Plan-and-Execute/Plan-and-Execute中英对照.html) · [Lecture du code](03-规划与推理/Plan-and-Execute/003%20Plan-and-Execute代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/Plan-and-Execute/004%20Plan-and-Execute执行流程验证.ipynb) |
| [Réviser un brouillon entre auteur et critique avec Reflection](03-规划与推理/Reflection/README.fr.md) | [Lecture bilingue](03-规划与推理/Reflection/Reflection中英对照.html) · [Lecture du code](03-规划与推理/Reflection/003%20Reflection代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/Reflection/004%20Reflection执行流程验证.ipynb) |
| [Réviser une réponse à partir de critiques et de sources avec Reflexion](03-规划与推理/Reflexion/README.fr.md) | [Lecture bilingue](03-规划与推理/Reflexion/Reflexion中英对照.html) · [Lecture du code](03-规划与推理/Reflexion/003%20Reflexion代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/Reflexion/004%20Reflexion执行流程验证.ipynb) |
| [Suivre la recherche arborescente et la propagation des récompenses](03-规划与推理/LATS/README.fr.md) | [Lecture bilingue](03-规划与推理/LATS/LATS中英对照.html) · [Lecture du code](03-规划与推理/LATS/003%20LATS代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/LATS/004%20LATS执行流程验证.ipynb) |
| [Explorer, noter et élaguer l’arbre de raisonnement du jeu de 24](03-规划与推理/ToT/README.fr.md) | [Lecture bilingue](03-规划与推理/ToT/ToT中英对照.html) · [Lecture du code](03-规划与推理/ToT/003%20ToT代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/ToT/004%20ToT执行流程验证.ipynb) |
| [Choisir et adapter les modules de raisonnement de Self-Discover](03-规划与推理/Self-Discover/README.fr.md) | [Lecture bilingue](03-规划与推理/Self-Discover/Self-Discover中英对照.html) · [Lecture du code](03-规划与推理/Self-Discover/003%20Self-Discover代码逐段精讲.ipynb) · [Tests d’exécution](03-规划与推理/Self-Discover/004%20Self-Discover执行流程验证.ipynb) |

## 04 · Systèmes multi-agents

| Sujet | Fichiers |
| --- | --- |
| [Échanger des messages entre recherche et production de graphiques](04-多智能体/03-多智能体协作/README.fr.md) | [Lecture bilingue](04-多智能体/03-多智能体协作/03-多智能体协作中英对照.html) · [Lecture du code](04-多智能体/03-多智能体协作/003%2003-多智能体协作代码逐段精讲.ipynb) · [Tests d’exécution](04-多智能体/03-多智能体协作/004%2003-多智能体协作执行流程验证.ipynb) |
| [Déléguer la recherche et le calcul puis reprendre la main](04-多智能体/01-主管调度/README.fr.md) | [Lecture bilingue](04-多智能体/01-主管调度/01-主管调度中英对照.html) · [Lecture du code](04-多智能体/01-主管调度/003%2001-主管调度代码逐段精讲.ipynb) · [Tests d’exécution](04-多智能体/01-主管调度/004%2001-主管调度执行流程验证.ipynb) |
| [Coordonner les équipes de recherche et de rédaction](04-多智能体/02-分层团队/README.fr.md) | [Lecture bilingue](04-多智能体/02-分层团队/02-分层团队中英对照.html) · [Lecture du code](04-多智能体/02-分层团队/003%2002-分层团队代码逐段精讲.ipynb) · [Tests d’exécution](04-多智能体/02-分层团队/004%2002-分层团队执行流程验证.ipynb) |

## 05 · Génération augmentée par recherche

| Sujet | Fichiers |
| --- | --- |
| [Choisir entre réponse directe, recherche et reformulation](05-检索增强/01-Agentic-RAG/README.fr.md) | [Lecture bilingue](05-检索增强/01-Agentic-RAG/01-Agentic-RAG中英对照.html) · [Lecture du code](05-检索增强/01-Agentic-RAG/003%2001-Agentic-RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/01-Agentic-RAG/004%2001-Agentic-RAG执行流程验证.ipynb) |
| [Choisir la source et vérifier les preuves avec Adaptive RAG](05-检索增强/02-自适应RAG/README.fr.md) | [Lecture bilingue](05-检索增强/02-自适应RAG/02-自适应RAG中英对照.html) · [Lecture du code](05-检索增强/02-自适应RAG/003%2002-自适应RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/02-自适应RAG/004%2002-自适应RAG执行流程验证.ipynb) |
| [Étudier le routage et les reprises en Adaptive RAG local](05-检索增强/03-本地自适应RAG/README.fr.md) | [Lecture bilingue](05-检索增强/03-本地自适应RAG/03-本地自适应RAG中英对照.html) · [Lecture du code](05-检索增强/03-本地自适应RAG/003%2003-本地自适应RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/03-本地自适应RAG/004%2003-本地自适应RAG执行流程验证.ipynb) |
| [Corriger les résultats peu pertinents avec CRAG](05-检索增强/04-纠错RAG/README.fr.md) | [Lecture bilingue](05-检索增强/04-纠错RAG/04-纠错RAG中英对照.html) · [Lecture du code](05-检索增强/04-纠错RAG/003%2004-纠错RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/04-纠错RAG/004%2004-纠错RAG执行流程验证.ipynb) |
| [Déclencher la recherche web dans CRAG local](05-检索增强/05-本地纠错RAG/README.fr.md) | [Lecture bilingue](05-检索增强/05-本地纠错RAG/05-本地纠错RAG中英对照.html) · [Lecture du code](05-检索增强/05-本地纠错RAG/003%2005-本地纠错RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/05-本地纠错RAG/004%2005-本地纠错RAG执行流程验证.ipynb) |
| [Distinguer absence de preuve et hors-sujet dans Self-RAG](05-检索增强/06-自反思RAG/README.fr.md) | [Lecture bilingue](05-检索增强/06-自反思RAG/06-自反思RAG中英对照.html) · [Lecture du code](05-检索增强/06-自反思RAG/003%2006-自反思RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/06-自反思RAG/004%2006-自反思RAG执行流程验证.ipynb) |
| [Évaluer localement les documents, les preuves et la réponse](05-检索增强/07-本地自反思RAG/README.fr.md) | [Lecture bilingue](05-检索增强/07-本地自反思RAG/07-本地自反思RAG中英对照.html) · [Lecture du code](05-检索增强/07-本地自反思RAG/003%2007-本地自反思RAG代码逐段精讲.ipynb) · [Tests d’exécution](05-检索增强/07-本地自反思RAG/004%2007-本地自反思RAG执行流程验证.ipynb) |

## 06 · Applications

| Sujet | Fichiers |
| --- | --- |
| [Déterminer quelles opérations aériennes exigent une confirmation](06-应用实战/01-航空客服/README.fr.md) | [Lecture bilingue](06-应用实战/01-航空客服/01-航空客服中英对照.html) · [Lecture du code](06-应用实战/01-航空客服/003%2001-航空客服代码逐段精讲.ipynb) · [Tests d’exécution](06-应用实战/01-航空客服/004%2001-航空客服执行流程验证.ipynb) |
| [Produire du code à partir de documentation et le corriger après vérification](06-应用实战/02-代码助手/README.fr.md) | [Lecture bilingue](06-应用实战/02-代码助手/02-代码助手中英对照.html) · [Lecture du code](06-应用实战/02-代码助手/003%2002-代码助手代码逐段精讲.ipynb) · [Tests d’exécution](06-应用实战/02-代码助手/004%2002-代码助手执行流程验证.ipynb) |
| [Suivre la découverte du schéma, la validation SQL et l’exécution](06-应用实战/03-SQL智能体/README.fr.md) | [Lecture bilingue](06-应用实战/03-SQL智能体/03-SQL智能体中英对照.html) · [Lecture du code](06-应用实战/03-SQL智能体/003%2003-SQL智能体代码逐段精讲.ipynb) · [Tests d’exécution](06-应用实战/03-SQL智能体/004%2003-SQL智能体执行流程验证.ipynb) |
| [Construire une taxonomie et entraîner un classifieur avec TNT-LLM](06-应用实战/04-TNT-LLM/README.fr.md) | [Lecture bilingue](06-应用实战/04-TNT-LLM/04-TNT-LLM中英对照.html) · [Lecture du code](06-应用实战/04-TNT-LLM/003%2004-TNT-LLM代码逐段精讲.ipynb) · [Tests d’exécution](06-应用实战/04-TNT-LLM/004%2004-TNT-LLM执行流程验证.ipynb) |
| [Traduire les repères visuels de WebVoyager en actions du navigateur](06-应用实战/05-WebVoyager/README.fr.md) | [Lecture bilingue](06-应用实战/05-WebVoyager/05-WebVoyager中英对照.html) · [Lecture du code](06-应用实战/05-WebVoyager/003%2005-WebVoyager代码逐段精讲.ipynb) · [Tests d’exécution](06-应用实战/05-WebVoyager/004%2005-WebVoyager执行流程验证.ipynb) |

## 07 · Simulation et évaluation

| Sujet | Fichiers |
| --- | --- |
| [Simuler une demande de remboursement et déterminer la fin du dialogue](07-模拟与评测/01-对话模拟/README.fr.md) | [Lecture bilingue](07-模拟与评测/01-对话模拟/01-对话模拟中英对照.html) · [Lecture du code](07-模拟与评测/01-对话模拟/003%2001-对话模拟代码逐段精讲.ipynb) · [Tests d’exécution](07-模拟与评测/01-对话模拟/004%2001-对话模拟执行流程验证.ipynb) |
| [Comparer les dialogues simulés dans LangSmith](07-模拟与评测/02-LangSmith对话评测/README.fr.md) | [Lecture bilingue](07-模拟与评测/02-LangSmith对话评测/02-LangSmith对话评测中英对照.html) · [Lecture du code](07-模拟与评测/02-LangSmith对话评测/003%2002-LangSmith对话评测代码逐段精讲.ipynb) · [Tests d’exécution](07-模拟与评测/02-LangSmith对话评测/004%2002-LangSmith对话评测执行流程验证.ipynb) |
| [Examiner tests, récupération d’exemples et aide humaine dans USACO](07-模拟与评测/03-USACO编程评测/README.fr.md) | [Lecture bilingue](07-模拟与评测/03-USACO编程评测/03-USACO编程评测中英对照.html) · [Lecture du code](07-模拟与评测/03-USACO编程评测/003%2003-USACO编程评测代码逐段精讲.ipynb) · [Tests d’exécution](07-模拟与评测/03-USACO编程评测/004%2003-USACO编程评测执行流程验证.ipynb) |

## 08 · Déploiement et accès

| Sujet | Fichiers |
| --- | --- |
| [Relier serveur local, graphe et client](08-部署与权限/00-本地服务/README.fr.md) | [Lecture bilingue](08-部署与权限/00-本地服务/00-本地服务中英对照.html) · [Lecture du code](08-部署与权限/00-本地服务/003%2000-本地服务代码逐段精讲.ipynb) · [Tests d’exécution](08-部署与权限/00-本地服务/004%2000-本地服务执行流程验证.ipynb) |
| [Identifier l’utilisateur à l’origine de chaque requête](08-部署与权限/01-身份认证入门/README.fr.md) | [Lecture bilingue](08-部署与权限/01-身份认证入门/01-身份认证入门中英对照.html) · [Lecture du code](08-部署与权限/01-身份认证入门/003%2001-身份认证入门代码逐段精讲.ipynb) · [Tests d’exécution](08-部署与权限/01-身份认证入门/004%2001-身份认证入门执行流程验证.ipynb) |
| [Limiter la lecture aux conversations de chaque utilisateur](08-部署与权限/03-资源授权/README.fr.md) | [Lecture bilingue](08-部署与权限/03-资源授权/03-资源授权中英对照.html) · [Lecture du code](08-部署与权限/03-资源授权/003%2003-资源授权代码逐段精讲.ipynb) · [Tests d’exécution](08-部署与权限/03-资源授权/004%2003-资源授权执行流程验证.ipynb) |
| [Brancher un fournisseur d’identité en conservant les droits d’accès](08-部署与权限/02-接入身份服务/README.fr.md) | [Lecture bilingue](08-部署与权限/02-接入身份服务/02-接入身份服务中英对照.html) · [Lecture du code](08-部署与权限/02-接入身份服务/003%2002-接入身份服务代码逐段精讲.ipynb) · [Tests d’exécution](08-部署与权限/02-接入身份服务/004%2002-接入身份服务执行流程验证.ipynb) |

## Méthodes et références

- **ReAct** · [Principes et implémentation](../../../03-核心技术/08-ReAct/ReAct/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/ReAct/README.fr.md) · [LangChain中ReAct的实现原理浅析-CSDN](../../../03-核心技术/08-ReAct/ReAct/01-技术文档/LangChain中ReAct的实现原理浅析-CSDN.md) · [ReAct论文解析-CSDN](../../../03-核心技术/08-ReAct/ReAct/01-技术文档/ReAct论文解析-CSDN.md)
- **ReWOO** · [Principes et implémentation](../../../03-核心技术/07-Planning/ReWOO/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/ReWOO/README.fr.md) · [ReWOO框架解析-CSDN](../../../03-核心技术/07-Planning/ReWOO/01-技术文档/ReWOO框架解析-CSDN.md)
- **LLMCompiler** · [Principes et implémentation](../../../03-核心技术/07-Planning/LLMCompiler/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/LLMCompiler/README.fr.md) · [LLMCompiler框架解析-CSDN](../../../03-核心技术/07-Planning/LLMCompiler/01-技术文档/LLMCompiler框架解析-CSDN.md)
- **Plan-and-Execute** · [Principes et implémentation](../../../03-核心技术/07-Planning/Plan-and-Execute/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Plan-and-Execute/README.fr.md) · [Plan-and-Solve论文解析-CSDN](../../../03-核心技术/07-Planning/Plan-and-Execute/01-技术文档/Plan-and-Solve论文解析-CSDN.md)
- **Reflection** · [Principes et implémentation](../../../03-核心技术/09-Reflection/Reflection/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Reflection/README.fr.md)
- **Reflexion** · [Principes et implémentation](../../../03-核心技术/09-Reflection/Reflexion/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Reflexion/README.fr.md) · [Reflection框架解析-CSDN](../../../03-核心技术/09-Reflection/Reflexion/01-技术文档/Reflection框架解析-CSDN.md)
- **LATS** · [Principes et implémentation](../../../03-核心技术/07-Planning/LATS/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/LATS/README.fr.md) · [LATS框架解析-CSDN](../../../03-核心技术/07-Planning/LATS/01-技术文档/LATS框架解析-CSDN.md)
- **ToT** · [Principes et implémentation](../../../03-核心技术/07-Planning/ToT/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/ToT/README.fr.md)
- **Self-Discover** · [Principes et implémentation](../../../03-核心技术/07-Planning/Self-Discover/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Self-Discover/README.fr.md)
- **Adaptive-RAG** · [Principes et implémentation](../../../03-核心技术/05-RAG/Adaptive-RAG/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Adaptive-RAG/README.fr.md)
- **CRAG** · [Principes et implémentation](../../../03-核心技术/05-RAG/CRAG/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/CRAG/README.fr.md)
- **Self-RAG** · [Principes et implémentation](../../../03-核心技术/05-RAG/Self-RAG/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Self-RAG/README.fr.md)
- **Agentic-RAG** · [Principes et implémentation](../../../03-核心技术/05-RAG/Agentic-RAG/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/Agentic-RAG/README.fr.md)
- **TNT-LLM** · [Principes et implémentation](../../../03-核心技术/02-Prompt-Engineering/TNT-LLM/README.fr.md) · [Recherche et code](../../../04-源码解析/论文复现/TNT-LLM/README.fr.md)
