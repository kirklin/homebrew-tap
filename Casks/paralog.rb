cask "paralog" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/kirklin/paralog/releases/download/v#{version}/Paralog_#{version}_#{arch}.dmg"
  name "Paralog"
  desc "Fast Git client"
  homepage "https://github.com/kirklin/paralog"

  depends_on :macos

  app "Paralog.app"

  # Paralog is ad-hoc signed (not Apple-notarized), so Gatekeeper would block the
  # quarantined download. Strip the flag after install, as for Magpie. Remove
  # this block once the release pipeline signs + notarizes the build.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-r", "-d", "com.apple.quarantine", "{{appdir}}/Paralog.app"],
        writable_paths: "{{appdir}}/Paralog.app"
  end

  zap trash: [
    "~/Library/Application Support/hk.kirk.paralog",
    "~/Library/Preferences/hk.kirk.paralog.plist",
    "~/Library/Saved Application State/hk.kirk.paralog.savedState",
  ]
end
