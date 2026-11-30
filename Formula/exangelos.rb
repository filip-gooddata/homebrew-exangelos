class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.54"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.54/exangelos-0.1.54-darwin-arm64.tar.gz"
      sha256 "240591ce538bd3c6eebfc3b3a34512a07f7f1a2c68e67e4faa8dfc5a416a9fd4"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.54/exangelos-0.1.54-darwin-x64.tar.gz"
      sha256 "e8bdcb2b6067f993bff3083e0edae980fd2b50123c773dea341071c08c83f397"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.54/exangelos-0.1.54-linux-arm64.tar.gz"
      sha256 "44bb2fdb401261ab969037fdc4783345b25cb2358206ec7b781ebc7fc9036cf8"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.54/exangelos-0.1.54-linux-x64.tar.gz"
      sha256 "47ddfdef02fa32b0ac175e475abd5a71de5b3e9dbea94b889b84961d2333d1eb"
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
