cask "deskwalk" do
  version "1.1.0"
  sha256 "52cb4fe3723a8b38756382aadaa88aa595d3e5c0ee5fb9bd2de365765d9b0139"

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
