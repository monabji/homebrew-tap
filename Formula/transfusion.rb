class Transfusion < Formula
  desc "Local, sub-millisecond, prompt-cache-aware LLM proxy for AI coding agents"
  homepage "https://monabji.github.io/blood-transfusion/"
  version "0.1.0"
  license "Apache-2.0"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monabji/blood-transfusion/releases/download/v0.1.0/transfusion-v0.1.0-linux-aarch64.tar.gz"
      sha256 "e466bbb0fd6adaf77c5c327150f4866e6325c65498acf1f28972bd3d96a25d7a"
    else
      url "https://github.com/monabji/blood-transfusion/releases/download/v0.1.0/transfusion-v0.1.0-linux-x86_64.tar.gz"
      sha256 "d8b61e351169d95ea7040f2dfdf0c14b009fdeab31955f903ea244151b07895f"
    end
  end

  def install
    bin.install "transfusion"
  end

  test do
    assert_match "transfusion", shell_output("#{bin}/transfusion --version")
  end
end
