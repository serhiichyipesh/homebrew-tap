class Shed < Formula
  desc "Clears out what coding agents leave behind, and manages their tools"
  homepage "https://github.com/serhiichyipesh/shed"
  url "https://github.com/serhiichyipesh/shed/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ab40be59acb77dcb33431ec8461495087cb131e3a3ccb3e3f95babe526db6819"
  license "MIT"

  depends_on macos: :sequoia

  def install
    system "./build.sh", "app", prefix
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
