# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.53"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.53/hi-0.1.53-macos-arm64"
      sha256 "21543412535027630256d4bb0f3240733c6e5a30fd084098e824e79f91af183a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.53/hi-0.1.53-linux-x64"
      sha256 "302a919365efdae4844172e7a6e5552721c3e197a1de75f4c191364b1e4e4348"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.53/hi-0.1.53-linux-arm64"
      sha256 "a3b200a86150594c29a3f43e978f3abb03414ebc16860b5f80eb06e588c1831a"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
