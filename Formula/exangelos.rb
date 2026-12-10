class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.0/exangelos-0.2.0-darwin-arm64.tar.gz"
      sha256 "91d48cb1f8e11491dcd2615f86af332a54fa17f62a99a9aff89a297e1fe1b3d7"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.0/exangelos-0.2.0-darwin-x64.tar.gz"
      sha256 "fe8879bfa374995509e38f40bbcd13ae8a93974d71e5376fa2f2074b0a3c445e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.0/exangelos-0.2.0-linux-arm64.tar.gz"
      sha256 "0bdfb59d09a48003e60fd33aec87199c7f309acf03591f7e02ff5aa76fa4d1c0"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.0/exangelos-0.2.0-linux-x64.tar.gz"
      sha256 "d772ea06ff86d6427ccdaf76087e8d9adefb83c4f3fa925eb6fddcd9cda01f01"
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
