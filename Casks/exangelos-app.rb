cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "f42d048a6eb46d2f1721b8eb5de4b60b3b25c4d823b67cacf9d6407cf4e01146",
         intel: "e692d6840395ab529f110f038c534a66f50e5ed48b1a7ebdf35a83e7c69da4a0"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.0/Exangelos_#{version}_#{arch}.dmg"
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
