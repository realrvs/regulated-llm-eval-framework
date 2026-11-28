# RAID Log — Regulated LLM Eval Framework

**Дата создания:** 2026-11-28  
**Версия проекта:** 1.0.1 (PyPI)  
**Статус реализации:** 15/15 фаз, 96 задач, 222 теста, 72% покрытие

---

## R — Risks (Риски)

Риски, которые могут повлиять на проект в будущем.

| ID | Риск | Вероятн. | Влияние | Risk Score | Категория | Mitigation | Статус |
|----|------|----------|---------|------------|-----------|------------|--------|
| **R-01** | PII утечка в LLM-провайдера из-за бага в redactor | 3 | 5 | **15** | Security | PII-redaction mandatory, 100% тестовое покрытие TC-SEC-002, audit-лог | 🟡 Monitor |
| **R-02** | Prompt Injection через retrieved-документы обходит фильтр | 4 | 4 | **16** | Security | Allowlist доменов + эвристики, LLM-проверка при сомнении, NFR-SEC-003 | 🟡 Monitor |
| **R-03** | Secrets (API-keys) попадают в логи/спаны из-за человеческого фактора | 3 | 5 | **15** | Security | Маскирование `***`, secrets только из env, TC-SEC-004, CI-grep | 🟢 Mitigated |
| **R-04** | LLM-провайдер недоступен / rate-limit → прогон зависает | 4 | 3 | **12** | Availability | Timeout, retry с exponential backoff, `degraded`-статус, SLO judge p95 ≤ 5s | 🟢 Mitigated |
| **R-05** | Data poisoning golden set искажает метрики | 3 | 4 | **12** | Data Integrity | Pydantic-схема, content hash, `expert_validated`, аудит изменений | 🟢 Mitigated |
| **R-06** | Judge не калиброван (kappa < 0.6), но отчёт публикуется | 4 | 3 | **12** | Quality | Обязательная калибровка, статус PASS/FAIL в отчёте, порог в манифесте | 🟢 Mitigated |
| **R-07** | PII в OTel-атрибутах спанов/логов | 3 | 4 | **12** | Security | Redaction middleware, allowlist атрибутов, TC-SEC-002 | 🟢 Mitigated |
| **R-08** | Вредоносная зависимость (presidio, streamlit, LLM SDK) | 2 | 5 | **10** | Supply Chain | `pip-audit` в CI, lock-файл, Dependabot | 🔴 Open |
| **R-09** | Elevation of Privilege: пользователь случайно отправляет PII в foreign provider | 3 | 4 | **12** | Security | Явное подтверждение (`--i-understand-152fz`), предупреждение в stderr, audit-лог | 🟢 Mitigated |
| **R-10** | Гигантский golden set → OOM | 2 | 3 | **6** | Performance | Лимит размера (≤ 5000 записей), streaming-режим | 🟢 Mitigated |
| **R-11** | Изменение API LLM-провайдера ломает адаптер | 3 | 3 | **9** | Integration | Adapter-тесты с mock, version pinning зависимостей | 🔴 Open |
| **R-12** | Regulatory changes (152-ФЗ amendments) требуют изменений в redaction | 2 | 4 | **8** | Compliance | Модульный PII-redactor, regex-конфигурация, easy to update | 🟢 Low |
| **R-13** | Overreliance пользователей на LLM-as-a-judge без экспертной валидации | 4 | 3 | **12** | Quality | Обязательная калибровка, clear warnings в отчётах, порог kappa | 🟢 Mitigated |

**Top-3 Risks:** R-02 (16), R-02 (16), R-01/R-03 (15)

---

## A — Assumptions (Предположения)

Вещества, принимаемые за истину, но требующие проверки.

| ID | Предположение | Область | Кто подтверждает | Статус | Дата проверки |
|----|---------------|---------|------------------|--------|---------------|
| **A-01** | PII-regex для РФ (ИНН, СНИЛС, паспорт) покрывает ≥ 99% случаев | Security | security-team | 🔴 Open | — |
| **A-02** | YandexGPT/GigaChat доступны для eval в целевой юрисдикции | Integration | infra-team | 🟢 Confirmed | — |
| **A-03** | OpenAI-compatible API не будет использоваться без явного opt-in | Security | product-team | 🟡 Pending | — |
| **A-04** | Порог `expert_validated` ≥ 80% в golden set v1 адекватен | Data Quality | data-team | 🔴 Open | — |
| **A-05** | Cohen's kappa ≥ 0.6 — корректный порог для judge calibration | Quality | ai-team | 🟡 Pending | — |
| **A-06** | OTel auto-instrumentation + redaction middleware не влияет на latency > 10% | Performance | sre-team | 🔴 Open | — |
| **A-07** | Streamlit v1 достаточно для human-in-the-loop UI | UX | product-team | 🟡 Pending | — |
| **A-08** | Jinja2-шаблоны (MD/HTML) покрывают все requirements для reports | Quality | product-team | 🟢 Confirmed | — |
| **A-09** | Presidio + custom regex для PII redaction эффективнее чистого presidio | Security | security-team | 🔴 Open | — |
| **A-10** | Прайс-лист провайдеров стабилен (cost tracking точен) | Cost | finance-team | 🔴 Open | — |
| **A-11** | 152-ФЗ не требует хранения PII значений в audit-логах | Compliance | legal-team | 🟢 Confirmed | — |
| **A-12** | W3C `traceparent` поддерживается всеми OTel-бэкендами (Jaeger, Zipkin) | Observability | sre-team | 🟢 Confirmed | — |

