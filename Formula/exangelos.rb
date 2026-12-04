class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.60"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.60/exangelos-0.1.60-darwin-arm64.tar.gz"
      sha256 "2a3f3c6b679cfbd3fe2aaecfef986a414595f4ee36ae9c2cf9479be0bee5c9c4"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.60/exangelos-0.1.60-darwin-x64.tar.gz"
      sha256 "8c1d2d889fd21934c6a118254d334cbafad0bfd1539fe11b039d0d5e51d23ee2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.60/exangelos-0.1.60-linux-arm64.tar.gz"
      sha256 "c3b0cbe88530dc78b0531aac9505077abd9cbc008639c48f064697d937596604"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.60/exangelos-0.1.60-linux-x64.tar.gz"
      sha256 "4cabfaa13e0aec82424aadcb1d30555ce2f273cd6ce6ccce051fb3a1caa1292e"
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
