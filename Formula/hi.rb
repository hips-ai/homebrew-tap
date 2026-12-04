# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.25"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.25/hi-0.1.25-macos-arm64"
      sha256 "048a964afa7d7d5ac80cf8e6dcd32d486b6d55c82b46c6346b991c477447ad1e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.25/hi-0.1.25-linux-x64"
      sha256 "db3c32895776ebab097ede806beace241d90ab2614a6ed6a5052d44282688844"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.25/hi-0.1.25-linux-arm64"
      sha256 "5f3166078c3a9d592be188196f75e58c6a900b16cc9c477a7a91c3ec05f9d694"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
