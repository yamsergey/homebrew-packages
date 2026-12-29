class DtaCli < Formula
  desc "DTA: inspect a running Android app's screen and network from the terminal or an agent"
  homepage "https://github.com/yamsergey/dta"
  url "https://github.com/yamsergey/homebrew-packages/releases/download/dta-cli-1.0.3/dta-cli-1.0.3.tar.gz"
  sha256 "038b3d51ec9a2c9e31f1d3505b8c57ff6c67129ece0796aa27d45fea9c6da811"
  license "Apache-2.0"
  version "1.0.3"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    (bin/"dta").write_env_script libexec/"bin/dta", Language::Java.overridable_java_home_env("21")
  end

  test do
    assert_match "dta 1.0.3", shell_output("#{bin}/dta --version")
  end
end
