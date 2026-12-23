# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.39"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.39/hi-0.1.39-macos-arm64"
      sha256 "f19a0ae4efdfac831c028011f43ebda13efbcf8b9131c43455f9dce044f5ce36"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.39/hi-0.1.39-linux-x64"
      sha256 "889b591c7f6af6c68a7e282d57e2243329b05af3f1ead04ff57f780defc9c45f"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.39/hi-0.1.39-linux-arm64"
      sha256 "b6d9528f3270e164a58b8455ee5dcb22aa18d06689409897ab7e2d0353cc516d"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
