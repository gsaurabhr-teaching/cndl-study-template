# Course repository template

The contents of this folder (not the folder itself) go at the root of a course repository.

- `.devcontainer/`: the codespace, with Copilot's telemetry pointed at the extension.
- `.github/hooks/`: every Copilot prompt is reported to the extension, which can block it.
- `.cndl/config.json`: the repository's profile (`lab` or `logger`).

## Checking Copilot capture in a codespace

No backend is needed. The extension then only checks capture.

1. In this repository run `pnpm --filter cndl-study package`, which makes `apps/extension/cndl-study.vsix`.
2. Copy this folder's contents into a private test repository, put the VSIX at `.devcontainer/cndl-study.vsix`, and push.
3. Create a codespace with a **student** Copilot account. When it has attached, reload the window once.
4. Check that Output > CNDL Study says it is listening on port 4318.
5. In Ask mode, then Agent mode, send a short prompt each. Then send one containing `CNDL-BLOCK`: it must be blocked.
6. Wait four minutes, then read `.study/capture-check.jsonl`. Each prompt and reply should be there with a model name.
   A line with `"captureGap": true` means the hook saw a prompt that the telemetry never delivered.

Do not commit that file anywhere shared: it holds what you typed.
