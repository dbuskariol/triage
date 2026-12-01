# Releasing Triage

Triage ships outside the Mac App Store as a universal (`arm64` + `x86_64`), hardened, Developer ID-signed and notarized app. Sparkle 2 verifies both the signed `appcast.xml` and EdDSA-signed update archive before extraction.

CI and release signing, notarization, DMG packaging, Sparkle appcast generation, and GitHub Release publication are handled by the shared reusable workflows in [`dbuskariol/macos-release-kit`](https://github.com/dbuskariol/macos-release-kit).

## Pre-release verification

Before cutting a release:

1. Update `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` in `project.yml` (for both `Triage` and `TriageCopilotXPC`) and regenerate `Triage.xcodeproj` with `make generate`.
2. Update `Documentation/RELEASE_NOTES.md`.
3. Run the local verification gate:

```sh
make verify
```

## Cutting a release

Commit the version bump and release notes on `main`, wait for CI to pass, then tag and push:

```sh
git tag v<MARKETING_VERSION>
git push origin v<MARKETING_VERSION>
```

Pushing a `v*` tag triggers `.github/workflows/release.yml`, which calls `dbuskariol/macos-release-kit/.github/workflows/release-macos.yml@main`. The workflow:

- Imports the Developer ID certificate into an ephemeral keychain.
- Builds and archives a signed universal Release `.app` with Hardened Runtime and secure timestamp.
- Notarizes and staples both the `.app` and compressed `.dmg` via `notarytool`.
- Packages the Sparkle 2 `.zip` update archive and signs `appcast.xml`.
- Writes `SHA256SUMS` and `release.json`, uploads dSYMs and notarization logs as workflow artifacts, and publishes the GitHub Release.
- Destroys all temporary signing and notarization credentials.

## Required GitHub secrets (`release` environment)

Configure these secrets in the protected `release` GitHub Actions environment:

- `DEVELOPER_ID_P12_BASE64`
- `DEVELOPER_ID_P12_PASSWORD`
- `APPLE_DEVELOPMENT_TEAM`
- `APP_STORE_CONNECT_KEY_P8_BASE64`
- `APP_STORE_CONNECT_KEY_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `SPARKLE_PRIVATE_KEY_BASE64`

Never commit signing keys, certificates, notarization credentials, or Sparkle private keys.
