# Sinty Plugins

> [!IMPORTANT]
> Report bugs and request features in the
> [Sinty Desktop tracker](https://github.com/singularityos-lab/singularity-desktop/issues/new/choose).

Plugins of the Sinty Desktop shell: tray icons, media controls, weather, a
workspace indicator, docks and more. The desktop comes with all of them built
in, so you do not have to install them.

Each shell plugin is a Foundation workspace member. Build a module from
the repository root with
`foundationc build-library caffeine --kind shared -o build/caffeine`. Install the shared library and the matching `.plugin`
file under `lib/singularity/plugins/<name>/`. The two media plugins share
the artwork loader in `playerart/`.

The previous Meson project and its Vala tests are in `legacy/`.

## Deprecated plugins

- `clipboard-history` is deprecated. The desktop now keeps the clipboard
  history itself: press Super+V, or open Settings, Clipboard, to search, pin
  and paste entries. The plugin is still built and loadable for now, but it is
  hidden from Settings, Plugins, and the desktop removes it from
  `enabled-plugins` once, turning on the built-in history for users who had it
  enabled. The plugin kept its entries in memory only, so there is no stored
  history or pinned item to carry over. It will be removed in a later release.

## App plugin catalog

Apps such as Edit load their own plugins, separate from the shell plugins above. The Store reads `index.json` from this repository and shows, for every app you have installed, the plugins written for it. Turning a plugin on or off happens in Settings, under Plugins.

### How the catalog works

- `index.json` lists every plugin with the app it extends, its version and one bundle per architecture.
- `index.json.sig` is an Ed25519 signature of `index.json`. The Store refuses the whole catalog when the signature does not match the key it ships with.
- Each bundle entry carries a SHA-256 checksum. The Store refuses a download whose checksum differs from the catalog.
- Bundles are `.tar.gz` archives with the plugin's `.plugin` file and its module at the top level. The Store unpacks them into `~/.local/share/singularity/app-plugins/<app>/<plugin>/`.

### Writing a plugin

The apps are written in Foundation on the sit toolkit, and a plugin has to use the same ones. The Store has none to offer for now: the plugin API of Edit is not published yet, so a plugin cannot be built outside its repository. Edit includes four plugins, for Git, a terminal, coding agents and an HTML preview.

An entry of `index.json` names the toolkit its plugin is written for with `"toolkit": "sit"`. The Store hides entries without it, which are written for the apps of before December 2026.

## Requirements

- Foundation 1.7.1
- [sit](https://github.com/singularityos-lab/sit) and [libsinty](https://github.com/singularityos-lab/libsinty), which Foundation downloads by itself

## License

GPL-3.0-only - see [LICENSE](LICENSE).

## Use of Generative AI

Maintainers may use generative AI tools as assistants while working on singularity-plugins. Non-trivial assisted commits disclose the tool, model, and scope of the work.

AI tools may assist with code comments, documentation, repetitive code, and issue triage. Maintainers make project decisions and review every assisted change before it is merged.

Use these trailers for non-trivial assisted commits:

```plain
Assisted-by: <tool>:<model-version>
AI-Scope: <what the tool generated and the prompt or a short prompt summary>
```

Single-line completions, renames, and formatting changes do not need trailers.

Coding agents must also follow [AGENTS.md](AGENTS.md) before changing files,
creating commits, or opening pull requests.
