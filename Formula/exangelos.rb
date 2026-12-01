class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.56"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.56/exangelos-0.1.56-darwin-arm64.tar.gz"
      sha256 "4f94251f614277945d69d690d77d59648e9fbd0f104c688b34b0308a46111671"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.56/exangelos-0.1.56-darwin-x64.tar.gz"
      sha256 "51b8e31fe3d2aba56954c5aa575fa42b5afb5e36e5757c6352deb9f37f023e9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.56/exangelos-0.1.56-linux-arm64.tar.gz"
      sha256 "58f0fbf9e6a6661a4c4402f75b0f8085b9fde2923da890491c152f564fb121b1"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.56/exangelos-0.1.56-linux-x64.tar.gz"
      sha256 "442e47f4a6de748e8b9a953eeddbc6d9307dead773fe074020b33437f8b432f5"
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
