cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.55"
  sha256 arm:   "a7d4072cdf964731fa4065e626ad7bb6701485f165dd53af0102ed15bb832267",
         intel: "34fa965d19633bc14075c5120b59d3d616042d5c778d33182b6d612b91ecd218"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.55/Exangelos_#{version}_#{arch}.dmg"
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
