# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.57"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.57/hi-0.1.57-macos-arm64"
      sha256 "46752e005d9079acf07ddc14fb9fc90e452a6d62179ead8159291c5c041963d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.57/hi-0.1.57-linux-x64"
      sha256 "55057b036d634667ca699d54a0a134041561c0748173bbc1c690083378cb73c5"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.57/hi-0.1.57-linux-arm64"
      sha256 "1dd9999914494dcf3202c12fb18d484a2e2b9eafc4b323f172bd5c628b675e34"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
