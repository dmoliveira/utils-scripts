# Power User Workflows

## Tight delivery loop

```bash
tmux-delivery
watchexec -e py,sh,lua,md 'make verify'
lazygit
```

## Reliability gate

```bash
actionlint
gitleaks git --redact .
make doctor-full
trivy fs .
```

For a Git-aware directory overview, run `eza -la --git --icons=auto .`.

## Incident loop

```bash
tmux-incident
procs --sortd cpu
kubectl get pods -A
doggo github.com MX
```

## Continue marker

`CONTINUE_TAG: #continue-utils`
