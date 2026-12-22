# kirklin/homebrew-tap

Homebrew tap for [Kirk Lin](https://github.com/kirklin)'s apps and fonts.

## Install

```bash
brew install --cask kirklin/tap/magpie
brew install --cask kirklin/tap/paralog
brew install --cask kirklin/tap/worldclock
brew install --cask kirklin/tap/font-kirk-mono
```

Using the fully-qualified `user/tap/cask` name trusts just this cask, so it
works out of the box — no extra steps.

<details>
<summary>Prefer the short name?</summary>

Homebrew 6.0+ requires trusting non-official taps before loading them by short
name, so add a `brew trust` step:

```bash
brew tap kirklin/tap
brew trust --cask kirklin/tap/magpie   # or `brew trust kirklin/tap` for the whole tap
brew install --cask magpie
```

</details>

## Available casks

| Cask | Description |
| --- | --- |
| [`magpie`](./Casks/magpie.rb) | Fast, modern clipboard manager built with Tauri, React, and Rust — [source](https://github.com/kirklin/magpie) |
| [`paralog`](./Casks/paralog.rb) | Fast Git client for the desktop — [source](https://github.com/kirklin/paralog) |
| [`worldclock`](./Casks/worldclock.rb) | Menu bar clock for working across time zones, for Apple silicon — [source](https://github.com/kirklin/worldclock) |
| [`font-kirk-mono`](./Casks/font-kirk-mono.rb) | Monospaced typeface for code, with ligatures — [source](https://github.com/kirklin/kirk-mono) |

> The apps are ad-hoc signed but not yet Apple-notarized. The casks strip the
> quarantine flag on install, so a plain `brew install --cask` works. If macOS
> still reports an app as "damaged", run
> `xattr -dr com.apple.quarantine "/Applications/<name>.app"`.
