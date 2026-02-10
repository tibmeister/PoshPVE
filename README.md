# PoshPVE

Metadata parent module for the PoshPVE suite, modeled after VMware PowerCLI distribution.

## Role

`PoshPVE` is intentionally metadata-only.

- It declares module dependencies.
- It exports no cmdlets or functions.
- Functional commands live in child modules.

## Child Modules

- `PoshPVE.Core`
- `PoshPVE.Storage`
- `PoshPVE.Networking`

## Usage

Install/import child modules directly, or install `PoshPVE` as a dependency wrapper.

## Development

```powershell
./tests/Run-Tests.ps1
```

## Governance

- [CONTRIBUTING.md](CONTRIBUTING.md)
- [REQUIREMENTS.md](REQUIREMENTS.md)
- [AGENTS.md](AGENTS.md)
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
