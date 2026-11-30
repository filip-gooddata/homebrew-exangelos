cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.51"
  sha256 arm:   "53a70bc250c9c4291a9e0f2223f6abc81b460abc28c1b5944cf5f69401d913c1",
         intel: "87d51fc375f6bd3e0f8ab21355caca8dff0012ea6a127783e3a53d2b185468d5"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.51/Exangelos_#{version}_#{arch}.dmg"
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
