class Aisbx < Formula
  desc "Run coding agents in Docker Sandboxes on your own accounts and gateways"
  homepage "https://github.com/ilja82/aisbx"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ilja82/aisbx/releases/download/v0.55.0.0/aisbx-0.55.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "20fcadfdd82b36a92c36a96dc51eee10439a536c4a0342560380f49c42c51059"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.55.0.0/aisbx-0.55.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "8975f6cad018a6952741554e65e167f54ae4d0c5ca04caa8c0d4cbbe3b16a244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilja82/aisbx/releases/download/v0.55.0.0/aisbx-0.55.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65a40db3f9184854079ce11605eb90688e6d2f4eee9ffa27edd89cd948eb63ec"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.55.0.0/aisbx-0.55.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d07954d71021b5d4f7b27a0bcfd917cbaace2c1619e8d87781198348a7d61dae"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/aisbx", libexec/"bin/aisbx-ui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aisbx --version")
    assert_path_exists libexec/"kits"
  end
end
