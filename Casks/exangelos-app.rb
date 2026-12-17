cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "459d97c35aad82cfe7fe44f069a8de62f214e5427b254c8e5a8069cbec3733af",
         intel: "ea7e7cc03f82c8aa3579f72ba58d1b36fb7e9388c0205b0b458aacf52022e675"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.6/Exangelos_#{version}_#{arch}.dmg"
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
