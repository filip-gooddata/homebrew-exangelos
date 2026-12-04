class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.62"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.62/exangelos-0.1.62-darwin-arm64.tar.gz"
      sha256 "37254bc4fc39e4cb9cfa5478cce2e1c2a6ec8f5f996d369dc49d4238317f7f07"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.62/exangelos-0.1.62-darwin-x64.tar.gz"
      sha256 "1a802589506408985067ccea54a3797b4336b17345a78fbdf54de1df6809e386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.62/exangelos-0.1.62-linux-arm64.tar.gz"
      sha256 "1e7b1403e537144639aada37798ae049690acb0041025c122927b40ce2fbe8da"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.62/exangelos-0.1.62-linux-x64.tar.gz"
      sha256 "93ce22c587c038af15ee7f824635a934799c55eba8449c42431b02b717e8585b"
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
