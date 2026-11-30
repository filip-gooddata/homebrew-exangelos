cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.53"
  sha256 arm:   "161cb4bc50277e082887a99e54437fa3bba6d062d25086e08333e55c31c8737a",
         intel: "bc9d382bf203b6e31582dc4a8555b8e2f2eea1055a304275b8e9412b0b206cbe"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.53/Exangelos_#{version}_#{arch}.dmg"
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
