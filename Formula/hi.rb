# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.41"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.41/hi-0.1.41-macos-arm64"
      sha256 "752c1ebd4aa583366b1937a82988f60be3b891aad6322ffac6fcec4a98128137"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.41/hi-0.1.41-linux-x64"
      sha256 "8448eb168ce49914d84e14984256b25df9c141305cd514430ddf3037a239b45c"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.41/hi-0.1.41-linux-arm64"
      sha256 "8e103275f35ea2cf83829d83586e6df55763cfb123d28f0f5926f87f2f838212"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
