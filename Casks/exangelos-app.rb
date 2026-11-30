cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.52"
  sha256 arm:   "762b012d60e01f104930ea25402a83802e2387e8dfe8f7fc5a7769e03a6e46b4",
         intel: "dc4178c007ba2737604a638cdabfc673a5ba10087db699fd5d34e4feb4558251"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.52/Exangelos_#{version}_#{arch}.dmg"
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
