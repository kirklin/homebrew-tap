cask "worldclock" do
  version "0.2.0"
  sha256 "c76a8828a823922fdca9ddcb3e2291a7815297256a31c8d37f3cabc1eb86ed2b"

  url "https://github.com/kirklin/worldclock/releases/download/v#{version}/World-Clock-#{version}.zip"
  name "World Clock"
  desc "Menu bar clock for working across time zones"
  homepage "https://github.com/kirklin/worldclock"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "World Clock.app"

  # World Clock is ad-hoc signed (not Apple-notarized), so Gatekeeper would block
  # the quarantined download. Strip the flag after install, as for Magpie. Remove
  # this block once the release is signed + notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-r", "-d", "com.apple.quarantine", "{{appdir}}/World Clock.app"],
        writable_paths: "{{appdir}}/World Clock.app"
  end

  uninstall quit: "hk.kirk.worldclock"

  zap trash: [
    "~/Library/Application Support/hk.kirk.worldclock",
    "~/Library/Preferences/hk.kirk.worldclock.plist",
  ]
end
