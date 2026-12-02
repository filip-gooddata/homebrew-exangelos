class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.59"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.59/exangelos-0.1.59-darwin-arm64.tar.gz"
      sha256 "5d7e70e997e68f0ba099741fe54ad0d17df56bde6bebdbe84e05ab4c02c0bca0"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.59/exangelos-0.1.59-darwin-x64.tar.gz"
      sha256 "aa1c5b5d3bc4b2a8f52ab40a1a3d36ccf9a60a908b3749019901fc38ff43efe4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.59/exangelos-0.1.59-linux-arm64.tar.gz"
      sha256 "288492b3524c54bf3f1bff46bbcc04533d62fca954152394ae16c820cd85d8dd"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.59/exangelos-0.1.59-linux-x64.tar.gz"
      sha256 "77d8a48b2bbf509e2aa13db854e426053183a01c62b7eecb4c5dd363bd742883"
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
