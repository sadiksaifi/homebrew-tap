class Hdcap < Formula
  desc "HDMI and UVC capture with Apple silicon hardware encoding"
  homepage "https://github.com/sadiksaifi/hdcap"
  url "https://github.com/sadiksaifi/hdcap/releases/download/v0.2.0/hdcap_darwin_arm64.tar.gz"
  version "0.2.0"
  sha256 "783f943082d8c7bb323de74564826dec5dfc345c2a3b9b09b4c635975a4169a4"
  license "GPL-3.0-only"

  depends_on :macos
  depends_on arch: :arm64
  on_macos do
    depends_on macos: :tahoe
  end

  def install
    bin.install "hdcap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hdcap --version")
    assert_match "Capture HDMI and UVC", shell_output("#{bin}/hdcap --help")
  end
end
