# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.40"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.40/hi-0.1.40-macos-arm64"
      sha256 "8fad4f74931079c0fca1bbc7a1c7f251629140147f47526532dda7a2b556f9ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.40/hi-0.1.40-linux-x64"
      sha256 "c7496ab6b6d1d06305851e5dda96c9e7edcea223a2a7eb7e75df3c3d0ad08bdc"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.40/hi-0.1.40-linux-arm64"
      sha256 "e7ab2c76532ece092a2e947faac2e3f363d7422e1ec98d4641bd0342f43e799e"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
