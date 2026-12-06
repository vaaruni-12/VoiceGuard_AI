# VoiceGuard AI

**Explainable safety auditing for autonomous voice agents**

VoiceGuard AI is a local prototype for auditing voice-agent call transcripts against configurable safety policies. It ingests call records, evaluates them, stores audit results, and presents findings for review through a browser dashboard and API.

> **Scope note:** This repository is a prototype evaluated on synthetic/demo calls. It is not a certification that a voice agent is safe, and it should not be used as the sole control for real customer calls.

## Features

- Dashboard with call ingestion/audit counts, potential violations, high/critical findings, review queue, audit failures, violation rate, and median engine latency.
- Call explorer for inspecting individual calls and their findings.
- Review queue for prioritising calls that need human attention.
- Policy center for viewing/managing audit policies.
- Adversarial lab for exploring risky scenarios.
- Performance lab for running workload benchmarks.
- API documentation at `/docs`.
- Synthetic sample calls seeded locally for demonstration.

## Requirements

- Python 3.14 is what the current development environment used; if a dependency does not support it, use a supported Python version such as 3.12 or 3.13.
- Node.js and npm are needed only if you need to rebuild the frontend.
- Windows PowerShell, macOS, or Linux.

## Run on Windows PowerShell

Run these commands from the repository root (`voiceguard-ai`).

```powershell
# Create a virtual environment (skip if .venv already exists)
python -m venv .venv

# Install runtime dependencies
.\.venv\Scripts\python.exe -m pip install -r requirements.txt

# Start the server
$env:PYTHONPATH="src"; .\.venv\Scripts\python.exe -m voiceguard.main
```

Then open:

- Dashboard: http://127.0.0.1:8000/
- API documentation: http://127.0.0.1:8000/docs

Keep the terminal running while using the dashboard. Press `Ctrl+C` in that terminal to stop the server.

### macOS / Linux

```bash
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
PYTHONPATH=src python -m voiceguard.main
```

## Frontend dependencies

The frontend folder has its own `package.json`. To install dependencies, use:

```powershell
cd frontend
npm.cmd install
```

Use `npm.cmd` in PowerShell if the `npm.ps1` script is blocked by the machine's execution policy. The app may serve an already-built frontend; only rebuild the frontend if the repository includes a build script and the submission needs it. Check available scripts with `npm.cmd run`.

## Tests

If `requirements-dev.txt` exists, install its dependencies:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
```

Run the Python test suite from the repository root:

```powershell
$env:PYTHONPATH="src"; .\.venv\Scripts\python.exe -m pytest -q
```

If pytest is missing and there is no development requirements file, install it in the virtual environment:

```powershell
.\.venv\Scripts\python.exe -m pip install pytest
```

Browser tests may require Playwright and its Chromium browser. Follow the repository's test instructions if those tests are present.

## Run the audit engine / benchmark

From the repository root, the documented commands are:

```powershell
$env:PYTHONPATH="src"; .\.venv\Scripts\python.exe -m voiceguard.audit_engine
.\.venv\Scripts\python.exe scripts/run_benchmark.py --quick
```

The audit-engine command runs the sample audit without starting the web server. The benchmark command runs a quick workload measurement. Record the actual output and environment; do not present the dashboard's demo metrics as a benchmark result unless you have independently verified how they were produced.

## Architecture (high level)

- `src/voiceguard/api/`: HTTP routes, validation, response shaping, and dashboard serving.
- `src/voiceguard/audit_engine/`: deterministic transcript audit logic.
- `src/voiceguard/invariant_engine/`: invariant verification.
- `src/voiceguard/policy_engine/`: policy-related logic.
- `src/voiceguard/benchmark/`: synthetic workload generation and performance measurement.
- `src/voiceguard/database.py` and related service modules: persistence and query operations.
- `tests/`: automated tests, if included in the repository.
- `frontend/`: frontend source and package metadata.

This overview is based on the visible project structure and runtime trace; verify paths and commands against the final checked-in files before submission.

## Safety and limitations

- A policy flag is an indication for investigation, not a legal conclusion.
- Synthetic data does not establish performance or accuracy on production calls.
- Deterministic rules can miss nuanced violations and can also flag harmless phrasing.
- Human review is needed for ambiguous or high-impact findings.
- The prototype is local/single-user and should not be exposed publicly without authentication, access controls, privacy protections, and security review.

## Reproducibility checklist

- [ ] Run the server from a clean virtual environment.
- [ ] Run the automated tests and preserve their actual output.
- [ ] Run the quick benchmark and preserve its actual output.
- [ ] Check `requirements.txt` and frontend lockfile are committed and pinned appropriately.
- [ ] Confirm `README.md`, `SUBMISSION.md`, source, tests, and sample data are committed.
- [ ] Push the final version to a public or reviewer-accessible GitHub repository.
- [ ] Record the exact final Git commit SHA before the deadline.
