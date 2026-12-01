cask "capture-studio" do
  version "0.4.3"
  sha256 "981f0337d779f32fbd5db2376c9ca24ed9c90ee2f8038cead3bff7bb83784706"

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
