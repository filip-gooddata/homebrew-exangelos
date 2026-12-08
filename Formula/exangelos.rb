class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.63"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.63/exangelos-0.1.63-darwin-arm64.tar.gz"
      sha256 "86e46af541369178ba0efcae448cd66ade535218ae59f8678686a995d134e77e"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.63/exangelos-0.1.63-darwin-x64.tar.gz"
      sha256 "6f817a2966652227ad8a63f7a39f643f2230e0835e99337c7bab50371ec3bdf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.63/exangelos-0.1.63-linux-arm64.tar.gz"
      sha256 "ea1220428829da4bfa1b1c692d0413ab09d0f7d42a88af55da587837712f33f6"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.63/exangelos-0.1.63-linux-x64.tar.gz"
      sha256 "089f69ccdfe1a4785ca145150df507d327dd19bc1a9550013947ae1662eed1d6"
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
