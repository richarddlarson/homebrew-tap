# Written by tmdu's publish workflow for each release (spec 16 §4); changes made here are
# replaced by the next release. Source: https://github.com/richarddlarson/tmdu
class Tmdu < Formula
  desc "Fast terminal disk-usage visualizer with cushion treemaps"
  homepage "https://github.com/richarddlarson/tmdu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.2/tmdu-0.1.2-universal-macos.tar.gz"
      sha256 "1f1cfe429848812fdcb1a8ef2ff1193d0e9bba4e171161da873b7f134b3c23de"
    end
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.2/tmdu-0.1.2-universal-macos.tar.gz"
      sha256 "1f1cfe429848812fdcb1a8ef2ff1193d0e9bba4e171161da873b7f134b3c23de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.2/tmdu-0.1.2-x86_64-linux.tar.gz"
      sha256 "18ddaaac0baeae3a1a6e86f6c586f5c766918b787a0a5eaddfea447b078847a7"
    end
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.2/tmdu-0.1.2-aarch64-linux.tar.gz"
      sha256 "547e23634a0213cdad36e622783212937db17ed153eb07e1853089a1dc25cc52"
    end
  end

  def install
    bin.install "tmdu"
    man1.install "tmdu.1"
    bash_completion.install "completions/tmdu.bash" => "tmdu"
    zsh_completion.install "completions/_tmdu"
    fish_completion.install "completions/tmdu.fish"
  end

  test do
    assert_match "tmdu #{version}", shell_output("#{bin}/tmdu --version")
    (testpath/"tree/hello.txt").write "hello"
    assert_match "\"name\":\"hello.txt\"", shell_output("#{bin}/tmdu --json #{testpath}/tree")
  end
end
