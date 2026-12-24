# P008 · Schémas de développement des agents

[English](README.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [Français](README.fr.md)

[← Accueil du cours](../../README.fr.md)　·　[Accueil du projet](../../../../../README.fr.md)　·　[Notes et résultats des vérifications](学习笔记.md)　·　[Catalogue CSV](../../课程目录.csv)

[Vidéo · P008](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8)　·　[Agent Supervisor · 44:00](https://www.bilibili.com/video/BV1xwVr6FEh4/?p=8&t=2640)

La vidéo présente le superviseur vers 44:00. Le code pédagogique de ce projet reproduit la délégation à partir du catalogue. Le modèle applique des règles prédéfinies. LangChain exécute les agents spécialisés et les outils locaux. Aucune clé n’est requise.

## Lancer la première expérience

Double-cliquez sur `打开 JupyterLab.cmd` à la racine du projet et choisissez le noyau **AI Agent Course Lab (Python 3.12)**. Exécutez chaque cellule avec `Maj + Entrée`. Redémarrez ensuite le noyau et exécutez toutes les cellules pour détecter les dépendances à une session antérieure. Pour arrêter le serveur, utilisez `Ctrl+C` dans la console de lancement et suivez les indications.

Commencez par 001. Avant de lancer `P8 时长`, essayez de prévoir qui lira les données, puis consultez les événements de 005. Pour étudier la condition d’arrêt, ouvrez directement 006. Les notebooks 002 à 008 chargent automatiquement 001 avec `%run`. Gardez les huit fichiers ensemble.

## Notebooks de la leçon

| Notebook | Question |
| --- | --- |
| [001 Exemple complet du superviseur](001%20Agent%20Supervisor完整示例.ipynb) | Qui cherche le titre et la durée d’une même vidéo ? |
| [002 Définition et appel des outils](002%20工具函数定义与调用解析.ipynb) | Comment convertir 3 350 secondes en 55:50 ? |
| [003 Association des outils au modèle](003%20模型与工具绑定机制解析.ipynb) | Qui demande un outil et qui l’exécute ? |
| [004 Exécution d’un agent](004%20单个Agent执行流程解析.ipynb) | Comment lire les quatre messages d’une exécution ? |
| [005 Délégation entre agents](005%20多Agent委派机制解析.ipynb) | Pourquoi l’historique externe omet-il les appels internes du spécialiste ? |
| [006 Boucles et conditions d’arrêt](006%20Agent循环与停止条件解析.ipynb) | Que se passe-t-il sans appel d’outil ou à la limite du nombre d’étapes ? |
| [007 Comparaison des modes d’appel](007%20不同调用方式对照实验.ipynb) | Combien d’appels au modèle donnent la même réponse ? |
| [008 Exceptions et tests de régression](008%20异常情况与验证实验.ipynb) | Comment repérer un ordre incorrect malgré une réponse juste ? |

## Résultats vérifiés

Les trois méthodes donnent **55:50**. L’outil direct, le spécialiste et le superviseur déclenchent respectivement **0, 2 et 4** appels simulés au modèle. Les quatre tests passent pour le titre, la durée, une partie absente et un champ non pris en charge. Ces résultats sont propres aux règles locales. La qualité et le coût d’un modèle en ligne restent à mesurer.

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

## Environnement Python et Jupyter

Python 3.12.10 · LangChain 1.7.1 · langchain-core 1.9.6 · LangGraph 1.3.5

[Environnement Python et Jupyter · Méthode de travail](../../../../../README.fr.md)
