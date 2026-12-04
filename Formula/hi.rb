# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.24"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.24/hi-0.1.24-macos-arm64"
      sha256 "f9c67c77b946ec137ad52a9d20f0b59e464d7e1ca8940e45a22bea15a07cd87e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.24/hi-0.1.24-linux-x64"
      sha256 "6d4add154f792ef2c81dd5bd508e8d4e122fb267a5b6614961d8a7492867e80e"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.24/hi-0.1.24-linux-arm64"
      sha256 "abc169541f0baccfef78da3945baa91cae48a1f911531b0289a98e50bbf98fb1"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
