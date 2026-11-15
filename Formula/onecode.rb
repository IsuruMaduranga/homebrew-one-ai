class Onecode < Formula
  desc "Claude Code experience on any model, as a bundled app"
  homepage "https://github.com/IsuruMaduranga/one-code"
  url "https://registry.npmjs.org/@one-ai/one-code/-/one-code-0.7.0.tgz"
  sha256 "e17e90438d5ed131f183c2196f07bf8a6095ce8e350686c52d9e862b1cfca600"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/onecode --version")
  end
end
