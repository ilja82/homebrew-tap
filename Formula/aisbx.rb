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
      url "https://github.com/ilja82/aisbx/releases/download/v0.57.0.0/aisbx-0.57.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "f3e0974dbf2496989deb992e4f3b4e8696f4f78ce22776293a4fc9e27f312a50"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.57.0.0/aisbx-0.57.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "5953a0bb5cc7835027d560b1cf689b5ab8437aaeb803e141f2cad9c4021cfdd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilja82/aisbx/releases/download/v0.57.0.0/aisbx-0.57.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dff7db3b433f5ac74f7d57b62e4aec6e23c60eaf0c4ec97c2b0f671a7c5f8b54"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.57.0.0/aisbx-0.57.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f898f3f7dccc22bf5e55e1d6edca84c80cb204fb6d8ce0e5b13cc53cea90033e"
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
