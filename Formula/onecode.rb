class Onecode < Formula
  desc "Claude Code experience on any model, as a bundled app"
  homepage "https://github.com/IsuruMaduranga/one-code"
  url "https://registry.npmjs.org/@one-ai/one-code/-/one-code-0.5.0.tgz"
  sha256 "6fd3b8a43fc7c15ce0262ad14682dbefc169ed6071fc5e98f9f067cc063a3ad0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/onecode --version")
  end
end
