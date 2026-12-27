# Wax canary tap

This tap is reserved for [wax-canary](https://github.com/uinaf/wax-canary). No formula is published yet.

The [Linux rehearsal](.github/workflows/verify.yml) builds a pinned CLI revision, checks the archive and installs it through a temporary local copy of this tap. The fixture uses a local file URL and never enters the public formula directory.

The [release plan](https://github.com/uinaf/wax/issues/40) tracks the signed update, immutable archive and macOS installation separately.
