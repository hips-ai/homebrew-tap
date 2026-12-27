# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.43"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.43/hi-0.1.43-macos-arm64"
      sha256 "b388e8df5495b57dc32409747e5bdf751d32a9bb49f2cf989ea2a0f5fcd5f6b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.43/hi-0.1.43-linux-x64"
      sha256 "44eda53830de20aa0f882cd29dc726e4df04e33cbf6bedc1a4fe1eec4dfe9b9b"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.43/hi-0.1.43-linux-arm64"
      sha256 "2e900376568277304ced494198a0bd051e5331535dae1dd70177395c9f2003c2"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
