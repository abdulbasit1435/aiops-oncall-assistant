# AI On-Call Assistant (AIOps)

![CI Pipeline](https://github.com/abdulbasit1435/aiops-oncall-assistant/actions/workflows/ci.yml/badge.svg)
![Security Scan](https://github.com/abdulbasit1435/aiops-oncall-assistant/actions/workflows/ci.yml/badge.svg)
![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)

An automated **AIOps On-Call Incident Response System** built on Kubernetes (`k3d`). It detects pod failures via Prometheus alerts, aggregates diagnostic context (status, limits, recent events, and container logs) through the Kubernetes API, analyzes root causes using a local LLM (**Ollama / Qwen 2.5**), and dispatches structured remediation guides directly to **Discord** within minutes—all at **$0 cost** and fully offline.

---

## 🏗️ Architecture & Data Flow

```text
namespace demo                     namespace monitoring               namespace aiops
┌─────────────────────────┐          ┌───────────────────────┐        ┌─────────────────────────┐
│ payment-api (CrashLoop) │ ──m──>   │ Prometheus            │        │ oncall-assistant        │
│ report-worker (OOMKilled│          │   alert rules (1m)    │        │ (Python FastAPI)        │
│ frontend (ImagePullErr) │          │          ↓            │        │                         │
└─────────────────────────┘          │    Alertmanager       │        │   ask AI ──> Ollama     │
             ▲                       └──────────┬────────────┘        │             (qwen2.5)   │
             │                                  │ webhook             │   post   ──> Discord    │
             └────── read-only RBAC ────────────┘                     └─────────────────────────┘EOF

