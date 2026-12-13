---
layout: default
title: utils-scripts · Terminal setup and command reference
---

<!-- markdownlint-disable MD033 -->
<section class="terminal-intro">
  <small>utils-scripts / macOS + Linux</small>
  <h1>Set up your terminal.</h1>
  <p>Choose an installer, check your workstation and find the commands you need for everyday work.</p>
  <a class="start" href="{{ '/getting-started.html' | relative_url }}">Setup guide →</a>
  <a href="{{ '/cheatsheets/' | relative_url }}">Cheatsheets</a>
</section>

[Supported platforms](https://github.com/dmoliveira/utils-scripts#supported-platforms) ·
[Source](https://github.com/dmoliveira/utils-scripts) ·
[GPL-2.0](https://github.com/dmoliveira/utils-scripts/blob/master/LICENSE)

## Start in 60 seconds

<div class="installer">
  <label for="system" hidden>Platform</label>
  <select id="system" hidden>
    <option value="mac">macOS</option>
    <option value="debian">Debian / Ubuntu</option>
    <option value="unix">Other Unix</option>
  </select>
  <button type="button" hidden aria-live="polite">Copy commands</button>
  <pre><code>git clone https://github.com/dmoliveira/utils-scripts.git
cd utils-scripts
make install-mac
make verify
exec zsh</code></pre>
</div>
<noscript>For Debian or Ubuntu, use <code>make install-debian</code> instead of the Mac command. For other Unix systems, use <code>make install-unix</code>.</noscript>
<script type="module">
  const panel = document.querySelector('.installer');
  const platform = panel.querySelector('select');
  const snippet = panel.querySelector('code');
  const copy = panel.querySelector('button');
  const template = snippet.textContent;
  let reset;
  function update() {
    clearTimeout(reset);
    snippet.textContent = template.replace('install-mac', `install-${platform.value}`);
    copy.textContent = 'Copy commands';
  }
  platform.addEventListener('change', update);
  window.addEventListener('pageshow', update);
  platform.hidden = panel.querySelector('label').hidden = false;
  copy.hidden = !navigator.clipboard;
  copy.addEventListener('click', async () => {
    const commands = snippet.textContent;
    clearTimeout(reset);
    try {
      await navigator.clipboard.writeText(commands);
      if (commands !== snippet.textContent) return;
      copy.textContent = 'Copied';
    } catch {
      if (commands !== snippet.textContent) return;
      copy.textContent = 'Select text to copy';
    }
    reset = setTimeout(() => { copy.textContent = 'Copy commands'; }, 2400);
  });
</script>

Like the toolkit? [Donate here](https://buy.stripe.com/8x200i8bSgVe3Vl3g8bfO00) or share it with your team.

## Pick your path

<div class="paths" markdown="1">
<section markdown="1">

### First setup

- [Getting Started](getting-started.md)
- [Top 10 New User Commands](top-10-new-user-commands.md)
- [Troubleshooting](troubleshooting.md)
- [Support and Donate](support.md)

</section>
<section markdown="1">

### Daily work

- [Power User Workflows](power-user.md)
- [Cheatsheets Index](cheatsheets/index.md)
- [Terminal Playbook](https://github.com/dmoliveira/utils-scripts/blob/master/TERMINAL_PLAYBOOK.md)
- [Top 10 Power User Commands](top-10-power-user-commands.md)

</section>
<section markdown="1">

### Releases

- [Release Flow](release-flow.md)
- [Workflow Matrix](workflow-matrix.md)
- [Top 10 Release Maintainer Commands](top-10-release-maintainer-commands.md)
- [Donation Impact](donation-impact.md)

</section>
</div>
<!-- markdownlint-enable MD033 -->

## Operator map

![Terminal workflow: bootstrap, verify and ship](assets/hero-gpt-image-1.svg)

- **Install:** `install_my_programs_mac`, `install_my_programs_debian`, `install_my_programs_unix`
- **Verify:** `verify_post_install_unix`, `doctor_post_install_unix`, `verify_linux_edge_cases`
- **Operate:** `run_commands/` templates + `TERMINAL_PLAYBOOK.md`
- **Maintain:** CI workflows, tag-based releases, docs publishing

## Quick command deck

```bash
make help
make verify
make tmux-self-heal
make doctor
make ci-quick
make docs-browse
make release-precheck
make release-docs-check
make workflow-inventory-check
make core-commands-check
make docs-assets-check
make cheatsheet-index-check
make quick-cards-check
make top10-cards-check
make golden-path-guards-check
make ci-quick-guards-check
make wiki-sidebar-check
make docs-hub-check
```

For the full guard list, see [Release Flow](release-flow.md) and [Workflow Matrix](workflow-matrix.md).

## Continue keyword

Use `CONTINUE_TAG: #continue-utils` for follow-up work in release notes and issue threads.

## Wiki mirror

Wiki source lives in `wiki/` and syncs via `.github/workflows/wiki-sync.yml`.
