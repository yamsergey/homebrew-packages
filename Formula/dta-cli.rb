class DtaCli < Formula
  desc "DTA: inspect a running Android app's screen and network from the terminal or an agent"
  homepage "https://github.com/yamsergey/dta"
  url "https://github.com/yamsergey/homebrew-packages/releases/download/dta-cli-1.0.2/dta-cli-1.0.2.tar.gz"
  sha256 "f3c4b03be411185f4e672604a5a04cff1551940e08390bf7d8afb26c11f6740b"
  license "Apache-2.0"
  version "1.0.2"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"dta").write_env_script libexec/"bin/dta", Language::Java.overridable_java_home_env("21")
  end

  test do
    assert_match "dta 1.0.2", shell_output("#{bin}/dta --version")
  end
end
