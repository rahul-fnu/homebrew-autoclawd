class Autoclawd < Formula
  desc "Linear tickets → Claude Code in Docker → PRs"
  homepage "https://github.com/rahul-fnu/autoclawd"
  url "https://registry.npmjs.org/@autoclawd/autoclawd/-/autoclawd-1.0.4.tgz"
  sha256 "5970539c97e0f3990dbd9283c3c6f84e9fc9e69022e0417eb00d31146182cda4"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def post_install
    # Check for Docker and offer to install
    unless quiet_system("docker", "info")
      ohai "Installing Docker Desktop (required for autoclawd)..."
      unless quiet_system("brew", "install", "--cask", "docker")
        opoo "Could not auto-install Docker Desktop."
        ohai "Install manually: brew install --cask docker"
      end
    end
  end

  def caveats
    <<~EOS
      autoclawd requires Docker Desktop. If not already installed, it was
      installed automatically. Open Docker Desktop before running autoclawd:

        open -a Docker

      Quick start:
        autoclawd init        # interactive setup
        autoclawd watch       # start polling Linear for tickets
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/autoclawd --version")
  end
end
