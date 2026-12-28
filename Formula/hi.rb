# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.49"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.49/hi-0.1.49-macos-arm64"
      sha256 "999b9d10a2738710fc10b649386a538b2a79642097e743f0724c0c7244e9be74"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.49/hi-0.1.49-linux-x64"
      sha256 "b79987f82f2273cceba675eacaadf1dea05c4fea39cb770324fe843d09b3e494"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.49/hi-0.1.49-linux-arm64"
      sha256 "65c6fda281df4ca78de1bf1a30b2618a5a4e0e630d91f86614ce940f1b57e69c"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
