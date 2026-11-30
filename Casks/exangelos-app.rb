cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.50"
  sha256 arm:   "d5a828cc070f5cbdee33d2db7e4e654c7743f45dd924427947502802f8290860",
         intel: "8f3039afbeb6c1d762a42c62ab79848d629e02b57da920b6776747b143fab062"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.50/Exangelos_#{version}_#{arch}.dmg"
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
