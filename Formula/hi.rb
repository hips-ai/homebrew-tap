# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.27"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.27/hi-0.1.27-macos-arm64"
      sha256 "8536bc05f8e18903850077b8bf47c8b69ca5ac2593bfcd5c33787e1220a1360b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.27/hi-0.1.27-linux-x64"
      sha256 "7c7e66cd62999f8098d23527b05f86ce095563cda01571931c66c95d7bc2c01f"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.27/hi-0.1.27-linux-arm64"
      sha256 "83731d603e60572eef17dfbde061ef9da2d2d920f0942c88ad7a8974326e0b9a"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
