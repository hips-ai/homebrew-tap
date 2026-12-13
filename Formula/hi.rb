# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.34"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.34/hi-0.1.34-macos-arm64"
      sha256 "0cb71d3d40d698c14bc6ca5764647dd4933d2665927d8906d60397288d11f636"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.34/hi-0.1.34-linux-x64"
      sha256 "9d48139ef3754181c721ba7a68cf9d6c77c532d57b65d6582f63562c305bf64d"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.34/hi-0.1.34-linux-arm64"
      sha256 "79a13972dbe2da7929ab82797ac1a9b5a75a1a75a5b7df33fa8818e9932e4b57"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
