cask "deskwalk" do
  version "1.2.0"
  sha256 "6c69af978524bdae04b64c6c7b2f5e2f669b6d7c772c7d9033de589de4d0ba04"

  url "https://github.com/mathieuletyrant/deskwalk-app/releases/download/v#{version}/Deskwalk.zip"
  name "Deskwalk"
  desc "Drive a WalkingPad from the menu bar and send sessions to Apple Health"
  homepage "https://github.com/mathieuletyrant/deskwalk-app"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Deskwalk.app"

  # Not notarized (no Apple Developer account): drop quarantine so Gatekeeper lets it launch.
  # Done on the staged copy (steps run there), before it moves to /Applications.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Deskwalk.app"], chdir: "."
  end

  uninstall quit: "com.mathieu.deskwalk"

  zap trash: "~/Library/Preferences/com.mathieu.deskwalk.plist"
end
