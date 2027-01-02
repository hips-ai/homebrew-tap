# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.59"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.59/hi-0.1.59-macos-arm64"
      sha256 "5d00eb6150b4141384a535308906513d1eca6ab8ed6e0e41265bb0cd13ef16c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.59/hi-0.1.59-linux-x64"
      sha256 "9fee57bffed1326b61cd64618bbf3775126623649525f7b6ac2ffe1be00e0ab5"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.59/hi-0.1.59-linux-arm64"
      sha256 "46b914d82123e757b4420f83b27dc4e9cc9a3ef7d72cd2a9fcd35131f02b6ca6"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
