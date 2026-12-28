# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.51"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.51/hi-0.1.51-macos-arm64"
      sha256 "16144671ae8ab9d9e56aaf82c8ae909f85ca87f802f512f2394a5285367099aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.51/hi-0.1.51-linux-x64"
      sha256 "8a5b6ff9600685e687cacc09d8275a93a44bf4262c350cc5cbf6a92fb41abd18"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.51/hi-0.1.51-linux-arm64"
      sha256 "a7f94b34d3d33e66676edd001d26de9ad77f1fabeebfcd0651a4da0e7f6078f2"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
