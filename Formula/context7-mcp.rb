class Context7Mcp < Formula
  desc "MCP server for Context7 documentation"
  homepage "https://github.com/upstash/context7"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.9.tgz"
  sha256 "292f154d390ac390390de5d4c4a26bc58134c5bcfcc3d68cd551f9564b8edd5d"
  license "MIT"

  livecheck do
    url :stable
    strategy :npm
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_path_exists bin/"context7-mcp"
  end
end
