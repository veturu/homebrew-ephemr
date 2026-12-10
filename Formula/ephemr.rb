class Ephemr < Formula
  desc "Publish ephemeral static sites from the command line"
  homepage "https://ephemr.io"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-darwin-arm64"
      sha256 "becce24a30459bf2e418f5d05fe3ffdd4a9003253aba31f08b521a6cab5a0990"
    else
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-darwin-amd64"
      sha256 "5eb53c369eebb527074c61b600a1b3dc1bdae785ed1c0e45073f4ab94c85124e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-linux-arm64"
      sha256 "8c2f4bfa366db72c619291bb772693d5bac907573ee7bb998a0fc3de85318801"
    else
      url "https://github.com/veturu/homebrew-ephemr/releases/download/v0.2.1/ephemr-linux-amd64"
      sha256 "3d1593393be68e33cb66a6044a9e8c7f15414e2a9f12a3c43d140eb6a68938d2"
    end
  end

  def install
    bin.install Dir["ephemr-*"].first => "ephemr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ephemr version")
  end
end
