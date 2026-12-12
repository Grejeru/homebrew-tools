class PlaywrightMcp < Formula
  desc "Playwright tools for MCP"
  homepage "https://playwright.dev"
  url "https://registry.npmjs.org/@playwright/mcp/-/mcp-0.0.87.tgz"
  sha256 "f5edce9e8ec1bc03bf6450f2923fba1749e4ce9681969a3426a721fcb7fa3033"
  license "Apache-2.0"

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
    assert_path_exists bin/"playwright-mcp"
  end
end
