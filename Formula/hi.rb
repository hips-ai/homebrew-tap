# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.35"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.35/hi-0.1.35-macos-arm64"
      sha256 "d0610171709eb3bb16d563e1528c78b5c2f7e86e9f57672fd945006c956b66eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.35/hi-0.1.35-linux-x64"
      sha256 "bc70515a929f29d27e8f1c4a4efc86a45d730a5d3226c775f8af36894736f752"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.35/hi-0.1.35-linux-arm64"
      sha256 "f0725c7653c58200ab29e3f41fe0243ab65b3f4536dd2260a12ea5e8f8f13cc7"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
