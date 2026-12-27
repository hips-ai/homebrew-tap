# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.46"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.46/hi-0.1.46-macos-arm64"
      sha256 "4f8c0f66b58a5bb54f90cd9217254dd94e5c98dba55e44f0b9a115d10b1cb165"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.46/hi-0.1.46-linux-x64"
      sha256 "923adee06d72be7ee584ac751f8d40610c743fc311431518038120510d31920b"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.46/hi-0.1.46-linux-arm64"
      sha256 "5665628e3e04e8026db813f885110429abf54f6974d7123cfc2ebaf6b687b11d"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
