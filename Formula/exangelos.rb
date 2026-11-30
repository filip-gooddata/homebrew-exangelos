class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.50"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.50/exangelos-0.1.50-darwin-arm64.tar.gz"
      sha256 "4e8c28c7c80f1c599186ab1eb5fe149060d57e1047608b75b83c92611eb79de9"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.50/exangelos-0.1.50-darwin-x64.tar.gz"
      sha256 "5c65937a4aee08a486c12537de8286585a285fc8222be0b50170fa7414ee5125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.50/exangelos-0.1.50-linux-arm64.tar.gz"
      sha256 "736c66741cfb69a200bacfd81710e1a127bb90d459f23b5a5424b9efb9afb524"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.50/exangelos-0.1.50-linux-x64.tar.gz"
      sha256 "d7009e1bad47692c97090c076e1f7e6f7b6ba4908954104fc5848ce26539434e"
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
