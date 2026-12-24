# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.42"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.42/hi-0.1.42-macos-arm64"
      sha256 "3bc58b71ec5fb3148b760bcf06c1256ddb79864969b3947716f6211938a9e976"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.42/hi-0.1.42-linux-x64"
      sha256 "34d59a6c6a84bb8900f724f7a61a32114afe215985e48da7bc2c96db4cff31da"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.42/hi-0.1.42-linux-arm64"
      sha256 "485702f82504a94e04a52ec8e522b96ad7b2d0e90e9f7c82daa8f6b021cf2e21"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
