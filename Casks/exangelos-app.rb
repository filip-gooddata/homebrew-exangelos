cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.63"
  sha256 arm:   "15a33d65454a9fa455d964a6c385341b8bf43d03ea3ecb5ed952043d900f978e",
         intel: "5f95aa4f219cccbe1244262bfbf3849571149c3b2f89f30b6eceebfbd0b6d27c"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.63/Exangelos_#{version}_#{arch}.dmg"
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
