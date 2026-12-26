<p align="center">
  <img src="assets/logo.svg" width="152" alt="Lidless coffee cup">
</p>

<h1 align="center">Lidless for Homebrew</h1>

Install [Lidless](https://github.com/Anuj-er/Lidless) on macOS with
Apple's Command Line Tools. You can install them with `xcode-select --install`.

```bash
brew tap anuj-er/tap
brew trust anuj-er/tap
brew install lidless
open "$(brew --prefix lidless)/Lidless.app"
```

The trust command covers the whole tap. To trust only Lidless, use
`brew trust --formula anuj-er/tap/lidless` as the second command.

## First launch

Lidless handles sleep access in the app. No Terminal commands are needed for
this step. Choose **Set Up Sleep Access** and approve the macOS administrator
prompt. If access is already configured, Lidless skips this step. If you
choose **Not Now**, you can try again from the menu-bar cup.

Open **Settings → Help & Privacy** in Lidless to read the guide offline.
For security issues, [report a vulnerability privately](https://github.com/Anuj-er/Lidless/security/advisories/new).

Prefer to install without Terminal too? Download the
[Lidless DMG](https://github.com/Anuj-er/Lidless/releases/latest) and drag
Lidless to Applications.

Other apps running under your account can also use this permission to change
system sleep. [Review or remove sleep access](https://github.com/Anuj-er/Lidless/blob/main/docs/SECURITY.md#permission-boundary).

[Privacy policy](https://github.com/Anuj-er/Lidless/blob/main/docs/PRIVACY.md) ·
[Terms of use](https://github.com/Anuj-er/Lidless/blob/main/docs/TERMS.md) ·
[Support](https://github.com/Anuj-er/Lidless/blob/main/docs/SUPPORT.md) ·
[MIT license](https://github.com/Anuj-er/Lidless/blob/main/LICENSE)

## Maintenance

- Run `brew test lidless` to check the app icon and the installed launcher.
- Quit the app before `brew upgrade lidless` or `brew uninstall lidless`.
- Update [Formula/lidless.rb](Formula/lidless.rb) using the tagged
  source archive. Keep the version, URL, and SHA-256 together. The
  DMG has its own checksum.
