class Prosecop < Formula
  desc "Checks identifiers and doc comments against a repository's house style"
  homepage "https://github.com/alfredjeanlab/prosecop"
  url "https://github.com/alfredjeanlab/prosecop/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d95fe083a3e99b88a71a95892fed1c1dd1430f567bd92cc412c01e12273b444c"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage", shell_output("#{bin}/prosecop 2>&1", 1)
  end
end
