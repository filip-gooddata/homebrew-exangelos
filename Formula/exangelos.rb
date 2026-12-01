class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.55"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.55/exangelos-0.1.55-darwin-arm64.tar.gz"
      sha256 "ca7c63231e4b0c60695d0d880c4e8ec18cdf8ddf9d7d7df580b9d171dd55d949"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.55/exangelos-0.1.55-darwin-x64.tar.gz"
      sha256 "d86f4b5fd308677b2409f1fcec87065500ddc203bad102af2709b3583b1820da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.55/exangelos-0.1.55-linux-arm64.tar.gz"
      sha256 "5fa76dd6b896b49939f12132aa7713951127adcd760180fdbd277a15dce402fb"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.55/exangelos-0.1.55-linux-x64.tar.gz"
      sha256 "b15d33d1379565de081c86519be4a924a892ba91477f003fdb999870c6e7e826"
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
