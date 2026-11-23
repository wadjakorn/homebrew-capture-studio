cask "capture-studio" do
  version "0.3.0"
  sha256 "dfaa71b15a404a8066821a764c73b33aa31a5af5cf6cb56845d62832ab161945"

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
