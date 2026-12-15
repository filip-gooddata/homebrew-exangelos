class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.2/exangelos-0.2.2-darwin-arm64.tar.gz"
      sha256 "363fb9ed188e83c8b0e39e444ef67289522ddf3f0bc578f3e674032766d26b55"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.2/exangelos-0.2.2-darwin-x64.tar.gz"
      sha256 "8dbbf1e599d5f5d3f07fd03012d6c4dcfdc7e0b6ec63d3cc6140974370699efc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.2/exangelos-0.2.2-linux-arm64.tar.gz"
      sha256 "2f71716b9b6970ee6f004c9beff4eb703c20ecef11b469ec4d6e14161714ded8"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.2/exangelos-0.2.2-linux-x64.tar.gz"
      sha256 "300c2fd66cd9712f2b2ea2c799d75a4b9c81e4d6d9811e3816311c489fd04aec"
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
