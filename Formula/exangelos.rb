class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.6/exangelos-0.2.6-darwin-arm64.tar.gz"
      sha256 "8b0ad584bc92986e47a4548a6d10dcf9c9a26181f72fa45dae62121ec52c0e83"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.6/exangelos-0.2.6-darwin-x64.tar.gz"
      sha256 "ea4de85efb9dd5c9cc7b8d1361694126d0807b855cbbebb5f87085cf0824e3fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.6/exangelos-0.2.6-linux-arm64.tar.gz"
      sha256 "2a865134047106b57a2e581e9146ee98257011e0ba68940bba7e9478e535694e"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.6/exangelos-0.2.6-linux-x64.tar.gz"
      sha256 "44cf186ad570b750a70c49d631d1e1011457a57b18e36df751553d12f44cacdd"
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

      Upgrade the daemon and the tray app together, so both run the same
      version:
        brew upgrade exangelos exangelos-app
      Without the tray app, run brew upgrade exangelos.

      brew upgrade does not restart the running daemon. Restart it after each
      upgrade so it runs the new version:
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
