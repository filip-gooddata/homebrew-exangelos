class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.1/exangelos-0.2.1-darwin-arm64.tar.gz"
      sha256 "ade4ce0e4bf04326ca0cf325667767102171987c73e5c700d35e33beb732b838"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.1/exangelos-0.2.1-darwin-x64.tar.gz"
      sha256 "10d43e7b22c22a3dd4919621f82065235c88bd3fb8f1e52bc2e4c33382ceca98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.1/exangelos-0.2.1-linux-arm64.tar.gz"
      sha256 "d5a87696ec37bb780d9c882fb4adc1da388f2f4633de23d594f33bb63b774704"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.1/exangelos-0.2.1-linux-x64.tar.gz"
      sha256 "49299b6c599afde847f8634f5b50e21cafb85528f6b2724b0eecd5e2d91e54a6"
    end
  end

  def install
    bin.install "exangelos"
    bin.install_symlink "exangelos" => "xng"
  end

  def caveats
    <<~EOS
      To teach Claude Code and Codex to use Exangelos, run:
        exangelos skill install
      Rerun it after each upgrade to update the skill.

      Upgrade the daemon and the tray app together, so both run the same
      version:
        brew upgrade exangelos exangelos-app
      Without the tray app, run brew upgrade exangelos.

      brew upgrade does not restart the running daemon. Restart it after each
      upgrade so it runs the new version:
        brew services restart exangelos
    EOS
  end

  service do
    name macos: "exangelos.daemon", linux: "exangelos.daemon"
    run [opt_bin/"exangelos", "daemon"]
    keep_alive true
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_equal "exangelos #{version}", shell_output("#{bin}/exangelos --version").strip
    assert_equal "exangelos #{version}", shell_output("#{bin}/xng --version").strip
  end
end
