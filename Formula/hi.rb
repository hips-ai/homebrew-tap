# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.28"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.28/hi-0.1.28-macos-arm64"
      sha256 "a2ef7e2dda1ad1660e1afcd74a213316b7fa09d0e2211374ad392ecd6136550b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.28/hi-0.1.28-linux-x64"
      sha256 "f30a13b63cca0fe2028bd9b1333581f4e2c6794a4a5fb0c5431878f24ce81b7e"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.28/hi-0.1.28-linux-arm64"
      sha256 "dc33dd54df8871967ef1b465847f236df36625d231e8b6ae5e7989e1e41dcb5f"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
