# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.32"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.32/hi-0.1.32-macos-arm64"
      sha256 "5e31661ab54514aead25c627bc48f074af66d8b709fc2b95700012b39ccf897b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.32/hi-0.1.32-linux-x64"
      sha256 "e8d990e9556fe21056865e04bc5be3595f5fa681fb35af0daa3770708e03fb7d"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.32/hi-0.1.32-linux-arm64"
      sha256 "3420584de694f0af8753b69a1543e5ac25cc6c538f576ca8f6f8da977a3ce09b"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
