class Orchestria < Formula
  desc "Tune your headphones across apps. Play and organize your music from the terminal."
  homepage "https://github.com/abdullah-binmadhi/Orchestria"
  version "1.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-arm64.tar.gz"
      sha256 "db5f161e1c70671ce11d2b74b58099753903e32771911a438a5da186bdc981ba"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-x86_64.tar.gz"
      sha256 "c13328549515fcbe68740332286d78c8d2a144c4f1ba170a53bc9f1c33f4c526"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-arm64.tar.gz"
      sha256 "0a06b0bca33ee58016aed13801906dc22164b276b4521a47cd5b3c87631c2079"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-x86_64.tar.gz"
      sha256 "4e0b55853ff611b4a72fb6a1e1a5dd15961f1713163fa7da1b7ef167d17fb027"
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
