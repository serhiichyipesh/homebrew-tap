class Shed < Formula
  desc "Clears out what coding agents leave behind, and manages their tools"
  homepage "https://github.com/serhiichyipesh/shed"
  url "https://github.com/serhiichyipesh/shed/releases/download/v1.0.0/Shed.zip"
  sha256 "f8613fe01ee91fffe6302b62424f370730eb842ee46d3b41f9b61d23781a74fa"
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
