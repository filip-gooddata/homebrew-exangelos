class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.5/exangelos-0.2.5-darwin-arm64.tar.gz"
      sha256 "d23c0faa0b0aa703bc1312d0b32f267e54e72935cddd068cfd39efe471f83fc6"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.5/exangelos-0.2.5-darwin-x64.tar.gz"
      sha256 "4db442152ee31bfdee8341f909be6aaaf2973b8fcf422cf696b4084d5da3bfc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.5/exangelos-0.2.5-linux-arm64.tar.gz"
      sha256 "7c94572837b37d776d07c0e2ea8efa642ddef030848dd80ed51c7851a309adb4"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.5/exangelos-0.2.5-linux-x64.tar.gz"
      sha256 "7817cbede6b284723d42801bcc98e7ea97508928710a4858383d7c997d0886b3"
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
