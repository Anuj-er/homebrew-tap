<p align="center">
  <img src="assets/logo.svg" width="104" alt="Lidless coffee cup">
</p>

<h1 align="center">Lidless for Homebrew</h1>

Install [Lidless](https://github.com/Anuj-er/Lidless) on macOS with
Apple's Command Line Tools. You can install them with `xcode-select --install`.

```bash
brew tap anuj-er/tap
brew trust anuj-er/tap
brew install lidless
```

The trust command covers the whole tap. To trust only Lidless, use
`brew trust --formula anuj-er/tap/lidless` as the second command.

## First launch

Lidless needs two system-wide power commands. Run `id -un` to find your
account name. Edit the dedicated rule with `sudo visudo -f /etc/sudoers.d/lidless`.
Replace `YOUR_USERNAME` in the line below. If you previously allowed unrestricted
`pmset`, replace your old Lidless rule instead of adding a second one.

```sudoers
YOUR_USERNAME ALL=(root) NOPASSWD: /usr/bin/pmset -a disablesleep 0, /usr/bin/pmset -a disablesleep 1
```

Any process under that account can run these two commands without a password.
Validate the file with `sudo visudo -cf /etc/sudoers.d/lidless`, then open the app.

```bash
open "$(brew --prefix lidless)/Lidless.app"
```

## Maintenance

- Run `brew test lidless` to check the app icon and the installed launcher.
- Quit the app before `brew upgrade lidless` or `brew uninstall lidless`.
- Update [Formula/lidless.rb](Formula/lidless.rb) using the tagged
  source archive. Keep the version, URL, and SHA-256 together. The
  DMG has its own checksum.
- Keep [AppIcon.icns](assets/AppIcon.icns) in the tap for v2.0.0. Newer
  releases include the compiled icon in their source archive.
