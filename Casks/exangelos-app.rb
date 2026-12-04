cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.61"
  sha256 arm:   "5d614cca23c59a586d2d59d8897d0d91edef5a3f3371d0786040251d48285843",
         intel: "acd1969a46e71b9a9d65fea29127d2cea42158b1bb9ed56a45e826975e914c38"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.61/Exangelos_#{version}_#{arch}.dmg"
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
