class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.4/exangelos-0.2.4-darwin-arm64.tar.gz"
      sha256 "3721c92af5ad868fe4c05fc26fad599de7be81bd5c057f54863f6596ff24edd7"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.4/exangelos-0.2.4-darwin-x64.tar.gz"
      sha256 "674a3f738fd5498ea0f4cb5ed8ae457ea22a2d5021ca5030df8f606b0ccb9d56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.4/exangelos-0.2.4-linux-arm64.tar.gz"
      sha256 "d19993f4310e78f0340507035f51fa6e0a0597e36ebd3196dfa5511dc29276fc"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.4/exangelos-0.2.4-linux-x64.tar.gz"
      sha256 "67930f664ad65873030fa064eabf6e82022f993d30590daf18a8b144e96c9436"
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
