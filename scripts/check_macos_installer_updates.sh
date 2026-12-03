#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
installer="${repo_root}/install_my_programs_mac"
zsh_template="${repo_root}/run_commands/my_zshrc"

if ! grep -Fq 'run_cmd brew upgrade --greedy' "${installer}"; then
  echo "macOS installer must upgrade installed Homebrew casks as well as formulae"
  exit 1
fi

for formula in actionlint gitleaks eza; do
  if ! grep -Fq "install_optional_brew_formula ${formula}" "${installer}"; then
    echo "macOS installer must install the ${formula} developer CLI"
    exit 1
  fi
done

if ! grep -Fq 'backup_copy "./run_commands/my_starship.toml" "$HOME/.config/starship.toml"' "${installer}"; then
  echo "macOS installer must sync the documented Starship template"
  exit 1
fi

if ! grep -Fq 'run_cmd "$HOME/.local/bin/codex_apply_config"' "${installer}"; then
  echo "Codex config application must go through the dry-run-aware command wrapper"
  exit 1
fi

if ! grep -Fq 'PNPM_HOME' "${zsh_template}" || ! grep -Fq '$HOME/Library/pnpm/bin' "${zsh_template}"; then
  echo "Zsh template must add pnpm global binaries to PATH"
  exit 1
fi

tmp_home="$(mktemp -d "${TMPDIR:-/tmp}/utils-scripts-installer-check.XXXXXX")"
mkdir -p "${tmp_home}/.local/bin"
cat >"${tmp_home}/.local/bin/codex_apply_config" <<EOF
#!/usr/bin/env sh
: > "${tmp_home}/.local/bin/codex-applied"
EOF
chmod +x "${tmp_home}/.local/bin/codex_apply_config"

cleanup() {
  rm -f "${tmp_home}/.local/bin/codex_apply_config" "${tmp_home}/.local/bin/codex-applied"
  rmdir "${tmp_home}/.local/bin" "${tmp_home}/.local" "${tmp_home}" 2>/dev/null || true
}
trap cleanup EXIT

HOME="${tmp_home}" "${installer}" --dry-run >/dev/null

if [[ -e "${tmp_home}/.local/bin/codex-applied" ]]; then
  echo "macOS installer dry-run unexpectedly applied the Codex config"
  exit 1
fi

echo "macOS installer update and dry-run checks passed"
