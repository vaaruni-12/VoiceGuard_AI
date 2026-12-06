# Problem 4 — AI Voice Agent Safety & Invariant Verification

Candidate Name: Vaaruni Sharma

Institution & Roll Identifier: VIT Bhopal University | 23BCE10624

GitHub Repository Link: https://github.com/vaaruni-12/VoiceGuard_AI

Target Commit Hash: 

## 1. Problem Definition
Autonomous voice agents may promise outcomes, leak secrets, ignore opt-outs or skip disclosures. Reviewing 100,000 calls/day by hand is impossible, so the prototype audits transcripts automatically, shows evidence, and routes uncertain cases to people. It audits synthetic transcripts only; it makes no financial decisions. 100,000/day is a target workload for experiments, not a claim.

## 2. Solution Approach with Use Case
Workflow: submit transcripts (API or dashboard) → validate → store → audit under the active policy version → review queue → human confirms, dismisses or escalates. Replay re-audits a stored call under another policy version and shows added, removed and changed findings. Trade-off: deterministic rules are explainable and reproducible but brittle; ambiguous cases return NEEDS_REVIEW instead of a guess. PASS means only that enabled checks found nothing.

## 3. User Interface Design
React/TypeScript dashboard: overview KPIs with a stated violation-rate denominator, call explorer with filters, call detail with highlighted evidence and audit/replay history, policy center (illustrative policies, parameters, scenarios, new versions), adversarial lab, performance lab, and a review queue with notes. Empty, error and loading states are handled; 9 real-browser tests cover them. Screenshots are in docs/screenshots.

## 4. System Architecture & Technical Approach
Starlette + Pydantic API, stdlib SQLite (FastAPI/SQLAlchemy were unavailable; see README). The audit engine is a pure function over a call and a policy version. Eight rule types are registered functions; policies are immutable data. Rules split text into clauses and track negation, questions, quotation and conditions, and are role-aware (customer words are never attributed to the agent). Every finding stores exact message indexes and character offsets; a database trigger rejects evidence that does not quote the transcript. Strength is an ordinal label, not a probability. Queue priority is a documented additive score, not a probability of harm.

## 5. Invariants, Concurrency & Edge Conditions
Invariants A–L are defined in docs/TESTING.md. Database-enforced: foreign keys, a partial unique index for one successful audit per call/policy/engine, an evidence-quote trigger, error-message CHECK, append-only triggers on history. Behavioural: batch isolation, malformed-input rejection, uncertainty. A verifier endpoint re-checks stored data and is tested to detect tampering. Concurrency test: 36 simultaneous submissions across 12 threads produced 1 call, 1 audit, 1 finding. Idempotency: same id and content returns "duplicate"; same id with different content returns 409. Tests: 139 pass, 0 fail, 0 skipped. Adversarial corpus: 28/28 required pass; 9 documented known-limitation cases still fail (e.g., paraphrased guarantees).

## 6. Empirical Benchmarks & Performance Metrics
Environment: 2 vCPU Xeon @2.3 GHz, Python 3.13.18, SQLite 3.53.1, shared VM, one run each. Synthetic data, seed 42, 4–20 messages/call.
- Engine only (in-process): about 1,500 calls/s; at 10,000 calls p50 0.65 ms, p95 1.16 ms, p99 1.36 ms.
- Validate + persist + audit (in-process): about 160–185 calls/s sequential; 346 calls/s with 4 threads.
- HTTP ingest + audit: 124 calls/s with 1 client, 194 with 4. Batch endpoint: 148 calls/s.
- 0 failures in every run. Full tables and caveats: docs/BENCHMARKS.md. Percentiles are omitted when samples are too few.
Baseline: the target averages 1.16 calls/s. These results do not establish production readiness.

## 7. Trade-Off Analysis & Scalability Limits
Measured bottleneck: database writes, not rules (about 10× slower than the engine). Threads do not speed up the engine (GIL), and 8 writers worsen tail latency (SQLite has one writer). At 10× load: PostgreSQL, queue-fed stateless workers, transactional batch inserts, metrics. These are proposals, not implemented. Also unimplemented: authentication, LLM adapter, CSV import, retention. Docker files exist but were not run (no daemon available); the npm lockfile is missing for lack of network.

