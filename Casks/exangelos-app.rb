cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.56"
  sha256 arm:   "29f71077c03e4dcc068de60273bd71cd5542d869f6328a7be53eeaa610f2c7bf",
         intel: "08580d0810ebd0c8d5a480277b1349c87ec6a6c596f791270062857094a1b11b"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.56/Exangelos_#{version}_#{arch}.dmg"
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
