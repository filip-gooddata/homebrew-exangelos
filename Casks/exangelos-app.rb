cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "85cf755292dbe67e4bfd11a6587a1bd75d6f676dc2ba5d46c2f3cd41c4495512",
         intel: "ad7c8336de02db821edc90b6da1beea7ce16b6adead47ab113ff9b5ea97c62c3"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.2/Exangelos_#{version}_#{arch}.dmg"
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
