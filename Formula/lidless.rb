class Lidless < Formula
  desc "Tiny menu-bar app that keeps your Mac awake with the lid closed"
  homepage "https://github.com/Anuj-er/Lidless"
  url "https://github.com/Anuj-er/Lidless/archive/refs/tags/v2.1.1.tar.gz"
  version "2.1.1"
  sha256 "5a8aea0a3e67648e1e8999086d13866bfd88d3483f63626d90c7d96db6e2ec50"
  license "MIT"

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
    (app/"Resources").install "assets/AppIcon.icns"
    (app/"Resources").install "LICENSE" => "LICENSE.txt"
    system "/usr/bin/python3", "scripts/make-guide.py", app/"Resources/Lidless.html"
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

      Open Lidless
        open "#{opt_prefix}/Lidless.app"

      No Terminal commands are needed for sleep access. If prompted, choose
      Set Up Sleep Access and approve the macOS administrator prompt.
      If you choose Not Now, you can finish from the cup in the menu bar.
      Open Settings → Help & Privacy for the offline guide.
    EOS
  end

  test do
    assert_path_exists prefix/"Lidless.app/Contents/Resources/AppIcon.icns"
    assert_path_exists prefix/"Lidless.app/Contents/Resources/LICENSE.txt"
    guide = (prefix/"Lidless.app/Contents/Resources/Lidless.html").read
    %w[support privacy terms security license].each do |section|
      assert_includes guide, %(<article id="#{section}">)
    end
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Lidless.app"
    system bin/"lidless", "--self-test"
  end
end
