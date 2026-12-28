cask "aidu" do
  version "1.0.0"
  sha256 "0a6f9a29a95547d90043206ca905c92b91ce2648b648b1dba1cfb45283a7bdf3"

  url "https://github.com/Suman085/aidu/releases/download/v#{version}/aidu-#{version}-macos.zip"
  name "aidu"
  desc "Shows what AI apps take on your disk"
  homepage "https://github.com/Suman085/aidu"

  depends_on macos: :sequoia

  binary "aidu"

  # No zap stanza required
end
