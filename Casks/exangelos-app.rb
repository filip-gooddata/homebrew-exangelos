cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.48"
  sha256 arm:   "f61fd87cd0c0245a88dfce93f00e8d20922a04a1791ac5c10c48f54e56adbd1f",
         intel: "2fe62f6aa63bf6f416928778f441b0a6aba49005c825ed19fc41381de76c03cf"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.48/Exangelos_#{version}_#{arch}.dmg"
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
