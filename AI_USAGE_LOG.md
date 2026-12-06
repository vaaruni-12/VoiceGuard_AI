# AI Assistance Log

This log records AI assistance used during development. Update it to reflect all tools and prompts actually used by the team.

| Task | AI assistance | Human verification / outcome |
|---|---|---|
| Windows startup debugging | Helped interpret `ModuleNotFoundError: No module named 'resource'` in `src/voiceguard/benchmark/runner.py`. | The traceback showed the import path; a guarded import and unavailable-memory fallback were proposed. Verify by rerunning the app, tests, and benchmark. |
| PowerShell npm execution | Suggested `npm.cmd install` when PowerShell blocked `npm.ps1` under the local execution policy. | Terminal reported `Done in 79ms`; confirm the frontend dependencies and lockfile in the repository. |
| Documentation | Drafted README and submission narrative from visible dashboard details, command snippets, and traceback. | Review all paths, test claims, architecture descriptions, and benchmark numbers against the final repository and actual outputs. |

## Example of a flawed assumption and correction

**Flawed assumption:** The benchmark module could import `resource` on Windows.

**Evidence:** Startup failed with `ModuleNotFoundError: No module named 'resource'` while importing `src/voiceguard/benchmark/runner.py`.

**Correction proposed:** Make the import optional and return `null`/`None` for peak RSS when the module is unavailable. This preserves the benchmark's other measurements without fabricating a memory number.

**Verification status:** Mark this as verified only after the modified file is saved and the application, tests, and benchmark have been rerun successfully.
