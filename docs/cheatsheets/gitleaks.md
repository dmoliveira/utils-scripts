# 🧭 gitleaks Cheatsheet

Find likely credentials and other secrets in Git history, staged changes, or working-tree files.

## 🚀 Start

```bash
gitleaks git --redact .
```

This scans the repository's Git history. `--redact` masks detected secret values in the report.

## ✨ Choose a scan

```bash
# Scan repository history
gitleaks git --redact .

# Check the current diff before committing
gitleaks git --pre-commit --redact

# Check staged changes
gitleaks git --staged --redact

# Scan files without Git history
gitleaks dir --redact path/to/files
```

Gitleaks exits non-zero when it finds a match, making it useful as a local gate or in CI.

## ✨ Review findings safely

1. Treat a confirmed credential as compromised: revoke or rotate it promptly.
2. Remove it from the current files and follow your repository's history-cleanup process if it was committed.
3. Use a narrow `.gitleaks.toml` allowlist only for reviewed, non-secret test data.

Do not paste unredacted findings into tickets, chat, or logs. A scan is a useful detector, not proof that a repository contains no secrets.

## 🧯 Troubleshooting

### 🔹 Existing test data creates a finding

Verify that the value is genuinely non-sensitive before adding a narrowly scoped allowlist. Avoid broad path or rule exclusions that could hide real credentials.

### 🔹 Need to limit a history scan

Use `gitleaks git --help` to choose Git log options with `--log-opts`; keep the full-history scan for release or incident review.
