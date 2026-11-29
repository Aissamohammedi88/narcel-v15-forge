# narcel-v15-forge
ForgeHub 15: A local-first, sovereign AI agent orchestration hub. Featuring a real-time dashboard, integrated Ollama chat, and dynamic scaffolds for deploying autonomous agents. Fully self-hosted, decentralized architecture designed for high-performance local execution and modular OSS integration.
markdown

<div align="center">

# 🏭 ForgeHub 15 — Usine à Fabriquer des IA

**Créez, orchestrez et déployez des agents IA souverains en local.**

[![Status](https://img.shields.io/badge/status-v15.0--fusion-orange.svg)](#)
[![Local-First](https://img.shields.io/badge/local--first-✓-purple.svg)](#)
[![Ollama](https://img.shields.io/badge/ollama-ready-black.svg)](https://ollama.com/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](#)

[Architecture](#-architecture) · [Installation](#-installation) · [Utilisation](#-utilisation) · [Agents](#-agents--scaffolds)

</div>

---

## 🧬 Qu'est-ce que ForgeHub ?

ForgeHub est un **hub d'agents de développement** local-first. Ce n'est pas juste un chat : c'est une usine qui vous permet de générer, compiler et lancer de vrais agents autonomes sur votre machine.

L'interface web (port `5063`) vous donne accès à un tableau de bord, un chat avec votre modèle local (via Ollama), et un gestionnaire de processus (Scaffolds).

---

## 🏗️ Architecture

L'application repose sur plusieurs modules clés, visibles dans l'interface :

| Module | Rôle | Port / Statut |
|---|---|---|
| **Tableau de bord** | Supervision CPU, RAM, charge système | `5063` |
| **Agents** | Gestion des agents actifs (ex: `agent-reseau`, `agent-ia`) | Interne |
| **Chat (Fusion)** | Interface de dialogue avec le modèle (Ollama) | `11434` (Ollama) |
| **Logs** | Suivi des événements en temps réel | Interne |
| **Scaffolds** | Lancement et cycle de vie des agents | Dynamique |
| **Catalogue OSS** | Bibliothèque de modèles et d'outils open-source | Interne |

---

## 🚀 Installation & Lancement

### Prérequis
- Python 3.10+
- Ollama (pour le chat et les modèles locaux)

### Démarrage rapide

```bash
# 1. Cloner le dépôt
git clone https://github.com/Aissamohammedi88-new/ForgeHub-15.git
cd ForgeHub-15

# 2. Lancer l'usine
./forgehub.sh

Ouvrez ensuite votre navigateur sur http://127.0.0.1:5063.
🧠 Le Chat : Créer et Lancer de Vrais Agents

Le chat ne se contente pas de répondre. Il comprend vos intentions et peut interagir avec le système.

Exemples de commandes à taper dans le chat :

    Bonjour ! Tape par exemple : cree un agent qui surveille le reseau

    liste → Affiche les agents actifs

    etat → Résumé système (CPU, RAM)

    qui es tu → Identité de ForgeHub

Les commandes non reconnues sont envoyées à Ollama si installé, sinon des suggestions sont proposées.
🛠️ Développement

L'interface est découpée en composants clairs. Le backend écoute sur le port 5063. Pour modifier le comportement du chat, regardez du côté de la logique de parsing des commandes (agent, etat, liste).
