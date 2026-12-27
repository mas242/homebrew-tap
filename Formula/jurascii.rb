class Jurascii < Formula
  desc "Prehistoric world for your terminal, like asciiquarium but with dinosaurs"
  homepage "https://github.com/mas242/jurascii"
  url "https://registry.npmjs.org/jurascii/-/jurascii-1.0.2.tgz"
  sha256 "8ae93dce79a929783d600ea6a3cca4b503c14ed312a7f8b4188068ab24181619"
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
