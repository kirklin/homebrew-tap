cask "paralog" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "42cca234e7bfb8c3d66aa91d35bbf03d04031545c766f78ba0d9b497770abb71",
         intel: "4ebb8bb56aaa00856f9fed374d141c753052c14b3aa3bc870edf6006b6dc5171"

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
