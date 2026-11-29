cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.47"
  sha256 arm:   "f7b1114d9293740ea90be73b93243c37b504ed1accf930c82fec0af3b45bd7ab",
         intel: "60055d660ef9295b2306ac01dfba4f78805d29682dda53572e60dc9ed9184a80"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.47/Exangelos_#{version}_#{arch}.dmg"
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
