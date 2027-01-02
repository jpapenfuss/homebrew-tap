class Sshcfg < Formula
  desc "Terminal UI for ~/.ssh/config"
  homepage "https://github.com/jpapenfuss/sshcfg"
  url "https://github.com/jpapenfuss/sshcfg/releases/download/v0.3.0/sshcfg"
  sha256 "a2b98522a6e808cfa115beb274aca5c614c99961256cc70193e1aea917d142e9"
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
