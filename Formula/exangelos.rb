class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.58"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.58/exangelos-0.1.58-darwin-arm64.tar.gz"
      sha256 "b10c5bd9d9ccba570d06ac7ec47c89738e22c158a6ea31549378130aa6966ba8"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.58/exangelos-0.1.58-darwin-x64.tar.gz"
      sha256 "cfc50e33f9b145578dae490028f40029c34d68686dc3a7a07eee996570571f8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.58/exangelos-0.1.58-linux-arm64.tar.gz"
      sha256 "e129f51004674ca764b54c36a7cddcab1d0992e8c074d85433f349f29be4980e"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.58/exangelos-0.1.58-linux-x64.tar.gz"
      sha256 "153c8a30eec2bc3fc1e13fb7dc3184c6fe212c63f7702a23d15179ba7fd0a3c2"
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
