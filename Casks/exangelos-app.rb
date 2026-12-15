cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "b596d70e6008c9aba6724d668401f55f01b259b57178372f59a027877d3e0df8",
         intel: "1b93be6a95529f719c687bc297b8b8ed310efdf83f2bd91db9d72a039a668370"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.4/Exangelos_#{version}_#{arch}.dmg"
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
