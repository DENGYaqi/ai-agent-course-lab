# Laboratoire d’apprentissage et de validation des agents IA

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

Étudiez les agents avec des notebooks Python exécutables. Suivez un cours, explorez le code d’un framework ou confiez la même tâche à plusieurs implémentations pour comparer leurs appels et leurs résultats.

[AI大模型码农 · Initiation au développement d’agents IA](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.fr.md)　·　[P008 · Schémas de développement des agents](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/README.fr.md)　·　[Copier le modèle de notebook commenté](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb)

## Lancer la première expérience

Double-cliquez sur `打开 JupyterLab.cmd` à la racine du projet et choisissez le noyau **AI Agent Course Lab (Python 3.12)**. Exécutez chaque cellule avec `Maj + Entrée`. Redémarrez ensuite le noyau et exécutez toutes les cellules pour détecter les dépendances à une session antérieure. Pour arrêter le serveur, utilisez `Ctrl+C` dans la console de lancement et suivez les indications.

Commencez par 001. Avant de lancer `P8 时长`, essayez de prévoir qui lira les données, puis consultez les événements de 005. Pour étudier la condition d’arrêt, ouvrez directement 006. Les notebooks 002 à 008 chargent automatiquement 001 avec `%run`. Gardez les huit fichiers ensemble.

