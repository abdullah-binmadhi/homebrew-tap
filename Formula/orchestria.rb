class Orchestria < Formula
  desc "Audiophile Studio System EQ, Mastering Suite & Lossless Music Harvester"
  homepage "https://github.com/abdullah-binmadhi/Orchestria"
  version "1.3.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-arm64.tar.gz"
      sha256 "a14bb1508be28570b1d43999a99f3243b125a7ad0cd3c8eb8b8148cdfacf0e68"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-macos-x86_64.tar.gz"
      sha256 "33aeea8d52ba069fda802765c2eaf1df0b7737d411dcbb9d58f224b479ee3e56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-arm64.tar.gz"
      sha256 "f7b884d2a5f5ef6df5412b4f37611b453edc8daa9d0584ba8e73798b2a3bd49c"
    else
      url "https://github.com/abdullah-binmadhi/Orchestria/releases/download/v#{version}/orchestria-linux-x86_64.tar.gz"
      sha256 "2ccbf410391a3f078117a50e6ba650985d4d40b643bf452c4343cf3bcde22e2e"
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
