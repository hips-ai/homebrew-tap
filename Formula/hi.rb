# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.36"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.36/hi-0.1.36-macos-arm64"
      sha256 "278e13de43c92b3e9596b52d30b831d2de5bb11e778b0cc0ef851671ceb83c0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.36/hi-0.1.36-linux-x64"
      sha256 "9cfd6067b23fbc5d760e70f6d624d9674d6bdfefba0cc7fc08423e9f257085ac"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.36/hi-0.1.36-linux-arm64"
      sha256 "b885bf46ccb8df8847633ce8b0ea8c522b9a5d25eeedf5e24233c53a0c4c93e0"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
