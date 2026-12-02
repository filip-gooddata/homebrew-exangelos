class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.57"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.57/exangelos-0.1.57-darwin-arm64.tar.gz"
      sha256 "728db1b502fba376a8cb810a58fbf0e7c8a1e3628812193a11ee2f39f18928d3"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.57/exangelos-0.1.57-darwin-x64.tar.gz"
      sha256 "571242db41047bc1f965d7549fca767ac1df5e832e1602fa0a004dd925956ab4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.57/exangelos-0.1.57-linux-arm64.tar.gz"
      sha256 "71c43d967ad60cac0248b0c2ff5c07f44dc02830e6a40647a84b7a38fb076730"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.57/exangelos-0.1.57-linux-x64.tar.gz"
      sha256 "714938093a8ebcdac9beb6f175266379d85cf38fddbe9b646c5995dc7f8de8fa"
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
