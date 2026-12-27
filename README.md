# Wax canary tap

Install [wax-canary](https://github.com/uinaf/wax-canary) on Apple silicon, Linux x86-64 or Linux arm64:

```sh
brew tap uinaf/wax-canary
brew trust --formula uinaf/wax-canary/wax-canary
brew install uinaf/wax-canary/wax-canary
brew test uinaf/wax-canary/wax-canary
wax-canary --version
wax-canary --version --json
```

The [Linux rehearsal](.github/workflows/verify.yml) builds a pinned CLI revision, checks the archive and installs it through a temporary local copy of this tap. The fixture uses a local file URL and never enters the public formula directory.

The [installation check](trial/release.sh) compares the installed executable with the immutable release asset. On macOS it also checks the signing identity and notarization.

For an update, create `wax-review` at the current main commit. Dispatch
[Update canary formula](.github/workflows/formula.yml) from main with the
latest stable version without `v`. Inspect the signed branch before opening
a PR. A rerun only verifies the existing review commit. If the first run
stopped before pushing, confirm the branch still points to main and start
a new dispatch.
After merge, dispatch the same version to verify signed history without a write.
