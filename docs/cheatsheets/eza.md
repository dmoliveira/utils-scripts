# 🧭 eza Cheatsheet

`eza` is a modern, maintained alternative to `ls` for interactive directory browsing. It adds readable metadata, Git status, optional icons and hyperlinks, and tree layouts.

## 🚀 Start

```bash
eza -la --git --icons=auto .
```

## ✨ Core listings

```bash
eza .
eza -la .
eza --long --git .
eza --group-directories-first .
```

- `-l` / `--long` shows extended file metadata.
- `-a` includes hidden files such as `.gitignore`.
- `--git` shows Git status for tracked and ignored entries.
- `--group-directories-first` keeps folders together at the top.

## ✨ Tree views

```bash
eza --tree --level=2 .
eza --tree --level=3 --git-ignore .
```

Use `--level` to keep a large directory tree readable and `--git-ignore` to omit paths listed in `.gitignore`.

## ✨ Optional shell aliases

`eza` does not change the system `ls` command. These sample aliases always list the current directory; use `eza` directly when you want to pass a different path. Add aliases only to your interactive shell:

```bash
alias ll='eza -la --git .'
alias lt='eza --tree --level=2 .'
```

Keep scripts on standard commands unless they explicitly require `eza`; its flags and output are not a complete replacement for every `ls` implementation.

## 🧯 Troubleshooting

### 🔹 Icons look like boxes

Use a font with the needed glyphs, or turn icons off with `--icons=never`.

### 🔹 Git status is missing

Run `eza --git .` from inside a Git working tree and confirm the file is tracked or ignored by Git.
