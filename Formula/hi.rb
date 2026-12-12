# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.30"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.30/hi-0.1.30-macos-arm64"
      sha256 "1229d69862157886ad75955d4968ddf38cea29fc072648bbc53af252dc7e5300"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.30/hi-0.1.30-linux-x64"
      sha256 "5401290b7a0b189b0edd337376ee198c787c25fd606c3553f8cfb6e1349e7021"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.30/hi-0.1.30-linux-arm64"
      sha256 "811f56ade0b56ba89fdd499670144c05f1d02ec9af4d464512b548119626bea6"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
