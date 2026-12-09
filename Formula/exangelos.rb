class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.65"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.65/exangelos-0.1.65-darwin-arm64.tar.gz"
      sha256 "aa32990d4146e9a2fafac364740bda4b2035549687ab5e51139f2fa23f1ac366"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.65/exangelos-0.1.65-darwin-x64.tar.gz"
      sha256 "3a3d905616d806dba196a929800313b2d1e9087e1cc4ff9d10940c1b4be0bf28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.65/exangelos-0.1.65-linux-arm64.tar.gz"
      sha256 "c05e854a77570e168b4d9b78a8a0cc616dade16586f0c94a2825b7ea41abb59a"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.65/exangelos-0.1.65-linux-x64.tar.gz"
      sha256 "8caecb7192f3ef9d7067f6e6a2735d1e7eeb302b7579cd47f4c5847415492d34"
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
