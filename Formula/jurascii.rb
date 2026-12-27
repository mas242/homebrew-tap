class Jurascii < Formula
  desc "Prehistoric world for your terminal, like asciiquarium but with dinosaurs"
  homepage "https://github.com/mas242/jurascii"
  url "https://registry.npmjs.org/jurascii/-/jurascii-1.0.3.tgz"
  sha256 "04fba4f053ed6572a05d4bca60e3382987f99a3f55061a0948d26b36dec1697b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jurascii --version")
  end
end
