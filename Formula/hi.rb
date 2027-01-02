# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.58"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.58/hi-0.1.58-macos-arm64"
      sha256 "2deab4a48375dc2a98c02aafadddac2d7595418cb0146205dc333e8e427f28db"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.58/hi-0.1.58-linux-x64"
      sha256 "7df2a8b85701cdc004fd28bce9fc1e1d8e844ee315af68d6cb7af3e2bf8f5b13"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.58/hi-0.1.58-linux-arm64"
      sha256 "64ce96fb43a9df493bed9798c6368a96c5f2f8b036b77c8b043186b69c9ca33e"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
