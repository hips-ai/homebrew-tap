# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.23"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.23/hi-0.1.23-macos-arm64"
      sha256 "4c6c5d32b9438851b2263617209efb6b1ca7619c416d0353beb1cb96c4b70bdc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.23/hi-0.1.23-linux-x64"
      sha256 "86c3e9748fab47e90921a588c3207f1d39e4d45a578052fed94b9cf665436c8e"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.23/hi-0.1.23-linux-arm64"
      sha256 "7c0534a6df091e55a3244e033cf03a4ee60fb97cc9733803b702f253967dcbb6"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
