class Mustty < Formula
  desc "Distraction-free Markdown writer for the terminal"
  homepage "https://github.com/joyqi/mustty"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joyqi/mustty/releases/download/v0.1.9/mustty-aarch64-apple-darwin.tar.gz"
      sha256 "f15f1e42b1c8950da5019c41c0eab10166c6a507267dc8bebb444d8ccd5222f1"
    end
    on_intel do
      url "https://github.com/joyqi/mustty/releases/download/v0.1.9/mustty-x86_64-apple-darwin.tar.gz"
      sha256 "2607d06780e0abc2fc593cfbc39ad3be12b2a088992d3895d1df9757387bbead"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joyqi/mustty/releases/download/v0.1.9/mustty-aarch64-unknown-linux-musl.tar.gz"
      sha256 "507d65a0f116975e75959b7e33d0e4079070ce4e1da8afb551d1ccc26cad1d56"
    end
    on_intel do
      url "https://github.com/joyqi/mustty/releases/download/v0.1.9/mustty-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3d71c30ecf84754760aae04b55cd848f40f56f6d226fdd64bcc9d6af31363bd"
    end
  end

  def install
    bin.install "mustty"
  end

  test do
    assert_match "mustty #{version}", shell_output("#{bin}/mustty --version")
  end
end
