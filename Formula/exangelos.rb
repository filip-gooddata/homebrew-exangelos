class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.51"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.51/exangelos-0.1.51-darwin-arm64.tar.gz"
      sha256 "50302aa503ed94b06b16819fd7466a13957936e967d2298ea6a01ae6f257cf9c"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.51/exangelos-0.1.51-darwin-x64.tar.gz"
      sha256 "76d89431bd9aeb900fd2da66e47b06423d336a75d404f2313f7e97eac98ac1fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.51/exangelos-0.1.51-linux-arm64.tar.gz"
      sha256 "b31f43648d39c4fe56f3d0875a352a8fff0928e89c211124dca7e4047085603d"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.51/exangelos-0.1.51-linux-x64.tar.gz"
      sha256 "ffa9ae98e18f03acc49a6d0a12edd8a879580f8c02b9548a8f06c867b28dc60b"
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
