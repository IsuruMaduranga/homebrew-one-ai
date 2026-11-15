class Onecode < Formula
  desc "Claude Code experience on any model, as a bundled app"
  homepage "https://github.com/IsuruMaduranga/one-code"
  url "https://registry.npmjs.org/@one-ai/one-code/-/one-code-0.8.0.tgz"
  sha256 "cd5e64ac45bfb6c132bd44b989cef74ec0e6cf71474e7c499881c3e384f5e9a7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/onecode --version")
  end
end
