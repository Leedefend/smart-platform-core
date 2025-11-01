# Smart Platform Core

> Contract-driven core for multi-industry intelligent project management.
> This repository provides:
> - Contract 2.0 core specification
> - App Config Engine
> - Smart Core (intent dispatcher and page assembler)
> - Standard APIs (/api/intent, /api/contract/get, etc.)

## Structure Overview
- smart_core/          Core kernel (controllers, services, dispatcher, registry)
- app_config_engine/   Config engine (contract merge, versioning, menu/view config)
- contract_spec/       Contract specifications and examples
- adapters/            Compatibility layer (Odoo 17 / 18)
- docs/                Documentation (MkDocs)
- tests/               Unit and integration tests
- packaging/           Packaging and distribution
- scripts/             Maintenance and utility scripts

Initialized by init_core_structure.ps1 at 2025-11-02 00:09:41