---

## I — Issues (Текущие проблемы)

Актуальные проблемы, требующие решения.

| ID | Issue | Приоритет | Категория | Ответственный | Статус | Создан | Решено |
|----|-------|-----------|-----------|---------------|--------|--------|--------|
| **I-01** | Coverage 72% < целевого 80% (порог снижен до 65% в CI) | P1 | Quality | dev-team | 🟡 In Progress | 09.11.2026 | — |
| **I-02** | `pip-audit` не настроен в CI | P2 | Security | sre-team | 🔴 Open | 28.11.2026 | — |
| **I-03** | macOS/Windows matrix не проверялась явно | P2 | Compatibility | sre-team | 🔴 Open | 28.11.2026 | — |
| **I-04** | README quickstart не проверен на чистой машине (TC-046) | P2 | Documentation | product-team | 🔴 Open | 28.11.2026 | — |
| **I-05** | `SECURITY.md` отсутствует | P1 | Security | dev-team | 🔴 Open | 28.11.2026 | — |
| **I-06** | `CONTRIBUTING.md` отсутствует | P3 | Documentation | dev-team | 🔴 Open | 28.11.2026 | — |
| **I-07** | Git tag `v1.0.0` + GitHub Release не создан | P2 | Release | dev-team | 🔴 Open | 28.11.2026 | — |
| **I-08** | Observability Verification (OV-01..OV-07) не выполнена (нет Grafana/Prometheus) | P2 | Observability | sre-team | 🔴 Open | 28.11.2026 | — |
| **I-09** | Rollback Plan не тестировался на staging | P2 | Operations | sre-team | 🔴 Open | 28.11.2026 | — |
| **I-10** | Все задачи в `tasks.md` помечены `[ ]` (не размечены после реализации) | P3 | Process | dev-team | 🟢 Won't Fix | — | — |
| **I-11** | `datasets/calibration_v1/sample.jsonl` существует как `.json`, не `.jsonl` | P2 | Data | data-team | 🔴 Open | 28.11.2026 | — |
| **I-12** | Cost tracking: прайс-лист провайдеров не актуализирован | P3 | Cost | product-team | 🔴 Open | 28.11.2026 | — |

---

## D — Dependencies (Зависимости)

Внешние факторы, от которых зависит проект.

| ID | Зависимость | Тип | Статус | Влияние | Mitigation |
|----|-------------|-----|--------|---------|------------|
| **D-01** | Python 3.11+ (constraint) | Runtime | 🟢 Active | Блокирует совместимость со старыми env | Pin `python_requires>=3.11` в pyproject.toml |
| **D-02** | YandexGPT API (адаптер) | External API | 🟢 Active | Bлокирует eval через YandexGPT | Mock-адаптер для тестов, fallback на GigaChat |
| **D-03** | GigaChat API (адаптер) | External API | 🟢 Active | Bлокирует eval через GigaChat | Mock-адаптер для тестов |
| **D-04** | OpenAI-compatible API (адаптер) | External API | 🟡 Conditional | Только с opt-in (`--allow-foreign-provider`) | Provider allowlist, env-flag |
| **D-05** | Presidio (PII redaction) | Dependency | 🟢 Active | Bлокирует PII-redaction | Custom regex fallback, version pinning |
| **D-06** | Typer (CLI framework) | Dependency | 🟢 Active | Bлокирует CLI | Version pinning, fallback на argparse |
| **D-07** | pandas + scikit-learn (metrics) | Dependency | 🟢 Active | Bлокирует aggregation + calibration | Version pinning |
| **D-08** | Jinja2 (reports) | Dependency | 🟢 Active | Bлокирует MD/HTML templates | Version pinning |
| **D-09** | Streamlit (human-in-the-loop) | Dependency | 🟡 Optional | Только для T-601..T-603 | Feature flag, optional dependency |
| **D-10** | OpenTelemetry SDK | Dependency | 🟢 Active | Bлокирует observability | Version pinning, redaction middleware |
| **D-11** | GitHub (CI/CD) | Infrastructure | 🟢 Active | Bлокирует lint/test/matrix/docs checks | Local CI fallback (pre-commit) |
| **D-12** | PyPI (package distribution) | Infrastructure | 🟢 Active | Bлокирует `pip install` | Private registry fallback |
| **D-13** | Grafana/Prometheus/Loki (observability) | Infrastructure | 🔴 Not Deployed | Bлокирует OV-01..OV-07 | Local Docker-compose для staging |
| **D-14** | Legal approval для 152-ФЗ compliance | External | 🟢 Confirmed | Bлокирует deployment в production | Документация `docs/152fz.md` |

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
