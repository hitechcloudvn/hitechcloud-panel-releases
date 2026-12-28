#!/bin/sh
# HiTechCloud Panel installer.
#
#   bash <(curl -fsSL https://get.panel.hitechcloud.vn) [options]
#   bash <(curl -fsSL https://raw.githubusercontent.com/hitechcloudvn/hitechcloud-panel-releases/main/install.sh) [options]
#
# Downloads hitechcloudcli for this machine's architecture from the newest
# cli-v* release of github.com/hitechcloudvn/hitechcloud-panel-releases (or
# the one named by HITECHCLOUD_VERSION / --version), verifies it, and hands
# over to `hitechcloudcli server-install` with the same arguments
# (--help lists them, --dry-run shows what would be done). Everything is
# downloaded from GitHub; the panel itself then installs the panel-v<version>
# release of the same version from the same repository.
#
# Which release is newest: https://get.panel.hitechcloud.vn/cli-version, a
# static file this repository's Pages workflow writes from the release list
# (cli-v* only, never a draft or a prerelease), so an install does not spend
# GitHub's 60 anonymous API calls an hour. The API is the fallback.
#
# Verification, before anything runs:
#   1. SHA256SUMS.asc must be a good GPG signature by the HiTechCloud Release
#      Signing key 9A8B5A338EF9F1E58AD25368B005666BC054D302 (embedded below)
#      when gpg is installed; without gpg, SHA256SUMS.sig must be a good
#      Ed25519 signature by the release key (checked with openssl).
#   2. The downloaded binary must match SHA256SUMS.
# A release that does not verify is not run and nothing is installed.
set -eu

REPO="hitechcloudvn/hitechcloud-panel-releases"
GPG_FPR="9A8B5A338EF9F1E58AD25368B005666BC054D302"

die() { echo "$*" >&2; [ -n "${dir:-}" ] && rm -rf "$dir"; exit 1; }

[ "$(id -u)" = 0 ] || die "Run as root: sudo bash install.sh"
[ -n "${HITECHCLOUD_INSTALLER:-}" ] && exec "$HITECHCLOUD_INSTALLER" --direct server-install "$@"
command -v curl >/dev/null 2>&1 || die "curl is needed. Install it (dnf/apt-get install curl) and run this again."

version="${HITECHCLOUD_VERSION:-}" prev=""
for a in "$@"; do
    case "$prev" in --version) version="$a" ;; esac
    case "$a" in --version=*) version="${a#--version=}" ;; esac
    prev="$a"
done

case "$(uname -m)" in
    x86_64|amd64) arch=amd64 ;;
    aarch64|arm64) arch=arm64 ;;
    *) die "Unsupported architecture: $(uname -m). HiTechCloud Panel ships amd64 and arm64 builds." ;;
esac

fetch() { curl -fsSL --proto '=https' --tlsv1.2 --retry 3 --connect-timeout 20 "$@"; }

is_version() { printf '%s' "$1" | grep -Eqx '[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?'; }
version="${version#v}"
if [ -z "$version" ] || [ "$version" = latest ]; then
    version=$(fetch "https://get.panel.hitechcloud.vn/cli-version" 2>/dev/null | tr -d '[:space:]') || version=""
    if ! is_version "$version"; then
        # The newest plain cli-vX.Y.Z tag, compared as a version.
        version=$(fetch "https://api.github.com/repos/$REPO/releases?per_page=100" 2>/dev/null |
            tr ',' '\n' | sed -n 's/.*"tag_name": *"cli-v\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)".*/\1/p' |
            sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1) || version=""
    fi
    is_version "$version" || die "No hitechcloudcli release found in github.com/$REPO/releases yet. Check https://panel.hitechcloud.vn/docs/ or try again later."
fi
is_version "$version" || die "Not a version: $version"
tag="cli-v$version"

