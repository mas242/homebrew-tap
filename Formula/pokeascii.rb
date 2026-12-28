class Pokeascii < Formula
  desc "World of wild ASCII critters to catch in your terminal"
  homepage "https://github.com/mas242/pokeascii"
  url "https://registry.npmjs.org/pokeascii/-/pokeascii-1.0.0.tgz"
  sha256 "e736c43170d04b07c6f58105efc07c6823326240eecb6a366df4813dc420e8eb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pokeascii --version")
  end
end
