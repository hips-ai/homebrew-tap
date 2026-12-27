# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.48"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.48/hi-0.1.48-macos-arm64"
      sha256 "73ff4e80046b69a496768ffdcb16007d2d9da19cb603cac43de05fa6bbbb4457"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.48/hi-0.1.48-linux-x64"
      sha256 "7d94823557d4ff22721c003e4adf7cd2dfccf1283631b936bf27c745e9231597"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.48/hi-0.1.48-linux-arm64"
      sha256 "8ac7cc10b01154b2464f4b37c4415d31d7ff44467a3c573a81434ae0233bd631"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