dir=$(mktemp -d)
base="https://github.com/$REPO/releases/download/$tag"
asset="hitechcloudcli-linux-$arch"
echo "Downloading $asset from release $tag"
fetch "$base/$asset" -o "$dir/hitechcloudcli" || die "Could not download $base/$asset - check this machine's DNS and outbound HTTPS."
fetch "$base/SHA256SUMS" -o "$dir/SHA256SUMS" || die "Could not download SHA256SUMS of $tag. A release without checksums is not installed."
fetch "$base/SHA256SUMS.asc" -o "$dir/SHA256SUMS.asc" 2>/dev/null || rm -f "$dir/SHA256SUMS.asc"
fetch "$base/SHA256SUMS.sig" -o "$dir/SHA256SUMS.sig" 2>/dev/null || rm -f "$dir/SHA256SUMS.sig"

# 1. signature over SHA256SUMS
signed=""
if command -v gpg >/dev/null 2>&1; then
    [ -f "$dir/SHA256SUMS.asc" ] || die "Release $tag has no SHA256SUMS.asc, so its checksums cannot be trusted. Nothing was installed."
    mkdir -m 700 "$dir/gnupg"
    cat > "$dir/release-key.asc" <<'KEY'
-----BEGIN PGP PUBLIC KEY BLOCK-----

mQINBGsxAuIBEADsKaOycqsHXJcbSgmd8cQgzvk0HRfZOZPkBO7+mHry3jvKKDS4
8OmbP5PRL1GCwOPxbipozK5WVTuEM3qz3maL7VnZ9KIJSxvkwUEFJiQXNWdJvfCo
dnloSNzLOLgzTvSs77IKMdsUVFY48Gz+3UkubrDXbV0RfLxmlVlpP+jZB49eIAju
ilZrXngzd1AtgPSHX8Knw4F0KE6R515cU/y4LmoJGw+gKE43zb5OVExVHy1YR6P7
RtQBrWmZ0zHsIbhOBAyH5C2QCEWxMuD9A3d+nud3TlcP4Y0FEjnIwlvtfP2421uO
oa/nzHRHgSaxcGc6hZfH98/ALfgMBeiV75wYwKBk/felkErXOaIDNuy0u05VyyvN
1XBoQbiDe6lquxTlRLdTvqILImBxCdyMcZvQFQsivHC5GmEy16+d1L8f3uVJKWli
XNTFI/yXE4SDRBOmq9aC5+sLzBJFqPNF8jvEzBWLMAUkuPxy/E7pr9i6vpu+YPWX
X1yAx3Z8TI1cKdKeeO1Z9iz7TcNPbA+gAyVfIbFymlR+mTM+6cFr2y881I2yOVJF
ZiXWaO3VLMzaeebCdPzLwy3aowP4K7A5DhSHpxLkLaoCoas8x17GXN1bVSI/CpR7
oEP/qzaAvsDPBRR42K12Bd2quRZDV/fiumpoQTq6VKTcXW3D7hfo2Jq2EQARAQAB
tDRIaVRlY2hDbG91ZCBSZWxlYXNlIFNpZ25pbmcgPHJlbGVhc2VAaGl0ZWNoY2xv
dWQudm4+iQJXBBMBCABBFiEEmotaM4758eWK0lNosAVma8BU0wIFAmsxAuICGwMF
CQlmAYAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQsAVma8BU0wKiNBAA
jH5tnI1mLO7i6oTtb6LxN7qJZeoWl/55uMLOtCX4hiWqu/St412ZcNXxSYLPkwSy
V5CCpbbtXgyIkTKfg+QD5QaKQl8adgRfcW9X/CqMenP/fo9QiDC1RD597a356/Ab
MbFZyGjjMHvQP2NKIEijXbgBeKN/VNBHKao3QLnpzA18kdkZa9titPAkFbdbJtDg
dMAgykxA6GvJLGZQZstKSkXYZ5kubIsILMByrt3/0uzuvRUEKbbLwfQ4IRn2kT41
RzeqQX4HpmLO3GkQf3wyXQE+H7L5LihmoqmuaL7DfqkTPrZEQAIoF4KGU1q4rM8R
A9jM6RCdZ09O9NYOoMFuogS/Rw9C+RtiawHNu/KMMt15fnYu6vLLSgH1sThDCUCf
cYkly5LFT7c/nZ8mfA7VDVTJOrfsVbbKxjiVKHBnU9tYHuVQ2hNqVSrUCMAmHBbL
8rFMK6Iuwjg4PxGAIGvMAuD9O31uWngJvNvD5iLNLOX9JxC6//mP3M7JtJjhHbjZ
HWV8wAC4/8GjxIfS+/7/m65oIpP03vWKmqQo1bfuhoGQZ5oT+6j6Be00Oq0jeA47
8zHuQYjIBryrVrnYT7jq8HIybhkIxRqP4fkNHM1uTI/+LhgHF7OiujrMJgK56ZmS
fajbRRC4p15zY3TydvpP0LJ7Hg/DxB1h7SD4SW5If+E=
=ziJr
-----END PGP PUBLIC KEY BLOCK-----
KEY
    GNUPGHOME="$dir/gnupg" gpg --batch --quiet --import "$dir/release-key.asc" 2>/dev/null || die "Could not load the release signing key into gpg."
    if GNUPGHOME="$dir/gnupg" gpg --batch --status-fd 1 --verify "$dir/SHA256SUMS.asc" "$dir/SHA256SUMS" 2>/dev/null | grep -q "^\[GNUPG:\] VALIDSIG $GPG_FPR "; then
        signed="gpg $GPG_FPR"
    else
        die "SHA256SUMS.asc of $tag is not a good signature by $GPG_FPR. The download cannot be trusted. Nothing was installed."
    fi
