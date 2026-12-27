# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.47"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.47/hi-0.1.47-macos-arm64"
      sha256 "bed39b2ef21b909b2c4669060a5ea79c029afca0f5752a40ab701dd9f91e482d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.47/hi-0.1.47-linux-x64"
      sha256 "8e1176b84d3e0949917f4f3b40a33643d34254cdc543a1c3be8799241e3021e0"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.47/hi-0.1.47-linux-arm64"
      sha256 "a6f31dba83513f90819864b3c95572cf3cca111aec9e13f9053443aa0d22053a"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
