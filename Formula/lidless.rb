class Lidless < Formula
  desc "Tiny menu-bar app that keeps your Mac awake with the lid closed"
  homepage "https://github.com/Anuj-er/Lidless"
  url "https://github.com/Anuj-er/Lidless/archive/refs/tags/v2.0.0.tar.gz"
  version "2.0.0"
  sha256 "c971f1dca51d50853db36635d5c19cb222c125bbc87a0dcac60459add1a0e020"
  license "MIT"
  revision 1

  depends_on :macos

  def install
    ohai "☕ Lidless v#{version}", "    Your Mac ordered a double espresso. Compiling it now."
    system "swiftc", "-O", "main.swift", "-o", "Lidless"

    ohai "Checking for signs of drowsiness..."
    system "./Lidless", "--self-test"

    bundle = prefix/"Lidless.app"
    app = bundle/"Contents"
    (app/"MacOS").mkpath
    (app/"MacOS").install "Lidless"
    # v2.0.0 shipped the README SVG but no compiled app icon.
    icon = buildpath/"assets/AppIcon.icns"
    icon = (tap&.path || path.dirname.parent)/"assets/AppIcon.icns" if version.to_s == "2.0.0" && !icon.file?
    (app/"Resources").mkpath
    cp icon, app/"Resources/AppIcon.icns"
    (app/"Info.plist").write <<~PLIST
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleName</key><string>Lidless</string>
        <key>CFBundleIdentifier</key><string>com.anuj.lidless</string>
        <key>CFBundleVersion</key><string>#{version}</string>
        <key>CFBundleShortVersionString</key><string>#{version}</string>
        <key>CFBundleExecutable</key><string>Lidless</string>
        <key>CFBundlePackageType</key><string>APPL</string>
        <key>CFBundleIconFile</key><string>AppIcon.icns</string>
        <key>LSUIElement</key><true/>
        <key>LSMinimumSystemVersion</key><string>13.0</string>
      </dict>
      </plist>
    PLIST
    system "/usr/bin/plutil", "-lint", app/"Info.plist"
    system "/usr/bin/codesign", "--force", "--sign", "-", "--timestamp=none", bundle
    system "/usr/bin/codesign", "--verify", "--strict", bundle
    bin.mkpath
    launcher = bin/"lidless"
    launcher.write <<~SH
      #!/bin/bash
      exec "#{prefix}/Lidless.app/Contents/MacOS/Lidless" "$@"
    SH
    launcher.chmod 0755
  end

  def caveats
    <<~EOS
      ☕ Lidless v#{version}
      You get the nap. Your Mac gets the night shift.

      One-time setup
      Allow only these two sleep commands for your account.
      Run id -un to find your account name, then edit the dedicated file with
        sudo visudo -f /etc/sudoers.d/lidless
      Replace YOUR_USERNAME in this single line with that account name.
        YOUR_USERNAME ALL=(root) NOPASSWD: /usr/bin/pmset -a disablesleep 0, /usr/bin/pmset -a disablesleep 1
      Check the file with
        sudo visudo -cf /etc/sudoers.d/lidless

      Launch Lidless and look for the cup in your menu bar.
        open "#{opt_prefix}/Lidless.app"
    EOS
  end

  test do
    assert_path_exists prefix/"Lidless.app/Contents/Resources/AppIcon.icns"
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Lidless.app"
    system bin/"lidless", "--self-test"
  end
end
