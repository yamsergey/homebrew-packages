class DtaCli < Formula
  desc "DTA: inspect a running Android app's screen and network from the terminal or an agent"
  homepage "https://github.com/yamsergey/dta"
  url "https://github.com/yamsergey/homebrew-packages/releases/download/dta-cli-1.0.0/dta-cli-1.0.0.tar.gz"
  sha256 "967439e65ea40a5cb0fb256165a79252200575f028fc61bf7bb6fc39792ab550"
  license "Apache-2.0"
  version "1.0.0"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"dta").write_env_script libexec/"bin/dta", Language::Java.overridable_java_home_env("21")
  end

  test do
    assert_match "dta 1.0.0", shell_output("#{bin}/dta --version")
  end
end
