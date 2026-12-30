# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.55"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.55/hi-0.1.55-macos-arm64"
      sha256 "27eaf5ec97d2672d105ea40504be517f8f695c24f9f8370cae9edd9e5040f818"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.55/hi-0.1.55-linux-x64"
      sha256 "13fc36fd712ebd8e8a5963adddc5d2407a734c0348c295cce7960b9b870a2a40"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.55/hi-0.1.55-linux-arm64"
      sha256 "ce9171b590eddd586c7de46e01dc7c9ddb702701585e6c1ed1134a6b78ebcee6"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
