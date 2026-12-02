cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.58"
  sha256 arm:   "666c696493e6b0511f704d0496b0f868973f5da0d90ad75437c8041095a48392",
         intel: "2a36e1700b38c96f82ab2cd88180384f36a1d33f4bb61bb3296321bf29a40e91"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.58/Exangelos_#{version}_#{arch}.dmg"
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
