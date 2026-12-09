cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.65"
  sha256 arm:   "7d53b0172c55c96038344f30385710605bd1300e31f6b20f4463776a348e62c1",
         intel: "4af5a142e069e2eb862c5b07b58b12a5894c011ae726c76b02da8518f3d61ac1"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.65/Exangelos_#{version}_#{arch}.dmg"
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
