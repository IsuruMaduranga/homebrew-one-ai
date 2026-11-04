class Onecode < Formula
  desc "Claude Code experience on any model, as a bundled app"
  homepage "https://github.com/IsuruMaduranga/one-code"
  url "https://registry.npmjs.org/@one-ai/one-code/-/one-code-0.6.0.tgz"
  sha256 "c50230c9a9926836959f882433336d0fcc6afed2223724a619998fe383ab2a26"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/onecode --version")
  end
end
