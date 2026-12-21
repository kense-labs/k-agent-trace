# k-agent-trace

English | [简体中文](README.zh-CN.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE) [![K >= 0.8.5](https://img.shields.io/badge/K-%3E%3D0.8.5-0f766e.svg)](https://github.com/kense-labs/klang) [![Version](https://img.shields.io/badge/version-v0.1.3-1d4ed8.svg)](CHANGELOG.md) [![E2E Coverage](https://img.shields.io/badge/E2E%20Coverage-100.00%25-16a34a.svg)](tests/e2e.k) [![TLC Verified](https://img.shields.io/badge/TLC%201.7.4-PASS%20x2-16a34a.svg)](verification/README.md)

**K1780** · Pure-K **调用轨迹回放** library (`科学计算与智能 / 模型应用`) for the [Kense K Language Ecosystem](https://github.com/kense-labs/kense/tree/main/ecosystem).

## Overview

智能体工具调用轨迹确定性回放校验器，逐事件核对工具标识与参数指纹并精确定位首个分歧步号。

## Architecture

- **Public Facade**: [`agent_trace.k`](agent_trace.k) (`namespace agent_trace;`) exposes stable domain types, diagnostics, and primary APIs.
- **Isolated Internals**: [`internal/`](internal/) (`agent_trace_core.k`) encapsulates core algorithms and invariants in package-scoped namespaces for collision-free multi-package imports.
- **Zero Native/FFI Dependencies**: 100% pure K (`>=0.8.5`), offline-lockable via `k.kcl` + `k.lock`.

## Installation & Usage

Install via the K package manager (`k >= 0.8.5`) with SemVer range resolution:

```sh
k add kense-labs/k-agent-trace --version "^0.1.3"
k lock
k audit
```

Import the root module in your K source file:

```k
import agent_trace;
```

See [`tests/e2e.k`](tests/e2e.k) for complete runnable end-to-end examples covering normal flows, error diagnostics, and isolated replay.

## Verification & Quality Gates

| Gate | Status | Evidence |
| --- | --- | --- |
| Pure-K Purity | **PASS** (zero FFI / foreign code) | [`agent_trace.k`](agent_trace.k) |
| End-to-End Tests | **PASS** (**100.00%** `.k` line coverage via `clang --coverage` + `llvm-cov`) | [`tests/e2e.k`](tests/e2e.k) |
| Formal Verification | **PASS x2** (8 bounded observations, TLC 1.7.4 `Prefix` & `Full`, `able-to-fail`, `escape-hatches: 0`) | [`verification/README.md`](verification/README.md) |
| Mutation Testing | **KILLED** (single-site source mutant caught with recorded counterexample) | [`verification/contract.json`](verification/contract.json) |
| Package & SemVer | **PASS** (`k lock`, `k audit`, `k build -O3 --lto --cpu=native`, `k publish --dry-run`, consumer install verified) | [`k.kcl`](k.kcl) · [`CHANGELOG.md`](CHANGELOG.md) |
| Performance | **PASS** (`-O3 --lto --cpu=native`, BCE-optimized pure K) | [`k.kcl`](k.kcl) |


Run all checks locally:

```sh
k task ci
```

Verification domain: 录制轨迹与回放轨迹长度、一致/分歧步号组合共 24 组状态。

## Versioning & Documentation

This package follows [SemVer 2.0.0](https://semver.org/) and the [K Ecosystem Versioning Policy](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md).

- [CHANGELOG](CHANGELOG.md) · [Architecture & Design](DESIGN.md) · [API Specification](API.md) · [Acceptance Criteria](ACCEPTANCE.md)

## License

Licensed under the [MIT License](LICENSE).
