# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.56"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.56/hi-0.1.56-macos-arm64"
      sha256 "f358903e067f697aa00f61d90f9bdaa80402953677d67c10d4b48b052af2c384"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.56/hi-0.1.56-linux-x64"
      sha256 "a1405c2e9b3ee4ad7ad3482b01be5d48ac20f4d5c052f2500b4c9912724f1571"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.56/hi-0.1.56-linux-arm64"
      sha256 "6539817e9798f4c4b27822702b724d18cd4e5dda08dac39a11cd05c864fb25ff"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
