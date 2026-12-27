set -eu
test "$(uname -sm)" = 'Linux x86_64'
test ! -e Formula
test ! -e Casks
archive=wax-canary-0.1.0-linux-x64.tar.gz
payload=$(cd "$1" && pwd -P)
cd "$payload"
sha256sum -c SHA256SUMS
digest=$(sha256sum "$archive" | cut -d ' ' -f 1)
cd - >/dev/null
tap=$(brew --repository uinaf/wax-canary)
test "$(git -C "$tap" rev-parse HEAD)" = "$GITHUB_SHA"
mkdir "$tap/Formula"
sed -e "s|ARCHIVE_URL|file://$payload/$archive|" -e "s/ARCHIVE_SHA256/$digest/" \
  trial/wax-canary.rb.in > "$tap/Formula/wax-canary.rb"
formula=uinaf/wax-canary/wax-canary
brew trust --formula "$formula"
brew install "$formula"
brew test "$formula"
cmp "$payload/wax-canary" "$(brew --prefix "$formula")/bin/wax-canary"
printf 'Local Linux install matched %s\n' "$digest"
