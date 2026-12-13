# Written by tmdu's publish workflow for each release (spec 16 §4); changes made here are
# replaced by the next release. Source: https://github.com/richarddlarson/tmdu
class Tmdu < Formula
  desc "Fast terminal disk-usage visualizer with cushion treemaps"
  homepage "https://github.com/richarddlarson/tmdu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.3.0/tmdu-0.3.0-universal-macos.tar.gz"
      sha256 "5bec0601954b22743a88fb83832b0404c51ef0ed50dbae41190f6848826bdf88"
    end
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.3.0/tmdu-0.3.0-universal-macos.tar.gz"
      sha256 "5bec0601954b22743a88fb83832b0404c51ef0ed50dbae41190f6848826bdf88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.3.0/tmdu-0.3.0-x86_64-linux.tar.gz"
      sha256 "efe14c65d3b22fc73c373ce3ab0892877bcc23a981c7e3ef5cc1b97a1709ad9b"
    end
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.3.0/tmdu-0.3.0-aarch64-linux.tar.gz"
      sha256 "2867450a1c104d498381c0fe545ba092c76d5cd1e4cd072957295f5fbbce4509"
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
