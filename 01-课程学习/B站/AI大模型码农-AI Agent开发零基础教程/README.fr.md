# AI大模型码农 · Initiation au développement d’agents IA

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← Accueil du projet](../../../README.fr.md)　·　[Vidéo](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1)　·　[Catalogue CSV](课程目录.csv)

Le catalogue du cours de AI大模型码农 contient les 94 parties vérifiées sur Bilibili, avec les titres d’origine, les durées en secondes et les liens directs. P001 présente le parcours, donc P008 correspond à la leçon 07.

P008 contient huit notebooks sur la délégation par le superviseur. Les autres parties sont uniquement indexées.

## P008 · Schémas de développement des agents

[P008 · Schémas de développement des agents](02-Agent方法论/P008-Agent开发典型范式/README.fr.md)　·　[Vidéo · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)　·　[Notes et résultats des vérifications](02-Agent方法论/P008-Agent开发典型范式/学习笔记.md)

La vidéo présente le superviseur vers 44:00. Le code pédagogique de ce projet reproduit la délégation à partir du catalogue. Le modèle applique des règles prédéfinies. LangChain exécute les agents spécialisés et les outils locaux. Aucune clé n’est requise.

Double-cliquez sur `打开 JupyterLab.cmd` à la racine du projet et choisissez le noyau **AI Agent Course Lab (Python 3.12)**. Exécutez chaque cellule avec `Maj + Entrée`. Redémarrez ensuite le noyau et exécutez toutes les cellules pour détecter les dépendances à une session antérieure. Pour arrêter le serveur, utilisez `Ctrl+C` dans la console de lancement et suivez les indications.

Commencez par 001. Avant de lancer `P8 时长`, essayez de prévoir qui lira les données, puis consultez les événements de 005. Pour étudier la condition d’arrêt, ouvrez directement 006. Les notebooks 002 à 008 chargent automatiquement 001 avec `%run`. Gardez les huit fichiers ensemble.

| Notebook | Question |
| --- | --- |
| [001 Exemple complet du superviseur](02-Agent方法论/P008-Agent开发典型范式/001%20Agent%20Supervisor完整示例.ipynb) | Qui cherche le titre et la durée d’une même vidéo ? |
| [002 Définition et appel des outils](02-Agent方法论/P008-Agent开发典型范式/002%20工具函数定义与调用解析.ipynb) | Comment convertir 3 350 secondes en 55:50 ? |
| [003 Association des outils au modèle](02-Agent方法论/P008-Agent开发典型范式/003%20模型与工具绑定机制解析.ipynb) | Qui demande un outil et qui l’exécute ? |
| [004 Exécution d’un agent](02-Agent方法论/P008-Agent开发典型范式/004%20单个Agent执行流程解析.ipynb) | Comment lire les quatre messages d’une exécution ? |
| [005 Délégation entre agents](02-Agent方法论/P008-Agent开发典型范式/005%20多Agent委派机制解析.ipynb) | Pourquoi l’historique externe omet-il les appels internes du spécialiste ? |
| [006 Boucles et conditions d’arrêt](02-Agent方法论/P008-Agent开发典型范式/006%20Agent循环与停止条件解析.ipynb) | Que se passe-t-il sans appel d’outil ou à la limite du nombre d’étapes ? |
| [007 Comparaison des modes d’appel](02-Agent方法论/P008-Agent开发典型范式/007%20不同调用方式对照实验.ipynb) | Combien d’appels au modèle donnent la même réponse ? |
| [008 Exceptions et tests de régression](02-Agent方法论/P008-Agent开发典型范式/008%20异常情况与验证实验.ipynb) | Comment repérer un ordre incorrect malgré une réponse juste ? |

## Parcours et avancement

| Partie | Section originale | Sujet |
| --- | --- | --- |
| [P001](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=1) | Agent开发零基础学习路线 | Parcours |
| [P002–P006](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=2) | 入门筑基 | Bases |
| [P007–P010](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=7) | Agent方法论 | Méthodologie des agents |
| [P011–P013](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=11) | Agent进阶篇 | Applications avancées |
| [P014–P016](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=14) | Agent项目篇 | Conception de projets |
| [P017–P024](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=17) | RAG原理篇 | Principes du RAG |
| [P025–P028](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=25) | RAG进阶篇 | RAG avancé |
| [P029–P032](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=29) | RAG实操篇 | RAG en pratique |
| [P033–P047](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=33) | 框架实战篇 | Frameworks |
| [P048–P054](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=48) | Prompt入门到精通 | Conception de prompts |
| [P055–P066](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=55) | Transformer入门到精通 | Transformer |
| [P067–P079](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=67) | Codex入门到精通 | Codex |
| [P080–P094](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=80) | 项目实战篇 | Projet pratique |

Classez les cours par plateforme, auteur et cours, numéro de chapitre sur deux chiffres et thème, puis `P` suivi de trois chiffres et du titre. Utilisez le numéro de partie Bilibili comme identifiant. Classez les frameworks par nom et les comparaisons par tâche.
