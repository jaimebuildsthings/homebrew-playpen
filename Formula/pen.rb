class Pen < Formula
  desc "Run a coding agent in a locked-down container on a git repo"
  homepage "https://github.com/jaimebuildsthings/playpen"
  url "https://github.com/jaimebuildsthings/playpen/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"
  head "https://github.com/jaimebuildsthings/playpen.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
    # pen finds these at <prefix>/share/playpen, next to its binary.
    (share/"playpen").install "providers.toml", "harnesses", "base", "gateway", "file-fence"
  end

  def caveats
    <<~EOS
      pen runs its agents with Podman, which this formula does not install,
      so that it works with Podman Desktop too. Without it:
        brew install podman
      Then give pen a Podman machine of its own:
        podman machine init playpen --memory 8192 --volume $HOME/Code:$HOME/Code
        podman machine start playpen
    EOS
  end

  test do
    # --help reads providers.toml and lists the harnesses, so it checks that
    # pen finds its files in share/playpen.
    output = shell_output("#{bin}/pen --help")
    assert_match "Usage: pen", output
    assert_match "pi", output
    assert_path_exists share/"playpen/providers.toml"
  end
end
