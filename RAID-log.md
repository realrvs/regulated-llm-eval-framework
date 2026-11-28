# RAID Log — Regulated LLM Eval Framework

**Дата создания:** 2026-11-28  
**Версия проекта:** 1.0.1 (PyPI)  
**Статус реализации:** 15/15 фаз, 96 задач, 222 теста, 72% покрытие  
**Milestone:** [RAID Log](https://github.com/realrvs/regulated-llm-eval-framework/milestone/16) (47 open / 0 closed)

---

## R — Risks (Риски)

Риски, которые могут повлиять на проект в будущем.

| ID | GitHub | Риск | Вероятн. | Влияние | Risk Score | Категория | Статус |
|----|--------|------|----------|---------|------------|-----------|--------|
| **R-01** | [#152](https://github.com/realrvs/regulated-llm-eval-framework/issues/152) | PII утечка в LLM-провайдера | 3 | 5 | **15** | Security | 🟡 Monitor |
| **R-02** | [#160](https://github.com/realrvs/regulated-llm-eval-framework/issues/160) | Prompt Injection обходит фильтр | 4 | 4 | **16** | Security | 🟡 Monitor |
| **R-03** | [#163](https://github.com/realrvs/regulated-llm-eval-framework/issues/163) | Secrets в логах/спанах | 3 | 5 | **15** | Security | 🟢 Mitigated |
| **R-04** | [#162](https://github.com/realrvs/regulated-llm-eval-framework/issues/162) | LLM-провайдер недоступен / rate-limit | 4 | 3 | **12** | Availability | 🟢 Mitigated |
| **R-05** | [#151](https://github.com/realrvs/regulated-llm-eval-framework/issues/151) | Data poisoning golden set | 3 | 4 | **12** | Data Integrity | 🟢 Mitigated |
| **R-06** | [#157](https://github.com/realrvs/regulated-llm-eval-framework/issues/157) | Judge не калиброван (kappa < 0.6) | 4 | 3 | **12** | Quality | 🟢 Mitigated |
| **R-07** | [#155](https://github.com/realrvs/regulated-llm-eval-framework/issues/155) | PII в OTel-атрибутах | 3 | 4 | **12** | Security | 🟢 Mitigated |
| **R-08** | [#158](https://github.com/realrvs/regulated-llm-eval-framework/issues/158) | Вредоносная зависимость | 2 | 5 | **10** | Supply Chain | 🔴 Open |
| **R-09** | [#161](https://github.com/realrvs/regulated-llm-eval-framework/issues/161) | EoP: PII в foreign provider | 3 | 4 | **12** | Security | 🟢 Mitigated |
| **R-10** | [#159](https://github.com/realrvs/regulated-llm-eval-framework/issues/159) | Гигантский golden set → OOM | 2 | 3 | **6** | Performance | 🟢 Mitigated |
| **R-11** | [#205](https://github.com/realrvs/regulated-llm-eval-framework/issues/205) | Изменение API LLM-провайдера | 3 | 3 | **9** | Integration | 🔴 Open |
| **R-12** | [#206](https://github.com/realrvs/regulated-llm-eval-framework/issues/206) | Regulatory changes (152-ФЗ) | 2 | 4 | **8** | Compliance | 🟢 Low |
| **R-13** | [#204](https://github.com/realrvs/regulated-llm-eval-framework/issues/204) | Overreliance на LLM-as-a-judge | 4 | 3 | **12** | Quality | 🟢 Mitigated |

**Top-3 Risks:** R-02 (16), R-02 (16), R-01/R-03 (15)

---

## A — Assumptions (Предположения)

Предположения, принимаемые за истину, но требующие проверки.

| ID | GitHub | Предположение | Область | Статус |
|----|--------|---------------|---------|--------|
| **A-01** | [#164](https://github.com/realrvs/regulated-llm-eval-framework/issues/164) | PII-regex покрывает ≥ 99% случаев | Security | 🔴 Open |
| **A-02** | [#174](https://github.com/realrvs/regulated-llm-eval-framework/issues/174) | YandexGPT/GigaChat доступны | Integration | 🟢 Confirmed |
| **A-03** | [#167](https://github.com/realrvs/regulated-llm-eval-framework/issues/167) | OpenAI без явного opt-in | Security | 🟡 Pending |
| **A-04** | [#177](https://github.com/realrvs/regulated-llm-eval-framework/issues/177) | expert_validated ≥ 80% адекватен | Data Quality | 🔴 Open |
| **A-05** | [#166](https://github.com/realrvs/regulated-llm-eval-framework/issues/166) | kappa ≥ 0.6 — корректный порог | Quality | 🟡 Pending |
| **A-06** | [#169](https://github.com/realrvs/regulated-llm-eval-framework/issues/169) | OTel не влияет на latency > 10% | Performance | 🔴 Open |
| **A-07** | [#173](https://github.com/realrvs/regulated-llm-eval-framework/issues/173) | Streamlit v1 достаточно для UI | UX | 🟡 Pending |
| **A-08** | [#165](https://github.com/realrvs/regulated-llm-eval-framework/issues/165) | Jinja2 покрывает все requirements | Quality | 🟢 Confirmed |
| **A-09** | [#170](https://github.com/realrvs/regulated-llm-eval-framework/issues/170) | Presidio + regex эффективнее | Security | 🔴 Open |
| **A-10** | [#171](https://github.com/realrvs/regulated-llm-eval-framework/issues/171) | Прайс-лист стабилен | Cost | 🔴 Open |
| **A-11** | [#176](https://github.com/realrvs/regulated-llm-eval-framework/issues/176) | 152-ФЗ не требует PII в логах | Compliance | 🟢 Confirmed |
| **A-12** | [#175](https://github.com/realrvs/regulated-llm-eval-framework/issues/175) | traceparent поддерживается всеми | Observability | 🟢 Confirmed |

---

## I — Issues (Текущие проблемы)

Актуальные проблемы, требующие решения.

| ID | GitHub | Issue | Приоритет | Категория | Статус |
|----|--------|-------|-----------|-----------|--------|
| **I-01** | [#184](https://github.com/realrvs/regulated-llm-eval-framework/issues/184) | Coverage 72% < 80% (порог 65%) | P1 | Quality | 🟡 In Progress |
| **I-02** | [#185](https://github.com/realrvs/regulated-llm-eval-framework/issues/185) | pip-audit не настроен в CI | P2 | Security | 🔴 Open |
| **I-03** | [#182](https://github.com/realrvs/regulated-llm-eval-framework/issues/182) | macOS/Windows matrix не проверялась | P2 | Compatibility | 🔴 Open |
| **I-04** | [#181](https://github.com/realrvs/regulated-llm-eval-framework/issues/181) | README quickstart не проверен | P2 | Documentation | 🔴 Open |
| **I-05** | [#180](https://github.com/realrvs/regulated-llm-eval-framework/issues/180) | SECURITY.md отсутствует | P1 | Security | 🔴 Open |
| **I-06** | [#178](https://github.com/realrvs/regulated-llm-eval-framework/issues/178) | CONTRIBUTING.md отсутствует | P3 | Documentation | 🔴 Open |
| **I-07** | [#186](https://github.com/realrvs/regulated-llm-eval-framework/issues/186) | Git tag v1.0.0 + Release не создан | P2 | Release | 🔴 Open |
| **I-08** | [#179](https://github.com/realrvs/regulated-llm-eval-framework/issues/179) | Observability Verification не выполнена | P2 | Observability | 🔴 Open |
| **I-09** | [#187](https://github.com/realrvs/regulated-llm-eval-framework/issues/187) | Rollback Plan не тестировался | P2 | Operations | 🔴 Open |
| **I-10** | — | Задачи в tasks.md помечены [ ] | P3 | Process | 🟢 Won't Fix |
| **I-11** | [#183](https://github.com/realrvs/regulated-llm-eval-framework/issues/183) | calibration_v1 как .json, не .jsonl | P2 | Data | 🔴 Open |
| **I-12** | [#188](https://github.com/realrvs/regulated-llm-eval-framework/issues/188) | Cost tracking: прайс-лист не актуален | P3 | Cost | 🔴 Open |

---

## D — Dependencies (Зависимости)

Внешние факторы, от которых зависит проект.

| ID | GitHub | Зависимость | Тип | Статус |
|----|--------|-------------|-----|--------|
| **D-01** | [#203](https://github.com/realrvs/regulated-llm-eval-framework/issues/203) | Python 3.11+ | Runtime | 🟢 Active |
| **D-02** | [#189](https://github.com/realrvs/regulated-llm-eval-framework/issues/189) | YandexGPT API | External API | 🟢 Active |
| **D-03** | [#193](https://github.com/realrvs/regulated-llm-eval-framework/issues/193) | GigaChat API | External API | 🟢 Active |
| **D-04** | [#191](https://github.com/realrvs/regulated-llm-eval-framework/issues/191) | OpenAI-compatible API | External API | 🟡 Conditional |
| **D-05** | [#195](https://github.com/realrvs/regulated-llm-eval-framework/issues/195) | Presidio (PII redaction) | Dependency | 🟢 Active |
| **D-06** | [#190](https://github.com/realrvs/regulated-llm-eval-framework/issues/190) | Typer (CLI) | Dependency | 🟢 Active |
| **D-07** | [#192](https://github.com/realrvs/regulated-llm-eval-framework/issues/192) | pandas + scikit-learn | Dependency | 🟢 Active |
| **D-08** | [#197](https://github.com/realrvs/regulated-llm-eval-framework/issues/197) | Jinja2 (reports) | Dependency | 🟢 Active |
| **D-09** | [#194](https://github.com/realrvs/regulated-llm-eval-framework/issues/194) | Streamlit (human-in-the-loop) | Dependency | 🟡 Optional |
| **D-10** | [#198](https://github.com/realrvs/regulated-llm-eval-framework/issues/198) | OpenTelemetry SDK | Dependency | 🟢 Active |
| **D-11** | [#201](https://github.com/realrvs/regulated-llm-eval-framework/issues/201) | GitHub (CI/CD) | Infrastructure | 🟢 Active |
| **D-12** | [#200](https://github.com/realrvs/regulated-llm-eval-framework/issues/200) | PyPI (distribution) | Infrastructure | 🟢 Active |
| **D-13** | [#199](https://github.com/realrvs/regulated-llm-eval-framework/issues/199) | Grafana/Prometheus/Loki | Infrastructure | 🔴 Not Deployed |
| **D-14** | [#202](https://github.com/realrvs/regulated-llm-eval-framework/issues/202) | Legal approval (152-ФЗ) | External | 🟢 Confirmed |

---

## Сводка

| Категория | Всего | 🔴 Open | 🟡 In Progress | 🟢 Mitigated/Confirmed |
|-----------|-------|---------|----------------|------------------------|
| **Risks** | 13 | 2 | 3 | 8 |
| **Assumptions** | 12 | 4 | 3 | 5 |
| **Issues** | 12 | 9 | 1 | 2 |
| **Dependencies** | 14 | 1 | 2 | 11 |
| **Итого** | **51** | **16** | **9** | **26** |

---

## Рекомендации

1. **P0 (немедленно):** I-01 (coverage), I-05 (SECURITY.md), I-08 (observability staging)
2. **P1 (ближайшая спринт):** I-02 (pip-audit), I-03 (matrix), I-07 (tag + release)
3. **P2 (следующий релиз):** I-04 (README quickstart), I-06 (CONTRIBUTING), I-11 (calibration format)
4. **P3 (nice-to-have):** I-09 (rollback test), I-10 (tasks.md marking), I-12 (cost tracking)
