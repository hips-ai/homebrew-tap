# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.50"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.50/hi-0.1.50-macos-arm64"
      sha256 "f0213db982838ce385c689efbd2371a492455490169427249eeca2428fff6cb9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.50/hi-0.1.50-linux-x64"
      sha256 "74a4b76f2d6485899c9ea072a32a064c6073dbeebb2d12007753de3e259c39ee"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.50/hi-0.1.50-linux-arm64"
      sha256 "3ebef86e97d62cd1e6b6d0fe73d235a096892cb873bc7b3f5945399671d6521f"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
