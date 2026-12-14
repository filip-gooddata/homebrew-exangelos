cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "d12be0f8c23ce490132dcd2fc3113b203681ebe2550c42f68d96b92f0cd5e97c",
         intel: "079cb712225098ba8dd20c40deca5045f56101678861a00637a802825555abb6"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.1/Exangelos_#{version}_#{arch}.dmg"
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
