# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.29"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.29/hi-0.1.29-macos-arm64"
      sha256 "38e60fabc308ec3c0a0b55d9279fa3559c5224fdd4c07794b07312219a515275"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.29/hi-0.1.29-linux-x64"
      sha256 "71669a35b3e519336023395255ca4b39000c9d6c28a406be9e278fef74901be2"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.29/hi-0.1.29-linux-arm64"
      sha256 "ce7f6910752a97c70580d5816eca60df539910bf3f14a854308695c1794a1324"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
