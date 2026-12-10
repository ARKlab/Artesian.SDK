# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Security

- Update System.Text.Json to 10.0.16 to address [GHSA-jhxf-6qff-p2jg](https://github.com/advisories/GHSA-jhxf-6qff-p2jg).

## [8.0.0] - 2026-11-16

### Added

- `Zone.UNKNOWN` for GME public offers whose zone is not recognized.

### Changed

- **Breaking:** renamed `Market.GMP_ASTA` and `Market.GMP_Cont` to `Market.MGP_ASTA` and `Market.MGP_Cont` to match the GME market names. The ENUMs GMP_ASTA and GMP_Cont were typos, those markets don't exist.

### Security

- Require MessagePack 3.1.12 to pick up the fix for GHSA-qhrr-8q5h-9q3h.

### Fixed

- `UpdateDerivedConfigurationAsync` no longer blocks the calling thread while reading the market data registry.

## [7.7.5] - 2026-09-04

### Added

- `Market.GMP_ASTA`, `Market.GMP_Cont`, `Market.MI_Cont` and `Market.MGS` for GME public offers.
- `Status.DIS` for GME public offers.

[Unreleased]: https://github.com/ARKlab/Artesian.SDK/compare/v8.0.0...HEAD
[8.0.0]: https://github.com/ARKlab/Artesian.SDK/compare/v7.7.5...v8.0.0
[7.7.5]: https://github.com/ARKlab/Artesian.SDK/compare/v7.7.4...v7.7.5
