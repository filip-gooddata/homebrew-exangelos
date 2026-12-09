cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.64"
  sha256 arm:   "dc643475a7bc95ea910c2be11c90de9d96b92d9fa0d217bde8e0d0820ab2fbaf",
         intel: "a27fd3fe649258c226c9b9e45a38319d3a0d431b8a45307c1e8afde462396136"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.64/Exangelos_#{version}_#{arch}.dmg"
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
