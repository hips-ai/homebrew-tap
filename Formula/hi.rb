# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.26"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.26/hi-0.1.26-macos-arm64"
      sha256 "94a974899087a0b963dd9d977c4e641fe5bdc714ba731df110e1ea0c4ee88986"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.26/hi-0.1.26-linux-x64"
      sha256 "f501ba9907718a4ff110bf073a848f9d25425faaaf75c55f8cb843afe0257b03"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.26/hi-0.1.26-linux-arm64"
      sha256 "da7983d019439dc3c52fa0caabbd34218adacaa731c5db05ddbb1fe7633f7e81"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
