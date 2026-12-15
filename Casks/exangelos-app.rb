cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "7d00bcd13ff32dd52906047bf01bc2e4b5109d3ac8278a9fbe0102ade797b178",
         intel: "6406cd010d283391f23ea97438f45f6a77179013ac8fb0e266db8e95566f84b1"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.3/Exangelos_#{version}_#{arch}.dmg"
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
