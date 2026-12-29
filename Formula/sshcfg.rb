class Sshcfg < Formula
  desc "Terminal UI for ~/.ssh/config"
  homepage "https://github.com/jpapenfuss/sshcfg"
  url "https://github.com/jpapenfuss/sshcfg/releases/download/v0.1.0/sshcfg"
  sha256 "ae011573d97bc0b6fb7f244b7be1b1a8e55bd3a7b033619d5abfeff806ca99aa"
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
