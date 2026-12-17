# LintCut

**LintCut** is an offline-first Android utility built with Kotlin and Jetpack Compose (Material 3) that deterministically strips leaked LLM grounding citations, HTML/XML tags, debug tool JSON payloads, and broken Markdown formatting from pasted AI output.

## Privacy Guarantee

- **Zero network permissions:** `AndroidManifest.xml` declares no `INTERNET` or network state permissions.
- **Ephemeral workspace:** Pasted raw text and cleaned output live strictly in memory inside `SanitizeViewModel` and are never written to Room, DataStore, caches, or logs.
- **Local-only persistence:** Only user preferences (DataStore) and custom regex rules (Room SQLite) are stored locally on-device, with optional user-initiated JSON export/import via Android's Storage Access Framework.

## Clipboard & Keyboard Workflow

1. **Fast Paste:** Tap **Fast Paste** to read plain text from the system clipboard and sanitize it immediately on a background compute dispatcher.
2. **Manual Paste Fallback:** If Android denies clipboard read access, LintCut automatically focuses the raw input field in **Split** view so you can paste directly via the keyboard or context menu.
3. **Inspect & Copy:** Switch between **Split** (stacked on compact phones, side-by-side on medium/expanded tablets), **Clean**, and **Diff** views, then tap **Copy Clean** to copy the result back to the clipboard.
4. **Custom Rules:** Add local regex cleaners from the **Rules** tab with `Next`/`Done` keyboard navigation, IME-safe sheet scrolling, and built-in ReDoS safety validation.

## Build Instructions

### Prerequisites
- JDK 17
- Android SDK (compileSdk 36, targetSdk 36, minSdk 24)

### Debug & Test Commands
```bash
# Run unit & Robolectric tests
./gradlew testDebugUnitTest

# Run Android Lint
./gradlew lint

# Build debug APK
./gradlew assembleDebug
```

### Release Build (R8 Minified & Shrunk)
```bash
# Optional environment variables for release signing
export KEYSTORE_PATH=/path/to/release.jks
export KEYSTORE_PASSWORD=your_keystore_password
export KEY_ALIAS=your_key_alias
export KEY_PASSWORD=your_key_password

# Build release APK & Play App Bundle
./gradlew assembleRelease bundleRelease \
  -PversionCode=1 \
  -PversionName=1.0.0
```
