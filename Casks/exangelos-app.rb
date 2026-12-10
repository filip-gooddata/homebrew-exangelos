cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.66"
  sha256 arm:   "2c7f3e6561bc960009160edc4c356bec2d3284fb71117f32ca8d5d52df576da4",
         intel: "fc64f5f1d1f8fd5f1c9290a7c177b18f7b5dfcfe3e48e96350753d6f71ccfb15"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.66/Exangelos_#{version}_#{arch}.dmg"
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
