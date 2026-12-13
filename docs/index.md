---
layout: default
title: utils-scripts · Terminal setup and command reference
---

<!-- markdownlint-disable MD033 -->
<div class="setup-desk">
  <section class="terminal-intro">
    <small>utils-scripts / macOS + Linux</small>
    <h1>Set up your terminal.</h1>
    <p>Get Zsh, tmux and Neovim working together with one set of scripts.</p>
    <div class="intro-links">
      <a class="start" href="{{ '/getting-started.html' | relative_url }}">Setup guide →</a>
      <a class="find-guide" href="#pick-your-path">
        <svg aria-hidden="true" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round">
          <circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/>
        </svg>
        Find a guide
      </a>
    </div>
  </section>
  <section class="installer" aria-labelledby="start-in-60-seconds">
    <div class="install-options">
      <h2 id="start-in-60-seconds">Start in 60 seconds</h2>
      <p>Pick a <a href="https://github.com/dmoliveira/utils-scripts#supported-platforms">supported platform</a>, then run this in your terminal.</p>
      <div class="platform">
        <label for="system" hidden>Platform</label>
        <select id="system" hidden>
          <option value="mac">macOS</option>
          <option value="debian">Debian / Ubuntu</option>
          <option value="unix">Other Unix</option>
        </select>
      </div>
      <noscript>For Debian or Ubuntu, use <code>make install-debian</code> instead of the Mac command. For other Unix systems, use <code>make install-unix</code>.</noscript>
    </div>
    <div class="install-terminal">
      <div class="terminal-bar">
        <span>Terminal</span>
        <button type="button" hidden aria-live="polite">Copy commands</button>
      </div>
      <pre><code><span>git clone https://github.com/<wbr />dmoliveira/utils-scripts.git</span>
<span>cd utils-scripts</span>
<span class="install-command">make install-mac</span>
<span>make verify</span>
<span>exec zsh</span></code></pre>
    </div>
  </section>
