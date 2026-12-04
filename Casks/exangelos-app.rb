cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.60"
  sha256 arm:   "842940231ca13cd9464ebf9422423ab1271c7d2db6b3ef215ff2659ddc5c50e6",
         intel: "59155ba0e3651884660ca424e7f947fc9af6c7302821d07b9795e9bb65d3e07c"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.60/Exangelos_#{version}_#{arch}.dmg"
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
