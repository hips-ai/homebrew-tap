# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.52"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.52/hi-0.1.52-macos-arm64"
      sha256 "b406180e68d3bac41509eec8727db91ee8745428fefe575644f817f16f825866"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.52/hi-0.1.52-linux-x64"
      sha256 "2370c10b3bccc44b191f91b80e6bb64f019d5457af7fcbf831b261787ecb9af2"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.52/hi-0.1.52-linux-arm64"
      sha256 "1d17aa2767e5cdda0caf9ca18923ac5a3429e2193134209abcdff6539370fde9"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
