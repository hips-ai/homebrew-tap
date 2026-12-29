# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.54"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.54/hi-0.1.54-macos-arm64"
      sha256 "0a1191bbc66f7c3ce14ef31aec1246a82e46a15bbace7d3f860e3d9f9b17c1ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.54/hi-0.1.54-linux-x64"
      sha256 "c41bbcc32d1bd8334ea3b78b7d968f24f7eb720a4a0b12d1b35ee21dcc93a16b"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.54/hi-0.1.54-linux-arm64"
      sha256 "7267c7bf25eede3883b99fd7d549b6cf51f6ca0f9049d0da0540b6aaa5bbfe74"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
