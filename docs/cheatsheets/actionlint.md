# 🧭 actionlint Cheatsheet

Check GitHub Actions workflow syntax, expressions, action inputs, and common mistakes before pushing.

## 🚀 Start

```bash
actionlint
```

With no file arguments, `actionlint` finds and checks workflow files under `.github/workflows/`.

## ✨ Core commands

```bash
actionlint
actionlint .github/workflows/smoke-checks.yml
actionlint -oneline .github/workflows/*.yml
```

- Pass file paths to check specific workflows.
- `-oneline` prints one line per diagnostic, which is convenient in CI logs.
- `-color` forces colored output in terminals that support it.

## ✨ Pre-PR workflow

```bash
actionlint
pre-commit run --all-files
make ci-quick
```

The macOS installer includes `actionlint` and `shellcheck`; actionlint can use ShellCheck to inspect shell commands in workflow `run:` blocks.

## 🧯 Troubleshooting

### 🔹 Workflow file is not being checked

Pass its path explicitly:

```bash
actionlint .github/workflows/my-workflow.yml
```

### 🔹 Shell errors appear in workflow diagnostics

Install or update ShellCheck, then rerun `actionlint`. The workflow's shell commands are checked separately from YAML syntax.
