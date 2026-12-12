# Homebrew formula for hi, HIPS's command-line tool, in the tap
# hips-ai/homebrew-tap (brew install hips-ai/tap/hi). Each release fills in
# the version and the SHA-256 of each build from its signed SHA256SUMS.
class Hi < Formula
  desc "HIPS's command-line tool: sign in, list models, start coding agents on HIPS"
  homepage "https://hips.com"
  version "0.1.33"

  on_macos do
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.33/hi-0.1.33-macos-arm64"
      sha256 "9066db46f5a27fa529ced26333646dea57f452feb26d0083d5bacc7bf715ed69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.33/hi-0.1.33-linux-x64"
      sha256 "1b6b8e041fdf514470482b4fac98c03821b2fcd701f4d199c189e8cc9e444a0f"
    end
    on_arm do
      url "https://github.com/hips-ai/hi-releases/releases/download/v0.1.33/hi-0.1.33-linux-arm64"
      sha256 "4b8712b770ab9f400ab9b281f1da9f718812b0ecaef1593c398fa6d5f5ef560d"
    end
  end

  def install
    bin.install Dir["hi-*"].first => "hi"
  end

  test do
    assert_match "hi #{version}", shell_output("#{bin}/hi --version")
  end
end
