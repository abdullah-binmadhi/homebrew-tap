class Orchestria < Formula
  desc "Audiophile Studio System EQ, Mastering Suite & Lossless Music Harvester"
  homepage "https://github.com/abdullah-binmadhi/Orchestria"
  version "1.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-arm64.tar.gz"
      sha256 "84d84b1a25cc0befacc3ec1e87fa9cf330e948892a21fb915d30ca4c350d4b42"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-x86_64.tar.gz"
      sha256 "a7e92ceefb3181215843b9626db84186a4ccd7fdbf74bb166e25d14ae018dcde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-arm64.tar.gz"
      sha256 "42b16b0212647d95bd42e4558becd8f067de1be83a884d7a5eab4fd51c31694e"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-x86_64.tar.gz"
      sha256 "4a11163b9fd841122b281c562a4d90e5446adbb5a7a41d852fe626815a46a9a7"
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
