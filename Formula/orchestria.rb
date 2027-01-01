class Orchestria < Formula
  desc "Tune your headphones across apps. Play and organize your music from the terminal."
  homepage "https://github.com/abdullah-binmadhi/Orchestria"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-arm64.tar.gz"
      sha256 "8105a8120f34f78143df1956cd9b33e8fc6400d39b4aea1042235290a3d696b6"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-x86_64.tar.gz"
      sha256 "88d2818da1a84b0c92b045c6751fa693e9485c0c4197ebf74411e50486c4af34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-arm64.tar.gz"
      sha256 "0fca65bc6ba7c46e4fe53d20d6436e1b01d80aef5aed1ececa1bcbf4fb915cdf"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-x86_64.tar.gz"
      sha256 "a206af4230a76776b265be9aa565f7ec5efb761c50d38b3722b86ef08e08ebc0"
    end
  end

  depends_on "ffmpeg" => :recommended

  def install
    bin.install "orchestria"
    pkgshare.install "OrchestriaAudio.driver" if File.exist?("OrchestriaAudio.driver")
  end

  def caveats
    <<~EOS
      Launch Orchestria by running:
        orchestria

      Run a full audio & install check anytime with:
        orchestria doctor

      On macOS, the First-Run Setup Wizard will automatically guide you through
      enabling the zero-dot System-Wide Sound Engine via Touch ID / Password
      with no manual terminal sudo required.
    EOS
  end

  test do
    assert_match "orchestria #{version}", shell_output("#{bin}/orchestria --version")
  end
end
