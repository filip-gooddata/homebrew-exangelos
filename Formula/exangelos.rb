class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.3/exangelos-0.2.3-darwin-arm64.tar.gz"
      sha256 "80d4b6d64df494a896a2dc68b0d195908b69a5bf09fff45fbbe092279934ba0b"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.3/exangelos-0.2.3-darwin-x64.tar.gz"
      sha256 "0c522a66a96e7055bb0c87d50d17ab887083f44c449aa0f286c034331b65ef85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.3/exangelos-0.2.3-linux-arm64.tar.gz"
      sha256 "e2a3d339f805359d620f9bc9a59df468d93fe4194d6c6782268d56364f8ec2c5"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.3/exangelos-0.2.3-linux-x64.tar.gz"
      sha256 "875f547e8faad3777bd294b976216877594c1c54face2cf3b90286358a2c0569"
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
