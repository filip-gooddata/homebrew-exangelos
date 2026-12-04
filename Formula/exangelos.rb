class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.61"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.61/exangelos-0.1.61-darwin-arm64.tar.gz"
      sha256 "9e7b9582c5ed91e031d0c64de58b93c6aaf72b5e32f132d6f077e2a546565420"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.61/exangelos-0.1.61-darwin-x64.tar.gz"
      sha256 "9e0263126109c1ddc8255036a1ab5bb75edb99031d95dc5a69c51ad73cbe3ffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.61/exangelos-0.1.61-linux-arm64.tar.gz"
      sha256 "c65fea1302d6765d84287bffd322abfea43f3c7bda7f31316df3f615a6914314"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.61/exangelos-0.1.61-linux-x64.tar.gz"
      sha256 "6728b6cd6de9bb3666fdccb4fdff444cc6897bd82f924e0c8736bfa8eb64e8af"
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
