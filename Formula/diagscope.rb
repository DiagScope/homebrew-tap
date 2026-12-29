class Diagscope < Formula
  desc "Static analyzer for Java/Kotlin projects — finds code that goes blind when things break"
  homepage "https://github.com/DiagScope/diagscope"
  url "https://github.com/DiagScope/releases/releases/download/v0.1.9/diagscope-0.1.9.jar"
  sha256 "afaa187f9a297bcdd250a00eefa522d6b89a2a1086af990da96ad18df39e5f6b"
  version "0.1.9"
  license "Apache-2.0"

  depends_on "openjdk@17"

  def install
    libexec.install "diagscope-#{version}.jar"
    bin.write_jar_script libexec/"diagscope-#{version}.jar", "diagscope",
                         java_version: "17"
  end

  test do
    assert_match "DiagScope", shell_output("#{bin}/diagscope --version 2>&1")
  end
end
