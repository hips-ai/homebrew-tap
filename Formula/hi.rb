# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.37"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.37/hi-0.1.37-macos-arm64"
      sha256 "faf2c1c29d5d143799ceac1b4d0594d53141ce636052dce4a9c486650fe43358"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.37/hi-0.1.37-linux-x64"
      sha256 "86c5fea64e52efb50fb9f809bc30558d767b4401c253fa9d817b6e681966fc54"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.37/hi-0.1.37-linux-arm64"
      sha256 "52a4006daab475a38d502c72c6e9d39825a358887fd984796369d08fb8a3f59c"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
