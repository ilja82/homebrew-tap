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
      url "https://github.com/ilja82/aisbx/releases/download/v0.56.0.0/aisbx-0.56.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "f757b49c4b6ba7be16a284e995996bd4851c63cb79315355811b9c749f623ebe"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.56.0.0/aisbx-0.56.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "fb0eff7597283dd7edfbdba54959cae21d59bcb3fbd597539613b39df8ed866f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ilja82/aisbx/releases/download/v0.56.0.0/aisbx-0.56.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45ba1bacd361e7004e4ab860d75c1b56097e1000c465ba84c1d91671fccc236c"
    end
    on_intel do
      url "https://github.com/ilja82/aisbx/releases/download/v0.56.0.0/aisbx-0.56.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "696cde1260c01ebb0a40961b272dff1a71a409d272a9c0a318938bedc8d4e523"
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
