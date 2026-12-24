class DtaCli < Formula
  desc "DTA: inspect a running Android app's screen and network from the terminal or an agent"
  homepage "https://github.com/yamsergey/dta"
  url "https://github.com/yamsergey/homebrew-packages/releases/download/dta-cli-1.0.1/dta-cli-1.0.1.tar.gz"
  sha256 "952a29f1176a96712911d191ea206c24e652146e8123b237e50271d5af3848b6"
  license "Apache-2.0"
  version "1.0.1"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"dta").write_env_script libexec/"bin/dta", Language::Java.overridable_java_home_env("21")
  end

  test do
    assert_match "dta 1.0.1", shell_output("#{bin}/dta --version")
  end
end
