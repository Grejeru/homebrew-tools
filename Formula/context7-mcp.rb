class Context7Mcp < Formula
  desc "MCP server for Context7 documentation"
  homepage "https://github.com/upstash/context7"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.8.tgz"
  sha256 "fab50d8b2073e7343ceafdf02c7962f5d5041f519358f7e2031148b8bd3cb8af"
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
