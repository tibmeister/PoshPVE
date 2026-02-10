# PoshPVE Architecture

## Repository Role

This repository contains only the metadata parent module `PoshPVE`.

- No functional cmdlet implementation belongs here.
- Child modules provide all domain behavior.

## Child Modules

- `PoshPVE.Core`
- `PoshPVE.Storage`
- `PoshPVE.Networking`

## Source Layout

- `src/PoshPVE/PoshPVE.psd1` metadata manifest
- `src/PoshPVE/PoshPVE.psm1` intentionally empty

## Validation

Tests validate:

1. Required child modules are declared.
2. Parent module exports no functions.
