# Written by tmdu's publish workflow for each release (spec 16 §4); changes made here are
# replaced by the next release. Source: https://github.com/richarddlarson/tmdu
class Tmdu < Formula
  desc "Fast terminal disk-usage visualizer with cushion treemaps"
  homepage "https://github.com/richarddlarson/tmdu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.3/tmdu-0.1.3-universal-macos.tar.gz"
      sha256 "12449184dcc1d6216297919c0a5cd8444220c9ee6cf3aec3ca905e91763463ee"
    end
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.3/tmdu-0.1.3-universal-macos.tar.gz"
      sha256 "12449184dcc1d6216297919c0a5cd8444220c9ee6cf3aec3ca905e91763463ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.3/tmdu-0.1.3-x86_64-linux.tar.gz"
      sha256 "cd391525852c4fe5b13f6daa57f424452e3983fadd94fd4ab265ffa5545ae5ca"
    end
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.3/tmdu-0.1.3-aarch64-linux.tar.gz"
      sha256 "e2764bd7c5630b4a7ad9c07d73e174ac4af0f5c8366640ceb70992b72a5e3d58"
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
