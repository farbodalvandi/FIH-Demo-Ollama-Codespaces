# FIH Demo — Comparative Test Report

**Review date:** 31 December 2026  
**Scope:** FIH 29.3.27 demo variants (Ollama and DeepSeek through Ollama)  
**Status:** Preliminary validation; not a production-readiness certification.

## Executive summary

GitHub Copilot agents reviewed the application source contained in both release archives using isolated environments and synthetic data. The review identified opportunities to improve AI answer accuracy and inventory search efficiency. Both variants passed their packaged backup tests. The DeepSeek review additionally passed a focused synthetic AI test suite and prepared a proposed correction, which has not been committed or released.

The original release archives and deployed versions were not modified. No draft pull requests were created and no application code was merged.

## Test results

| Check | FIH Demo — Ollama | FIH Demo — DeepSeek |
| --- | --- | --- |
| Source review of release archive | Completed | Completed |
| Backup and restore tests | 5 passed | 5 passed |
| Python source syntax | Archived Python files parsed successfully | Full archive syntax result not established |
| Focused synthetic AI tests | Not completed | 5 passed, including an Ollama-compatible mock fixture |
| Login / authorization tests | Blocked by missing test dependency | Blocked by missing dependency in test environment |
| Browser menu navigation | Not verified | Not verified |
| Actual Docker and model startup | Not verified | Not verified |
| Real model inference / response accuracy | Not benchmarked | Not benchmarked |
| Performance at large inventory scale | Not benchmarked | Not benchmarked |
| Comprehensive security validation | Not completed | Not completed |

**Interpretation:** A blocked test is not evidence that the application functionality failed. A passing synthetic test is not proof of real-model connectivity or production stability.

## AI answer quality

For precise facts already present in FIH's inventory, such as a server's installed RAM, the application should retrieve the recorded value and cite the relevant asset rather than depend on the language model to generate a number. The DeepSeek agent prepared an isolated proposed change to implement this behavior for exact-match installed-memory questions. It is not in the published demo. The Ollama agent recommended more efficient inventory retrieval while preserving fresh data.

## Recommendation

Keep the existing Ollama-based demo as the working reference for now, retain the DeepSeek demo for controlled evaluation, and validate both with the same synthetic inventory, exact-answer questions and operational scenarios. Ollama is a local model-serving runtime; DeepSeek is a family of models that can run through that runtime. These are not fundamentally competing product categories.

No conclusion about comparative model accuracy, latency or reliability is supported by this preliminary review. Before choosing a preferred model or releasing a new version, measure:

- exact inventory-answer accuracy and source citations;
- abstention when evidence is missing;
- response latency and resource usage on identical hardware;
- real model connectivity, startup, login persistence and navigation;
- relevant regression and security checks.

This shareable summary intentionally omits raw agent logs, implementation-level security findings and sensitive configuration or credential information. Detailed security follow-up belongs in a controlled-access review.
