cask "capture-studio" do
  version "0.4.4"
  sha256 "581b0dd69322e48a555c14ff75aa1c0faf8895360ac9c48c84d581d27d12d8f7"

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
