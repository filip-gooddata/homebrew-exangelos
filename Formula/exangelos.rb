class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.48/exangelos-0.1.48-darwin-arm64.tar.gz"
      sha256 "7908c91bd5f9b964fb14129b73c4ac14ea12be408c3ef572cf159c0670f6a181"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.48/exangelos-0.1.48-darwin-x64.tar.gz"
      sha256 "adde1fd7b4a5bc1f5513cf6542c8c6972dd5a123d49e15db7751be30fa5b8f91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.48/exangelos-0.1.48-linux-arm64.tar.gz"
      sha256 "c1fde0f6b0d69f9cb3398aeedbde6126c3345a63048f2cb865f638214ba92784"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.48/exangelos-0.1.48-linux-x64.tar.gz"
      sha256 "76d3e5e9c44c09fc5cc6bcdd87557618aa00e88607c524b62417185dfc358009"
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
