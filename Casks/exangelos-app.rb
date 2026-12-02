cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.59"
  sha256 arm:   "b4a84c34dcdb886ca01856699b565e63b3aadf576dc9f46f9a2b94645efbfad1",
         intel: "8c60ef66862f0b142d42e8e2d66584fca9820a06252b664a3b042d1b826186ed"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.59/Exangelos_#{version}_#{arch}.dmg"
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
