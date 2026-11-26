cask "capture-studio" do
  version "0.3.1"
  sha256 "4874b932dde7c0457f2c445516f09aee13b8eb111c0299dcf2d98718014959c2"

  url "https://github.com/wadjakorn/capture-studio/releases/download/v#{version}/CaptureStudio-#{version}.dmg"
  name "Capture Studio"
  desc "Menu-bar screen recorder and lightweight editor"
  homepage "https://github.com/wadjakorn/capture-studio"

  # Apple-silicon only for now (self-signed, not notarized — see the project's
  # RELEASING.md). The CI workflow update-cask.yml rewrites version + sha256 on
  # each published release.
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "CaptureStudio.app"

  zap trash: [
    "~/Library/Preferences/dev.wadjakorn.capture-studio.plist",
  ]
end
