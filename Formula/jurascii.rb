class Jurascii < Formula
  desc "Prehistoric world for your terminal, like asciiquarium but with dinosaurs"
  homepage "https://github.com/mas242/jurascii"
  url "https://registry.npmjs.org/jurascii/-/jurascii-1.0.4.tgz"
  sha256 "cc991561fffa53c67288ba5165a4b2d4083c29430d24e153686509d14a6583d9"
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
