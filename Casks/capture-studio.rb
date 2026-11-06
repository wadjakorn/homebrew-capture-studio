cask "capture-studio" do
  version "0.2.1"
  sha256 "cf951c82e2e2d55e25b8c17a2044afb0c10b871879caaa0dfc2c657dfd744137"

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
