cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.57"
  sha256 arm:   "a5dcd39a88508c3e79d1ee2ae80e589acac58f9b828a7e8113450989f09237e4",
         intel: "0412467a5e83a8014b4866b7ab1b9f0c58c05d76495bf091c659d49bbe90395e"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.57/Exangelos_#{version}_#{arch}.dmg"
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
