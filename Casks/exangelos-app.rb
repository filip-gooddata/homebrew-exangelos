cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.54"
  sha256 arm:   "d1bcfb20081ad4a9d920620137d9ffed12fa458a56b449e96b33d7257c029e16",
         intel: "ee007984ebdba12b8482ea609dd6b1be71d689d6737bebb252343d9be66f5bfe"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.54/Exangelos_#{version}_#{arch}.dmg"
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
