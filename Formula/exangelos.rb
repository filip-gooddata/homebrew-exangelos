class Exangelos < Formula
  desc "Daemon with which agents subscribe to events from external sources"
  homepage "https://github.com/filip-gooddata/exangelos"
  version "0.1.47"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.47/exangelos-0.1.47-darwin-arm64.tar.gz"
      sha256 "bf2cb30072a1ef8ce98181aba27741bc9428a203944425258109ef13ed56c5f9"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.47/exangelos-0.1.47-darwin-x64.tar.gz"
      sha256 "714e9ac168ff343187f25cf1605a21acc3c39e951b3d1148bb807fdad961c978"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.47/exangelos-0.1.47-linux-arm64.tar.gz"
      sha256 "b850ce8272abbccf850812e0c408dfd081d1af42b015809806733e4b270f153a"
    end
    on_intel do
      url "https://github.com/filip-gooddata/exangelos/releases/download/v0.1.47/exangelos-0.1.47-linux-x64.tar.gz"
      sha256 "ed43e98e88c8fb53985876be674dfcadfb20c4982c840b77afe93ed45d11ba4b"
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
