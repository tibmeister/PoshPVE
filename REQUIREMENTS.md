# PoshPVE Requirements Baseline

This repository is the metadata parent module for the PoshPVE suite.

## Functional Requirements

1. `PoshPVE` must remain metadata-only.
2. `PoshPVE` must declare child module dependencies via `RequiredModules`.
3. `PoshPVE` must not implement functional Proxmox cmdlets.

## Child Module Dependencies

- `PoshPVE.Core`
- `PoshPVE.Storage`
- `PoshPVE.Networking`

## Documentation and Testing

1. Keep README/docs aligned with metadata-only role.
2. Validate required module declarations in tests.
3. Ensure no exported command surface is added to the parent module.
