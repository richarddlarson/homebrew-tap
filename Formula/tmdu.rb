# Written by tmdu's publish workflow for each release (spec 16 §4); changes made here are
# replaced by the next release. Source: https://github.com/richarddlarson/tmdu
class Tmdu < Formula
  desc "Fast terminal disk-usage visualizer with cushion treemaps"
  homepage "https://github.com/richarddlarson/tmdu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.2.0/tmdu-0.2.0-universal-macos.tar.gz"
      sha256 "e3a4f36672eb19c8050b13b3f044e5a8c8ea0352392fb2ae5b2d7d0bc610cd86"
    end
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.2.0/tmdu-0.2.0-universal-macos.tar.gz"
      sha256 "e3a4f36672eb19c8050b13b3f044e5a8c8ea0352392fb2ae5b2d7d0bc610cd86"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.2.0/tmdu-0.2.0-x86_64-linux.tar.gz"
      sha256 "700d31d044e246d02b0d133e259c7c1e3efc6d5871f250ef6d31ba4a29a61b1c"
    end
    on_arm do
      url "https://github.com/richarddlarson/tmdu/releases/download/v0.2.0/tmdu-0.2.0-aarch64-linux.tar.gz"
      sha256 "3e0cbe9cec3e3ed14532378409780242494ee5ac21e99ca481480d524eb0b4d4"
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
