cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.49"
  sha256 arm:   "70b9bdd540656317dec7c445518c21dfed294faed841a421c02b3f49b20b0e8f",
         intel: "4f1115d4d6b18000d740070aed494993f165e4a66a45e91b316619f46ccc764c"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.49/Exangelos_#{version}_#{arch}.dmg"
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
