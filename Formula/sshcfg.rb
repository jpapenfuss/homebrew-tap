class Sshcfg < Formula
  desc "Terminal UI for ~/.ssh/config"
  homepage "https://github.com/jpapenfuss/sshcfg"
  url "https://github.com/jpapenfuss/sshcfg/releases/download/v0.2.0/sshcfg"
  sha256 "50825bc24a111669452249c61c0e9f25afe3507c835a50d2207f6352f542b3b7"
  license "MIT"

  uses_from_macos "python"

  on_linux do
    depends_on "openssh"
  end

  def install
    bin.install "sshcfg"
  end

  test do
    (testpath/"config").write <<~EOS
      Host web1
        HostName 10.0.0.5
    EOS
    assert_equal "web1", shell_output("#{bin}/sshcfg -F #{testpath}/config --list").strip
    system bin/"sshcfg", "-F", testpath/"config", "--check"
    assert_match version.to_s, shell_output("#{bin}/sshcfg --version")
  end
end
