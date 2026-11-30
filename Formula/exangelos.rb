class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.53"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.53/exangelos-0.1.53-darwin-arm64.tar.gz"
      sha256 "106fe952a8362f167b96ac7fe08c814a17031f429a05e91585d4e1f1334d5e20"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.53/exangelos-0.1.53-darwin-x64.tar.gz"
      sha256 "f3951198f24d85ea9ac7c8aa7db70ca78ec30cf25e491c735165d455a27be80c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.53/exangelos-0.1.53-linux-arm64.tar.gz"
      sha256 "b9601c1fea079677ca3f43005eb921124dcf504b28f7bb3c25c7ae3fd5c59271"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.53/exangelos-0.1.53-linux-x64.tar.gz"
      sha256 "96f3f98c766347010ea0455121d68e50e61f5e72e05b21054f9675ecb647720d"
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