elif [ -f "$dir/SHA256SUMS.sig" ] && command -v openssl >/dev/null 2>&1; then
    # SHA256SUMS.sig: one line "htc-ed25519-sig <key id> <base64 signature>", Ed25519 over SHA256SUMS
    release_key_id=a75d0fef44427f5c
    cat > "$dir/release.pem" <<'PEM'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAZJvh+ci/Y0o1dsYBACmkbsOkpayaDDOAD21F2Wh3VZI=
-----END PUBLIC KEY-----
PEM
    read -r sig_kind sig_id sig_b64 sig_extra < "$dir/SHA256SUMS.sig" || true
    if [ "${sig_kind:-}" = htc-ed25519-sig ] && [ "${sig_id:-}" = "$release_key_id" ] && [ -n "${sig_b64:-}" ] && [ -z "${sig_extra:-}" ] &&
       printf '%s' "$sig_b64" | openssl base64 -d -A > "$dir/SHA256SUMS.sig.bin" 2>/dev/null &&
       [ "$(wc -c < "$dir/SHA256SUMS.sig.bin" | tr -d ' ')" = 64 ] &&
       openssl pkeyutl -verify -pubin -inkey "$dir/release.pem" -rawin -in "$dir/SHA256SUMS" -sigfile "$dir/SHA256SUMS.sig.bin" >/dev/null 2>&1; then
        signed="ed25519 $release_key_id"
    else
        die "SHA256SUMS.sig of $tag does not verify against the release key $release_key_id. Nothing was installed."
    fi
else
    die "Install gpg (dnf/apt-get install gnupg) so the release signature can be checked, then run this again. Nothing was installed."
fi

# 2. the binary against SHA256SUMS
want=$(awk -v f="$asset" '{ n=$2; sub(/^\*/, "", n); if (n == f) { print $1; exit } }' "$dir/SHA256SUMS")
[ -n "$want" ] || die "SHA256SUMS of $tag has no line for $asset. Nothing was installed."
if command -v sha256sum >/dev/null 2>&1; then
    have=$(sha256sum "$dir/hitechcloudcli" | awk '{print $1}')
else
    have=$(openssl dgst -sha256 -r "$dir/hitechcloudcli" | awk '{print $1}')
fi
[ "$have" = "$want" ] || die "$asset does not match SHA256SUMS of $tag (got $have). Nothing was installed."

echo "Verified $asset ($tag): SHA256SUMS signed by $signed, checksum OK."
chmod 0755 "$dir/hitechcloudcli"
# The panel release of the same version as the installer just verified.
HITECHCLOUD_VERSION="$version" exec "$dir/hitechcloudcli" --direct server-install "$@"
