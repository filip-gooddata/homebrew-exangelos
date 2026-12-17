cask "exangelos-app" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.7"
  sha256 arm:   "136496194564674a04d00f5179e4bceb78f16f99e8bd9f4a62a8c2ea357667cb",
         intel: "2108ba00c750dc56254c60c2b6ee9d35ac897427ad6bf561f393c79b3683cce3"

  url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.7/Exangelos_#{version}_#{arch}.dmg"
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
