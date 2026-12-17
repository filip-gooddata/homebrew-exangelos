class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.7/exangelos-0.2.7-darwin-arm64.tar.gz"
      sha256 "67f5036e7e85107c7308eab5a800307a9b28306c094275488e27d4b61aec4a39"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.7/exangelos-0.2.7-darwin-x64.tar.gz"
      sha256 "58426772c49850b6d08ae0c71d50a956bb630592da2bdb0df1aca495d584dbbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.7/exangelos-0.2.7-linux-arm64.tar.gz"
      sha256 "158c5879085938f40f6fce2ab4f07e1e33efcdef725d042860a5a17729c52ca7"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.2.7/exangelos-0.2.7-linux-x64.tar.gz"
      sha256 "96019274fc7ff1f78d5cda73a42cb752d2b0cf9da9fa5134144cda8e2a4f7d72"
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
    process_type :interactive
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_equal "exangelos #{version}", shell_output("#{bin}/exangelos --version").strip
    assert_equal "exangelos #{version}", shell_output("#{bin}/xng --version").strip
  end
end
