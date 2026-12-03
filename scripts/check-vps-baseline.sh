#!/usr/bin/env bash
# Read-only audit of an Ubuntu VPS against a small hardening baseline.
# Makes no changes. Run with sudo for full results:  sudo ./check-vps-baseline.sh

set -u
pass() { printf '  [ OK ] %s\n' "$1"; }
fail() { printf '  [FAIL] %s\n' "$1"; }
info() { printf '  [INFO] %s\n' "$1"; }

sshd_value() {
    # effective sshd setting (includes drop-in files)
    sshd -T 2>/dev/null | awk -v k="$1" 'tolower($1)==k {print $2; exit}'
}

echo "== SSH"
[ "$(sshd_value passwordauthentication)" = "no" ] && pass "Password authentication disabled" || fail "Password authentication is enabled"
[ "$(sshd_value permitrootlogin)" = "no" ] || [ "$(sshd_value permitrootlogin)" = "prohibit-password" ] \
    && pass "Root login restricted ($(sshd_value permitrootlogin))" || fail "Root login allowed with password"
[ "$(sshd_value pubkeyauthentication)" = "yes" ] && pass "Public-key authentication on" || fail "Public-key authentication off"

echo "== Firewall (UFW)"
if command -v ufw >/dev/null 2>&1; then
    if ufw status | grep -q "Status: active"; then
        pass "UFW active"
        ufw status verbose | grep -q "Default: deny (incoming)" && pass "Default incoming = deny" || fail "Default incoming is not deny"
    else
        fail "UFW installed but inactive"
    fi
else
    fail "UFW not installed"
fi

echo "== Listening ports (what is actually exposed)"
ss -tlnH 2>/dev/null | awk '{print $4}' | sort -u | while read -r addr; do
    case "$addr" in
        127.0.0.1:*|\[::1\]:*) info "local only: $addr" ;;
        *) info "PUBLIC: $addr" ;;
    esac
done

echo "== Docker published ports"
if command -v docker >/dev/null 2>&1; then
    docker ps --format '{{.Names}}\t{{.Ports}}' 2>/dev/null | while IFS=$'\t' read -r name ports; do
        if echo "$ports" | grep -q '0\.0\.0\.0:\|:::'; then
            fail "$name publishes on all interfaces: $ports (Docker bypasses UFW for published ports)"
        else
            pass "$name: ${ports:-no published ports}"
        fi
    done
else
    info "Docker not installed"
fi

echo "== Updates"
if [ -x /usr/lib/update-notifier/apt-check ]; then
    counts=$(/usr/lib/update-notifier/apt-check 2>&1)
    info "Pending updates (total;security): $counts"
fi
dpkg -l unattended-upgrades 2>/dev/null | grep -q '^ii' && pass "unattended-upgrades installed" || fail "unattended-upgrades not installed"
[ -f /var/run/reboot-required ] && fail "Reboot required" || pass "No reboot pending"

echo "== Done (no changes made)"
