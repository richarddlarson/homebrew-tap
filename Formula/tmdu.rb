# Written by tmdu's publish workflow for each release (spec 16 §4); changes made here are
# replaced by the next release. Source: https://github.com/richarddlarson/tmdu
class Tmdu < Formula
  desc "Fast terminal disk-usage visualizer with cushion treemaps"
  homepage "https://github.com/richarddlarson/tmdu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.1/tmdu-0.1.1-universal-macos.tar.gz"
      sha256 "819e00eb2077bfcbb8fa1b598a0d79640916b1afb307e6a5571a383054b34531"
    end
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.1/tmdu-0.1.1-universal-macos.tar.gz"
      sha256 "819e00eb2077bfcbb8fa1b598a0d79640916b1afb307e6a5571a383054b34531"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.1/tmdu-0.1.1-x86_64-linux.tar.gz"
      sha256 "0bab3003f468007c6bed2e23618f2c91cb45a71713fe9bd139851e7011175966"
    end
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.1.1/tmdu-0.1.1-aarch64-linux.tar.gz"
      sha256 "b0c55b8fd9cfa2aaa0dc32599361b709ac6d4c12dce34f526936448115fb2b46"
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
