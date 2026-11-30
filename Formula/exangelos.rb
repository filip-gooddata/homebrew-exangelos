class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.49"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.49/exangelos-0.1.49-darwin-arm64.tar.gz"
      sha256 "437e96250e17ab3efdb0a5080005d964346f211b1c22fae1556d07b559127854"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.49/exangelos-0.1.49-darwin-x64.tar.gz"
      sha256 "ab384d2e59362bab6da6781bf29f63a3da0555ae188dea96e2af566f25bd475b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.49/exangelos-0.1.49-linux-arm64.tar.gz"
      sha256 "13082df4f2027efd55961fb85c44b823389959ee4af509a2962e18fea634c459"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.49/exangelos-0.1.49-linux-x64.tar.gz"
      sha256 "e7988a156a6c6e3349c0cbf42130b453f94bdd0a0e103cc67c14fd5e094cad7f"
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
