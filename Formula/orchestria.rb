class Orchestria < Formula
  desc "Audiophile Studio System EQ, Mastering Suite & Lossless Music Harvester"
  homepage "https://github.com/abdullah-binmadhi/Orchestria"
  version "1.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-arm64.tar.gz"
      sha256 "d751a9caeb9594d2ca72c6ba6aefe79cdf4c16aaee35f27a5bba3759d5f3e6d0"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-x86_64.tar.gz"
      sha256 "b37ff9fbf47d16b0bd0e3a5745c9ce476c066331e596a6483686bd42b31f548a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-arm64.tar.gz"
      sha256 "70e7efb30967b54b9a01656efb211e22d4d6a5227adab019d2afee72d9f9fa52"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-x86_64.tar.gz"
      sha256 "9763e7a572ba9de55a37725c8f005742d64afdaabef9e9be5ba84c0858b712bb"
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
