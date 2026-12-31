# 3.4 API and integration design

Leave machine-generated contracts to the project tooling. Document observed errors and integration decisions below.

## Essential - create or update during sync

- **API Error Catalog** - `02-development/03-design/api-contracts/api-errors.md`  
  Record observed codes, causes and recovery actions.

## Recommended - ask before creating

- **API Versioning Policy** - `02-development/03-design/api-contracts/versioning.md`  
  Explain compatibility and deprecation across API versions.
- **Developer Integration Guide** - `02-development/03-design/api-contracts/developer-guide.md`  
  Help integrators complete their first request.

## Conditional - ask only when the condition applies

- **Interface Control Document (ICD)** - `02-development/03-design/api-contracts/interface-control.md`  
  Offer when two owners need a shared interface agreement.
- **External Integration Specification** - `02-development/03-design/api-contracts/external-integrations.md`  
  Offer when the system exchanges data with an external provider.
