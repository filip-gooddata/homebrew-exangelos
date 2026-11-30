class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.52"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.52/exangelos-0.1.52-darwin-arm64.tar.gz"
      sha256 "cd82766cd0ae705fbe731d16e2ba2ffcf1ea839633e8db62a705d462520c8ae9"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.52/exangelos-0.1.52-darwin-x64.tar.gz"
      sha256 "bd407683387c1e37c07cf3bc12136fc4a5454afccdf7d27fcab4e90d404992aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.52/exangelos-0.1.52-linux-arm64.tar.gz"
      sha256 "2d3631988895b907ad7f24117ee054bec4501f172e29c14658ae1837de15adc9"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.52/exangelos-0.1.52-linux-x64.tar.gz"
      sha256 "e70420280c4a2a3d7e09a43d8144ba45267062543ac73dfa2e62f745af7c8023"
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

      brew upgrade exangelos does not restart the running daemon. Restart it
      after each upgrade so it runs the new version:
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
