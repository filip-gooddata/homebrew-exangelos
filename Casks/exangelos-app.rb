cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "f83c8f9660e7bebd920c425ac62ac2cb4773b7c5d0b15fcc01f987eeb4be3be1",
         intel: "e0fa040865a2e9a746da32976a3080d8cf8b8ca0a6839d6b3a6d00288d71570e"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.5/Exangelos_#{version}_#{arch}.dmg"
  name "Exangelos"
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"

  depends_on formula: "filip-gooddata/exangelos/exangelos"

  app "Exangelos.app"

  caveats <<~EOS
    Exangelos.app is the menu bar tray. It uses the exangelos binary from the
    exangelos formula, which this cask installs.

    The app is signed but not notarized, so macOS blocks its first open.
    Allow it under System Settings > Privacy & Security > Open Anyway.
  EOS
end
