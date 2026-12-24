#!/bin/sh
# Builds dist/blooder-linux-x86_64.tar.gz, as root on Debian 12 so it runs on older systems too.
# .github/workflows/release.yml runs it. To try it: podman run --rm -v "$PWD:/w:Z" -w /w debian:12 sh tools/package-linux.sh
set -eu

blood_version=$(sed -n 's/^ *toolchain: "\(.*\)"/\1/p' package.blood)
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq --no-install-recommends ca-certificates curl git libc6-dev libgcc-12-dev clang-16 lld-16 >/dev/null

curl -fsSL "https://github.com/anomalyco/blood/raw/v$blood_version/tools/install/install.sh" -o /tmp/install.sh
sh /tmp/install.sh --version "$blood_version"
export PATH="$HOME/.blood/bin:/usr/lib/llvm-16/bin:$PATH"
# Any 64-bit x86 processor, not only those with AVX2.
export BLOOD_CPU=generic
# Blood links with compact relocations, which need glibc 2.36. Ubuntu 22.04 has 2.35.
cat > /usr/local/bin/blooder-cc <<'EOF'
#!/bin/sh
for arg do
    shift
    [ "$arg" = "-Wl,-z,pack-relative-relocs" ] && arg="-Wl,-z,nopack-relative-relocs"
    set -- "$@" "$arg"
done
exec clang "$@"
EOF
chmod +x /usr/local/bin/blooder-cc
export BLOOD_CC=/usr/local/bin/blooder-cc

blood pkg fetch
blood check
blood test

name=blooder-linux-x86_64
rm -rf dist
mkdir -p "dist/$name/licenses/blood"
blood build -o "dist/$name/blooder"
cp README.md LICENSE "dist/$name/"
# Parts of Blood end up inside the program.
toolchain="$HOME/.blood/toolchains/v$blood_version"
cp "$toolchain/LICENSE" "$toolchain/THIRD-PARTY-NOTICES.md" "$toolchain/UNICODE-LICENSE.txt" "dist/$name/licenses/blood/"

tar -C dist --owner=0 --group=0 -czf "dist/$name.tar.gz" "$name"
(cd dist && sha256sum "$name.tar.gz" > SHA256SUMS.txt)
