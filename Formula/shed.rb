class Shed < Formula
  desc "Clears out what coding agents leave behind, and manages their tools"
  homepage "https://github.com/serhiichyipesh/shed"
  url "https://github.com/serhiichyipesh/shed/releases/download/v1.1.2/Shed.zip"
  sha256 "3f43986864d770f8cb647e378e60192d3eba88b18a0f69a4d7fd0a54ac669b0e"
  license "MIT"

  depends_on macos: :sequoia

  def install
    # Homebrew steps into the only folder of a zip, which is the app itself.
    (prefix/"Shed.app").install Dir["*"]
    # A script instead of a link, so the app keeps its own name and settings.
    (bin/"shed").write <<~SH
      #!/bin/sh
      exec "#{opt_prefix}/Shed.app/Contents/MacOS/Shed" cli "$@"
    SH
  end

  def caveats
    <<~EOS
      To see Shed in Applications:
        ln -sfn #{opt_prefix}/Shed.app /Applications/Shed.app
    EOS
  end

  test do
    assert_match "shed status", shell_output("#{bin}/shed help")
  end
end