</div>
<script type="module">
  const panel = document.querySelector('.installer');
  const platform = panel.querySelector('select');
  const snippet = panel.querySelector('code');
  const install = snippet.querySelector('.install-command');
  const copy = panel.querySelector('button');
  let reset;
  function update() {
    clearTimeout(reset);
    install.textContent = `make install-${platform.value}`;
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

<section class="guide-finder" aria-labelledby="pick-your-path" markdown="1">
<div class="finder-bar">
  <h2 id="pick-your-path">Pick your path</h2>
  <span id="guide-count" role="status"></span>
  <div class="guide-filter" role="search" aria-label="Guides" hidden>
    <svg aria-hidden="true" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round">
      <circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/>
    </svg>
    <input type="search" id="guide-search" aria-label="Search guides by task or command" placeholder="Search guides: install, tmux, CI…" aria-controls="guide-list" aria-describedby="guide-keys" autocomplete="off" spellcheck="false" />
    <span id="guide-keys">Results update as you type. Press Enter to focus the first match or Escape to clear.</span>
    <button type="button" id="guide-clear" aria-label="Clear search" hidden>Clear</button>
  </div>
</div>
<p id="guide-empty" hidden>No matching guides. Try a task like “install” or a command like “make verify”.</p>
<div class="paths" id="guide-list" markdown="1">
<section markdown="1">
<div class="path-title">
  <h3 id="first-setup">First setup</h3>
  <svg aria-hidden="true" viewBox="0 0 88 64" fill="none" stroke="#183b43" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <ellipse cx="45" cy="57" rx="39" ry="4" fill="#b1dcd1" stroke="none"/>
    <path d="M25 48v-7h39v7" fill="#78958a"/>
    <rect x="15" y="6" width="58" height="38" rx="5" fill="#ffe1a8"/>
    <rect x="20" y="11" width="38" height="28" rx="4" fill="#14424a"/>
    <path d="m28 19 7 6-7 6m11 0h9" stroke="#72f5c9" stroke-width="3"/>
    <path d="M63 20h5m-5 5h5m-5 5h5"/>
    <path d="M17 48h54l6 9H11z" fill="#fff3d5"/>
    <path d="M23 52h3m5 0h2m5 0h13m5 0h2m5 0h2"/>
  </svg>
</div>

- [Getting Started](getting-started.md){: data-tasks="installer installation macos linux debian ubuntu unix shell zsh tmux neovim nvim make verify verification doctor dry run hooks"}
- [Top 10 New User Commands](top-10-new-user-commands.md){: data-tasks="make install macos linux debian ubuntu unix verify doctor hooks rollback help"}
- [Troubleshooting](troubleshooting.md){: data-tasks="fix errors repair undo rollback make doctor verify linux tmux ssh clipboard ghostty hooks secrets"}
- [Support and Donate](support.md){: data-tasks="donation contribute issues feedback stripe"}

</section>
<section markdown="1">
<div class="path-title">
  <h3 id="daily-work">Daily work</h3>
  <svg aria-hidden="true" viewBox="0 0 88 64" fill="none" stroke="#183b43" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <ellipse cx="45" cy="57" rx="39" ry="4" fill="#badbe9" stroke="none"/>
    <rect x="26" y="6" width="50" height="37" rx="4" fill="#aed9ed"/>
    <path d="M26 16h50M32 11h1m4 0h1"/>
    <rect x="10" y="19" width="50" height="37" rx="4" fill="#fff7e7"/>
    <path d="M10 29h50M16 24h1m4 0h1m-3 11 5 5-5 5m10-1h9"/>
    <path d="M65 20 44 42h12l-6 17 23-25H60z" fill="#ffbd58"/>
  </svg>
</div>

- [Power User Workflows](power-user.md){: data-tasks="tmux layouts make verify doctor incident hyperfine benchmark watch macos desktop extras"}
- [Cheatsheets Index](cheatsheets/index.md){: data-tasks="cheat sheets shortcuts reference tmux zsh nvim neovim ghostty zellij starship rectangle make btop git lazygit glow watchexec hyperfine parallel atuin direnv zoxide fd rg jq bat dust dua procs gh kubectl k9s trivy xh doggo uv br cli"}
- [Terminal Playbook](https://github.com/dmoliveira/utils-scripts/blob/master/TERMINAL_PLAYBOOK.md){: data-tasks="shell tmux layouts monitoring performance git incident triage dns"}
- [Top 10 Power User Commands](top-10-power-user-commands.md){: data-tasks="tmux incident watchexec make verify doctor full wiki security hyperfine benchmark pre commit"}

</section>
<section markdown="1">
<div class="path-title">
  <h3 id="releases">Releases</h3>
  <svg aria-hidden="true" viewBox="0 0 88 64" fill="none" stroke="#183b43" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
    <ellipse cx="44" cy="57" rx="38" ry="4" fill="#f3d391" stroke="none"/>
    <path d="m14 27 30-13 30 13v18L44 58 14 45z" fill="#ffca7a"/>
    <path d="M44 40v18l30-13V27z" fill="#eaa24f"/>
    <path d="M14 27 44 14l30 13-30 13z" fill="#ffe6b6"/>
    <path d="m40 29 3-9h-6L52 5l14 15h-7v10" fill="#77ddbe"/>
    <path d="M23 39l11 5m-11 0 6 3M18 8v10m-5-5h10m51 0v6m-3-3h6"/>
  </svg>
</div>

- [Release Flow](release-flow.md){: data-tasks="publish ship tags git github notes template make precheck ci quick doctor checks"}
- [Workflow Matrix](workflow-matrix.md){: data-tasks="make verify doctor rollback install tmux incident security checks ci wiki docs tags publish"}
- [Top 10 Release Maintainer Commands](top-10-release-maintainer-commands.md){: data-tasks="git tags github make precheck ci quick wiki docs checks publish"}
- [Donation Impact](donation-impact.md){: data-tasks="support donate contribute funding maintenance"}

</section>
</div>
</section>
<script type="module">
  const finder = document.querySelector('.guide-finder');
  const search = finder.querySelector('#guide-search');
  const clear = finder.querySelector('#guide-clear');
  const count = finder.querySelector('#guide-count');
  const empty = finder.querySelector('#guide-empty');
  const groups = finder.querySelectorAll('.paths section');
  const keywords = text => text.toLowerCase().split(/[-_/\s]+/).filter(Boolean);
  const guides = Array.from(finder.querySelectorAll('.paths a'), link => {
    const group = link.closest('section').querySelector('h3').textContent;
    return {
      row: link.closest('li'),
      terms: keywords(`${group} ${link.textContent} ${link.dataset.tasks}`)
    };
  });

  function filterGuides() {
    const words = keywords(search.value);
    let matches = 0;
    for (const guide of guides) {
      guide.row.hidden = !words.every(word => guide.terms.some(term => term.startsWith(word)));
      if (!guide.row.hidden) matches++;
    }
    for (const group of groups) group.hidden = !group.querySelector('li:not([hidden])');
    count.textContent = matches === 1 ? '1 guide' : `${matches} guides`;
    empty.hidden = matches !== 0;
    clear.hidden = !search.value;
  }
  function clearSearch() {
    search.value = '';
    filterGuides();
    search.focus();
  }
  search.addEventListener('input', filterGuides);
  clear.addEventListener('click', clearSearch);
  finder.addEventListener('keydown', event => {
    if (event.isComposing || event.altKey || event.ctrlKey || event.metaKey) return;
    if (event.key === 'Escape' && search.value) {
      event.preventDefault();
      clearSearch();
    } else if (event.target === search && ['Enter', 'ArrowDown'].includes(event.key)) {
      event.preventDefault();
      finder.querySelector('li:not([hidden]) a')?.focus();
    }
  });
  window.addEventListener('pageshow', filterGuides);
  filterGuides();
  finder.querySelector('.guide-filter').hidden = false;
  document.querySelector('.find-guide').hash = search.id;
</script>

<div class="project-links">
  <a href="{{ '/cheatsheets/' | relative_url }}">Cheatsheets</a>
  <a href="https://github.com/dmoliveira/utils-scripts">Source</a>
  <a href="https://github.com/dmoliveira/utils-scripts/blob/master/LICENSE">GPL-2.0</a>
  <a href="https://buy.stripe.com/8x200i8bSgVe3Vl3g8bfO00">Donate here</a>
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
