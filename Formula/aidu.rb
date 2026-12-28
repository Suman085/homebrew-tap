class Aidu < Formula
  desc "Shows what AI apps take on your Mac's disk"
  homepage "https://github.com/Suman085/aidu"
  url "https://github.com/Suman085/aidu/releases/download/v1.0.0/aidu-1.0.0-macos.zip"
  sha256 "0a6f9a29a95547d90043206ca905c92b91ce2648b648b1dba1cfb45283a7bdf3"
  license "GPL-3.0-only"

  depends_on macos: :sequoia

  def install
    bin.install "aidu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aidu --version")
    (testpath/".claude/projects/chat.jsonl").write "x" * 20_000_000
    ENV["CFFIXED_USER_HOME"] = testpath
    assert_match "Claude", shell_output("#{bin}/aidu --share claude")
  end
end