[001 Exemple complet du superviseur](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb)　·　[006 Boucles et conditions d’arrêt](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb)　·　[Notes et résultats des vérifications](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

P008 contient huit notebooks sur la délégation par le superviseur. Les autres parties sont uniquement indexées. Les trois méthodes donnent **55:50**. L’outil direct, le spécialiste et le superviseur déclenchent respectivement **0, 2 et 4** appels simulés au modèle. Les quatre tests passent pour le titre, la durée, une partie absente et un champ non pris en charge. Ces résultats sont propres aux règles locales. La qualité et le coût d’un modèle en ligne restent à mesurer.

## Parcours et avancement

Conservez chaque implémentation à un seul endroit, selon la question étudiée. Utilisez des liens relatifs depuis les autres thèmes. Les numéros ci-dessous ouvrent les expériences correspondantes de P008.

| Dossier | Objectif et avancement | Accès |
| --- | --- | --- |
| `01-课程学习/` | Suivre une vidéo, un livre ou un tutoriel officiel. Un cours Bilibili de 94 parties est indexé. | [Accueil du cours](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/README.fr.md) |
| `02-框架学习/` | Étudier les API des frameworks. P008 illustre l’association des outils avec LangChain. Des séries indépendantes sont prévues. | [003](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) |
| `03-核心技术/` | Comprendre un mécanisme en passant des principes au Python de base, aux API des modèles, aux frameworks, au code source et aux comparaisons. | [005](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) |
| `04-源码解析/` | Suivre le code des frameworks et projets, reproduire des articles. La boucle de LangChain 1.7.1 a été vérifiée. | [006](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) |
| `05-对比实验/` | Comparer plusieurs implémentations sur une même tâche. Trois points d’entrée ont été comparés. Les essais entre frameworks restent à faire. | [007](01-课程学习/B站/AI大模型码农-AI%20Agent开发零基础教程/02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) |
| `06-项目实战/` | Combiner plusieurs composants dans une application. Projets envisagés autour du support, de NL2SQL, des bases de connaissances, des agents multiples et de la recherche approfondie. | — |
| `07-个人实验/` | Consigner les hypothèses, les petits essais et les échecs. Classer ensuite les résultats validés par thème. | — |
| `08-公共资源/` | Partager des modèles de notebook, des données et des images. Un modèle exécutable est disponible. | [Copier le modèle de notebook commenté](08-公共资源/Notebook模板/000%20代码解析与验证模板.ipynb) |

## Arborescence complète

L’astérisque `*` désigne un élément prévu et tous ses descendants. Créez les dossiers thématiques au début du travail. Les quatre éditions conservent les noms chinois utilisés sur le disque. `.venv/` est généré en local.

<details>
<summary>Afficher toute l’arborescence</summary>

```text
ai-agent-course-lab/
├── README.md
├── README.zh-CN.md
├── README.ja.md
├── README.fr.md
├── .gitignore
├── .env.example
├── requirements.txt
├── 打开 JupyterLab.cmd
├── .venv/
├── 01-课程学习/
│   ├── B站/
│   │   └── AI大模型码农-AI Agent开发零基础教程/
│   │       ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       ├── 课程目录.csv
│   │       ├── 01-入门筑基/
│   │       │   ├── P002-认识大模型/ *
│   │       │   ├── P003-大模型的应用场景/ *
│   │       │   ├── P004-Gradio快速入门/ *
│   │       │   ├── P005-提示词工程入门/ *
│   │       │   └── P006-提示词应用实战/ *
│   │       ├── 02-Agent方法论/
│   │       │   ├── P007-Agent应用开发指南/ *
│   │       │   ├── P008-Agent开发典型范式/
│   │       │   │   ├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
│   │       │   │   ├── 001 Agent Supervisor完整示例.ipynb
│   │       │   │   ├── 002 工具函数定义与调用解析.ipynb
│   │       │   │   ├── 003 模型与工具绑定机制解析.ipynb
│   │       │   │   ├── 004 单个Agent执行流程解析.ipynb
│   │       │   │   ├── 005 多Agent委派机制解析.ipynb
│   │       │   │   ├── 006 Agent循环与停止条件解析.ipynb
│   │       │   │   ├── 007 不同调用方式对照实验.ipynb
│   │       │   │   ├── 008 异常情况与验证实验.ipynb
│   │       │   │   ├── 学习笔记.md
│   │       │   │   ├── images/ *
│   │       │   │   └── data/ *
│   │       │   ├── P009-Agent核心能力与开发框架/ *
│   │       │   └── P010-大模型时代的Agent开发方法论/ *
│   │       ├── 03-Agent进阶篇/
│   │       ├── 04-Agent项目篇/ *
│   │       ├── 05-RAG原理篇/ *
│   │       ├── 06-RAG进阶篇/ *
│   │       ├── 07-RAG实操篇/ *
│   │       ├── 08-框架实战篇/ *
│   │       ├── 09-Prompt入门到精通/ *
│   │       ├── 10-Transformer入门到精通/ *
│   │       ├── 11-Codex入门到精通/ *
│   │       └── 12-项目实战篇/ *
│   ├── YouTube/ *
│   ├── Coursera/ *
│   ├── DeepLearning.AI/ *
│   ├── 官方教程/ *
│   └── 书籍学习/ *
├── 02-框架学习/
│   ├── LangChain/ *
│   ├── LangGraph/ *
│   ├── AutoGen/ *
│   ├── CrewAI/ *
│   ├── LlamaIndex/ *
│   ├── OpenAI-Agents-SDK/ *
│   ├── Google-ADK/ *
│   ├── Semantic-Kernel/ *
│   ├── Pydantic-AI/ *
│   └── Agno/ *
├── 03-核心技术/
│   ├── 01-大模型调用/ *
│   ├── 02-Prompt-Engineering/ *
│   ├── 03-Function-Calling/ *
│   ├── 04-Tool-Calling/ *
│   ├── 05-RAG/ *
│   ├── 06-Memory/ *
│   ├── 07-Planning/ *
│   ├── 08-ReAct/ *
│   ├── 09-Reflection/ *
│   ├── 10-Multi-Agent/ *
│   ├── 11-MCP/ *
│   ├── 12-A2A/ *
│   ├── 13-Context-Engineering/ *
│   └── 14-Agent-Evaluation/ *
├── 04-源码解析/
│   ├── 框架源码/ *
│   │   ├── LangChain/
│   │   ├── LangGraph/
│   │   └── CrewAI/
│   ├── 开源项目/ *
│   │   ├── AutoGPT/
│   │   ├── OpenManus/
│   │   └── Generative-Agents/
│   └── 论文复现/ *
├── 05-对比实验/
│   ├── 框架对比/ *
│   ├── 大模型对比/ *
│   ├── Agent架构对比/ *
│   ├── RAG方案对比/ *
│   ├── Memory方案对比/ *
│   └── 性能与成本对比/ *
├── 06-项目实战/
│   ├── 智能客服/ *
│   ├── NL2SQL/ *
│   ├── 知识库问答/ *
│   ├── 多智能体协作/ *
│   └── Deep-Research/ *
├── 07-个人实验/
└── 08-公共资源/
    ├── 数据集/ *
    ├── 测试数据/ *
    ├── 图片/ *
    └── Notebook模板/
        └── 000 代码解析与验证模板.ipynb
```

</details>

### Quatre exemples pour les prochaines études

Les exemples suivants décrivent des études à venir. Adaptez-les au framework, à l’article ou à la tâche. Ils ne figurent pas dans les travaux terminés.

<details>
<summary>Afficher les exemples de frameworks, techniques, code et comparaisons</summary>

```text
02-框架学习/LangGraph/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── requirements.txt
├── 01-基础入门/
│   ├── 001 第一个LangGraph应用.ipynb
│   ├── 002 State状态定义与传递.ipynb
│   ├── 003 Node节点定义与执行.ipynb
│   ├── 004 Edge边与条件分支.ipynb
│   └── 005 Graph编译与运行.ipynb
├── 02-工具调用/
├── 03-状态管理/
├── 04-记忆与持久化/
├── 05-循环与终止条件/
├── 06-多智能体协作/
├── 07-人机协作/
├── 08-流式输出/
├── 09-异常处理/
└── 10-综合案例/

03-核心技术/03-Function-Calling/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 Function Calling基本原理.ipynb
├── 002 Python函数与参数定义.ipynb
├── 003 JSON Schema参数描述.ipynb
├── 004 模型如何选择函数.ipynb
├── 005 模型如何生成函数参数.ipynb
├── 006 Python如何执行函数.ipynb
├── 007 函数执行结果如何返回模型.ipynb
├── 008 多轮函数调用实现.ipynb
├── 009 并行函数调用实现.ipynb
├── 010 函数调用异常处理.ipynb
└── 011 完整实现与验证.ipynb

04-源码解析/开源项目/AutoGPT/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 001 项目整体架构解析.ipynb
├── 002 Agent实例化过程.ipynb
├── 003 run方法执行流程.ipynb
├── 004 Prompt构建过程.ipynb
├── 005 大模型调用过程.ipynb
├── 006 模型输出解析过程.ipynb
├── 007 Command命令执行过程.ipynb
├── 008 Memory读写过程.ipynb
├── 009 Agent循环控制机制.ipynb
└── 010 finish停止条件解析.ipynb

05-对比实验/框架对比/001-多智能体任务委派/
├── README.md · README.zh-CN.md · README.ja.md · README.fr.md
├── 实验方案.md
├── 测试数据.json
├── 001 原生Python实现.ipynb
├── 002 LangChain实现.ipynb
├── 003 LangGraph实现.ipynb
├── 004 CrewAI实现.ipynb
├── 005 AutoGen实现.ipynb
├── 006 OpenAI Agents SDK实现.ipynb
├── 007 实验结果分析.ipynb
└── 实验报告.md
```

</details>

## Méthode de travail

### Classement et noms de fichiers

- Classez les cours par plateforme, auteur et cours, numéro de chapitre sur deux chiffres et thème, puis `P` suivi de trois chiffres et du titre. Utilisez le numéro de partie Bilibili comme identifiant. Classez les frameworks par nom et les comparaisons par tâche.
- Numérotez les notebooks sur le modèle `001 Sujet.ipynb`. Passez de l’exemple complet à l’explication, puis à la comparaison et aux vérifications. Réservez `000` aux modèles. Placez les données et les figures locales dans `data/` et `images/`, les ressources communes dans `08-公共资源/`.
- Placez les exemples pédagogiques exécutables dans des fichiers `.ipynb`. Réservez `.py` aux applications indépendantes, modules partagés et tests automatisés nécessaires. Rédigez les explications et commentaires en chinois, gardez les termes techniques et les identifiants en anglais.
- Maintenez quatre README pour le projet, chaque cours et chaque leçon. L’anglais est la langue par défaut, avec des versions chinoise, japonaise et française. Actualisez ensemble les dossiers, les progrès, les dépendances et les liens relatifs.

### Expliquer une question dans un notebook

1. **Contexte et objectif.** Décrivez le problème, son usage, les prérequis et le critère de réussite. Invitez le lecteur à prévoir le résultat.
2. **Sources.** Donnez le minutage de la vidéo ou un lien vers la documentation, l’article ou le code. Distinguez code original vérifié, reproduction et extension personnelle. Signalez les appels simulés et les appels réels.
3. **Mécanisme.** Représentez les entrées, les décisions du modèle, les outils, les valeurs renvoyées et l’arrêt dans un schéma. Précisez les rôles du modèle, de Python et du framework.
4. **Environnement et exemple.** Indiquez le noyau, les versions de Python et des dépendances principales, les données et les réglages. Fournissez un exemple exécutable et chargez explicitement les notebooks partagés.
5. **Lecture du code.** Traitez une question par cellule. Expliquez la syntaxe, les fonctions appelantes, les arguments, les valeurs renvoyées et les choix de conception. Affichez les types, les valeurs intermédiaires et l’ordre des messages.
6. **Résultats.** Conservez les sorties réelles. Expliquez leur origine et les écarts par rapport aux prévisions. Retirez les secrets, données personnelles et journaux inutiles.
7. **Code source.** Relevez le dépôt, la version ou le commit, le fichier et les numéros de ligne. Montrez les fonctions appelantes et appelées, ainsi que les arguments réels. Séparez les faits des hypothèses.
8. **Comparaisons et erreurs.** Variez une seule condition à la fois. Testez les cas normaux, les limites et les échecs. Expliquez les causes et remèdes. Vérifiez par des assertions la réponse et l’ordre des appels.
9. **Synthèse et exercice.** Indiquez les limites, les points à vérifier et les liens utiles. Proposez une modification à essayer. Redémarrez le noyau, exécutez toutes les cellules et vérifiez leurs sorties.

### Comparaisons et rapports

Fixez la tâche, la sortie attendue et les critères de réussite. Gardez si possible le même modèle et la même version, les mêmes entrées, outils et budget. Consignez les différences et le nombre de répétitions. Comparez les étapes, la complexité du code, les chemins d’exécution, les appels au modèle, les jetons en entrée et sortie, la durée, le coût, l’exactitude, la stabilité et la maintenance. Identifiez les mesures, les déductions et les valeurs non mesurées. Le nombre d’appels simulés ne permet pas de déterminer un coût en ligne.

## Environnement Python et Jupyter

Le noyau du projet est configuré sur ce PC. Le lanceur privilégie JupyterLab dans le projet et peut réutiliser l’installation AI-Agent-Study. Sur un nouvel ordinateur uniquement, exécutez les commandes PowerShell suivantes à la racine du projet.

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt "jupyterlab==4.5.7"
.\.venv\Scripts\python.exe -m ipykernel install --prefix "$PWD\.venv" --name ai-agent-course-lab --display-name "AI Agent Course Lab (Python 3.12)"
& '.\打开 JupyterLab.cmd'
```

Réutilisez le noyau par défaut si possible. Pour une dépendance incompatible, une version ancienne ou une application séparée, créez `.venv-sujet/`, notez les dépendances et attribuez un nom de noyau distinct. Installez les frameworks selon les besoins. P008 est hors ligne. Laissez `.env.example` vide et conservez les clés uniquement dans un fichier `.env` ignoré. Supprimez toute clé des sorties enregistrées.
