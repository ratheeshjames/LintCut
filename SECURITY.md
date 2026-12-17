# Security Policy

## Architectural Guarantees

### Zero Network Permissions
LintCut is strictly offline-first. `app/src/main/AndroidManifest.xml` does not request `android.permission.INTERNET` or any network connectivity permissions, ensuring all text processing happens exclusively on the local device.

### Ephemeral Memory Model
- Raw pasted text (`rawInput`) and sanitization results (`lastResult`) are held solely in memory during the active workspace session.
- Pasted content is never persisted to Room, DataStore, files, or system logs.
- Clearing the workspace or closing the application discards all transient text immediately.

### Regex Safety & Local Backups
- User-authored regex patterns are checked by `RegexSafetyValidator` to reject empty patterns, invalid syntax, oversized patterns (> 2,000 chars), and catastrophic backtracking (ReDoS) constructs before execution or persistence.
- Sanitization input enforces a 500,000-character upper bound.
- Preferences and custom rules can be exported/imported locally as schema `v1.0` JSON files through the Android Storage Access Framework (`CreateDocument` / `OpenDocument`), with schema version and regex safety validation applied on import.

## Reporting a Vulnerability

If you discover a security issue—such as a regex denial-of-service bypass, unintended data persistence, or build/supply-chain concern—please report it privately:

1. Open a private **GitHub Security Advisory** in this repository, or email **ratheeshjames01@gmail.com** with a clear description and minimal reproduction steps.
2. Please avoid disclosing exploit details publicly until a fix and release build have been published.
3. Initial triage and response are targeted within 72 hours.
