cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.62"
  sha256 arm:   "79fafdf740c88783afb12fe1ba34859cdde5ee1930672cec6a68bc45672a2f92",
         intel: "cc124bbad18321c45c0c22ce62721562a754330c67d5c1da2d656ecc82bbaff4"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.62/Exangelos_#{version}_#{arch}.dmg"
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
