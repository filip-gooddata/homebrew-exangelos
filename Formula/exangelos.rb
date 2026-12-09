class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.64"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.64/exangelos-0.1.64-darwin-arm64.tar.gz"
      sha256 "36a06854ec280f8bbf7eff9f10533497d8379bb3cdd94d94a30335309987cf3d"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.64/exangelos-0.1.64-darwin-x64.tar.gz"
      sha256 "96da9569fa521c02802bcb69b415853f69613d90b54fff19973d5aac68799e7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.64/exangelos-0.1.64-linux-arm64.tar.gz"
      sha256 "123e09aebf3b9072acd503c064dddb5b3b6c1c2e931b68b2d835cb9d1137e563"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.64/exangelos-0.1.64-linux-x64.tar.gz"
      sha256 "f3913f2ab41ab7c9c783526c36f7d8989f20dee29993949172a01e7bd29735a3"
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
