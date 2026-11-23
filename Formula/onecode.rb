class Onecode < Formula
  desc "Claude Code experience on any model, as a bundled app"
  homepage "https://github.com/IsuruMaduranga/one-code"
  url "https://registry.npmjs.org/@one-ai/one-code/-/one-code-0.9.0.tgz"
  sha256 "057762b3f4a22c41be9239dde69157820451d5a5d816aa81c67ad1ea939c805e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/onecode --version")
  end
end
