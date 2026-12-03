# 🧭 Terminal Playbook

This playbook turns the installed CLI stack into friendly, practical workflows for day-to-day engineering leadership, so teams can move faster with less friction.

## 🚀 Quick Start

1. Open your terminal and load the repo template shell config (`run_commands/my_zshrc`).
2. Run `leader-pack-help` to see the helper shortcuts.
3. Start with one of the tmux layouts:
   - `tmux-research`
   - `tmux-delivery`
   - `tmux-incident`

Tool-specific cheatsheets (pick one and get productive in minutes):
- `docs/cheatsheets/tmux.md`
- `docs/cheatsheets/zsh.md`
- `docs/cheatsheets/nvim.md`
- `docs/cheatsheets/starship.md`
- `docs/cheatsheets/lazygit.md`
- `docs/cheatsheets/btop.md`
- `docs/cheatsheets/hyperfine.md`
- `docs/cheatsheets/procs.md`
- `docs/cheatsheets/xh.md`
- `docs/cheatsheets/doggo.md`
- `docs/cheatsheets/actionlint.md`
- `docs/cheatsheets/gitleaks.md`
- `docs/cheatsheets/eza.md`
- `docs/cheatsheets/trivy.md`
- `docs/cheatsheets/kubectl.md`
- `docs/cheatsheets/k9s.md`
- `docs/cheatsheets/watchexec.md`
- `docs/cheatsheets/direnv.md`
- `docs/cheatsheets/atuin.md`
- `docs/cheatsheets/dua.md`
- `docs/cheatsheets/dust.md`
- `docs/cheatsheets/gh.md`
- `docs/cheatsheets/zoxide.md`
- `docs/cheatsheets/fd.md`
- `docs/cheatsheets/rg.md`
- `docs/cheatsheets/jq.md`
- `docs/cheatsheets/bat.md`
- `docs/cheatsheets/br.md`
- `docs/cheatsheets/uv.md`
- `docs/cheatsheets/make.md`
- `docs/cheatsheets/zellij.md`
- `docs/cheatsheets/ghostty.md`

## 🧰 Tool Guide

### 📈 Monitoring and system health

- `btop`: unified CPU, memory, process, network, and disk view.
  - `btop`
- `btm` (bottom): alternative monitor with compact table-heavy UI.
  - `btm`
- `asitop` (Apple Silicon when available): SoC power and thermal metrics.
  - `asitop`
- `procs`: fast process filter for troubleshooting spikes.
  - `procs --sortd cpu`
  - `procs python`

### 🚢 Git and delivery

- `lazygit`: interactive staging/review/commit flow.
  - `lazygit`
- `watchexec`: rerun checks while files change.
  - `watchexec -e py,sh,lua,md 'make verify'`
- `actionlint`: check GitHub Actions workflow syntax, expressions, and common mistakes.
  - `actionlint`
- `gitleaks`: scan Git history or pending changes for likely secrets; redact findings in terminal output.
  - `gitleaks git --redact .`
  - `gitleaks git --pre-commit --redact`
- `trivy`: quick security scan for repo or container image.
  - `trivy fs .`
  - `trivy image python:3.12`

### 📂 File listings

- `eza`: interactive `ls` alternative with Git status, extended metadata, icons, and tree views.
  - `eza -la --git --icons=auto .`
  - `eza --tree --level=2 --git-ignore .`

### ⚡ Performance and size analysis

- `hyperfine`: benchmark command alternatives with repeatable timing.
  - `hyperfine --warmup 1 'python script.py' 'uv run python script.py'`
- `dua`: interactive disk usage explorer.
  - `dua i`
- `dust`: quick top-heavy folder summary.
  - `dust -d 3`

### 🌐 API, DNS, and platform operations

- `xh`: readable HTTP client for API checks.
  - `xh GET https://api.github.com/repos/dmoliveira/utils-scripts`
- `doggo`: DNS inspection for incident/debug sessions.
  - `doggo openai.com A`
  - `doggo github.com MX`
- `kubectl`: Kubernetes CLI control plane.
  - `kubectl get pods -A`
- `k9s`: Kubernetes TUI for fast triage.
  - `k9s`
- `zellij`: optional terminal workspace manager.
  - `zellij`

## 🎯 Scenario Playbooks

### 🔍 Scenario 1: Performance regression in training pipeline

1. Start `tmux-research`.
2. In benchmark window, compare new and old commands:
   - `hyperfine --warmup 1 'python train_old.py' 'python train_new.py'`
3. In monitor window, track resource bottlenecks with `btop`.
4. In git window, isolate and review deltas with `lazygit`.

### 🛡️ Scenario 2: Release hardening before merge

1. Start `tmux-delivery`.
2. Keep `watchexec` running `make verify` on changes.
3. Run `actionlint` to validate workflow changes.
4. Run `gitleaks git --redact .` and `trivy fs .` before final push.
5. Use `lazygit` to stage clean commits and verify diff scope.

### 🚨 Scenario 3: Production incident triage

1. Start `tmux-incident`.
2. Monitor machine pressure (`btop`) and process outliers (`procs --sortd cpu`).
3. Switch to `k9s` for cluster/pod status, then confirm via `kubectl`.
4. Use `doggo` to validate DNS when services look unreachable.

## 🌱 Suggested Team Habits

- Keep one named tmux session per project stream (research, delivery, incident).
- Run `gitleaks git --redact .` and `trivy fs .` before opening a PR to catch likely secrets and common security issues.
- Run `actionlint` when adding or changing GitHub Actions workflows.
- Use `hyperfine` for any performance claim in reviews.
- Use `dua i` weekly to avoid disk growth surprises on data projects.
