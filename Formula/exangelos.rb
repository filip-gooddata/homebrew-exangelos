class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.66"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.66/exangelos-0.1.66-darwin-arm64.tar.gz"
      sha256 "7331dd11275ff26dd59b444b32bf0fd551a5bcfbbf1226d218046d5c7594e0bb"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.66/exangelos-0.1.66-darwin-x64.tar.gz"
      sha256 "d8f77f67ff59d58cf576ffc800105884c42e193ae73ee3173c80fafb15def68f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.66/exangelos-0.1.66-linux-arm64.tar.gz"
      sha256 "4093a8c5ad9c0a37a1b61e31d1fe2aefd01d1d230865a0596a06be4bfffafc5c"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.66/exangelos-0.1.66-linux-x64.tar.gz"
      sha256 "3a48600b3a62f85db423503ae56f7d996c08ce4862a2dc1a205017bf904ed5e0"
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
