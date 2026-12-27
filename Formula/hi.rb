# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.45"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.45/hi-0.1.45-macos-arm64"
      sha256 "0efc861a8daca02ac477450a3b8b8c13621dcf6c05abb34297db7254462db85a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.45/hi-0.1.45-linux-x64"
      sha256 "84224482964b5af856a09d417c4f9e7fe25b646d6527d1aa99f66639270658f4"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.45/hi-0.1.45-linux-arm64"
      sha256 "7461814b035c80cf518b257fd2693414b10eedcf62ff3a5ffe7f454aa1bcd6c0"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
