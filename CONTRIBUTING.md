# Contributing to PoshPVE

Thanks for contributing to PoshPVE.

## Scope of This Repository

This repository contains only the parent metadata module (`PoshPVE`) for the module suite.

This repo is responsible for:

- parent manifest metadata
- suite dependency declarations
- suite install/discovery commands
- suite-level documentation and governance

Child module implementation work belongs in separate repositories:

- `PoshPVE.Core`
- `PoshPVE.Storage`
- `PoshPVE.Networking`

## Before You Start

1. Open an issue for significant changes.
2. Keep PRs focused and reviewable.
3. Update code, tests, and docs together for behavior changes.

## Development Standards

- Keep the parent module thin and metadata-focused.
- Keep dependency declarations aligned across manifest, helper catalog, and docs.
- Use approved PowerShell verbs and object output for exported parent commands.
- Use `SupportsShouldProcess` for state-changing parent commands.

## Common Contribution Tasks

1. Add/update a child module dependency.
2. Update installation behavior in `Install-PoshPVEModuleSet`.
3. Update dependency reporting in `Get-PoshPVEModuleDependency`.
4. Update docs and tests for the same change.

## Testing Expectations

- Add/update Pester tests for behavior changes.
- Ensure dependency catalog behavior is covered by tests.

Run tests locally:

```powershell
./tests/Run-Tests.ps1
```

## Documentation Expectations

For externally visible changes:

- Update `README.md`.
- Update `REQUIREMENTS.md` if requirements changed.
- Update `docs/ARCHITECTURE.md` if module/repository boundaries changed.

## Pull Request Checklist

1. Scope is minimal and coherent.
2. Parent-module responsibilities are respected.
3. Tests are updated.
4. Docs are updated.
5. PR description includes motivation and tradeoffs.

## Code of Conduct

Be respectful, direct, and constructive in all project interactions.

## License

By contributing, you agree that your contributions are licensed under the project license in [`LICENSE`](LICENSE).
