# AGENTS.md

Instructions for coding agents working in this repository.

## Purpose

Keep agent-generated changes aligned with the parent-module architecture and project governance.

## Instruction Priority

When guidance conflicts, follow this order:

1. Direct user request
2. `AGENTS.md`
3. `REQUIREMENTS.md` (or any `*requirements*.md`)
4. `CONTRIBUTING.md`
5. `README.md`
6. Existing code patterns

Always report conflicts and which source was followed.

## Repository Role

This repository is only for the parent metadata module:

- Module: `PoshPVE`
- Responsibility: suite metadata, dependency declaration, suite install/discovery commands

Do not implement child domain functionality in this repo.

Child modules belong in separate repositories:

- `PoshPVE.Core`
- `PoshPVE.Storage`
- `PoshPVE.Networking`

## Hard Requirements

- Keep `src/PoshPVE/PoshPVE.psd1` `RequiredModules` aligned with dependency helper catalog.
- Keep exported commands focused on suite orchestration (`Get-PoshPVEModuleDependency`, `Install-PoshPVEModuleSet`).
- Use approved Verb-Noun command names.
- Return pipeline-friendly objects.
- Use `SupportsShouldProcess` for install/update operations.
- Update tests and docs for behavior or dependency changes.

## Required File Checks Before Major Edits

1. `REQUIREMENTS.md`
2. `CONTRIBUTING.md`
3. `README.md`
4. `docs/ARCHITECTURE.md`

## Implementation Rules

- Public commands in `src/PoshPVE/Public/`.
- Private helpers in `src/PoshPVE/Private/`.
- Keep parent module thin; avoid domain cmdlet logic.
- Prefer minimal, focused diffs.

## Validation Rules

Before finishing:

1. Run applicable tests (or state why not run).
2. Verify manifest `RequiredModules` and helper catalog consistency.
3. Verify docs reflect dependency/module boundary changes.
4. Summarize changes, rationale, and follow-up work.

## Safety

- Do not silently break dependency declarations.
- Do not ignore conflicting instructions.
- Keep changes transparent and reviewable.
