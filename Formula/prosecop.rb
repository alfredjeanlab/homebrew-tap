class Prosecop < Formula
  desc "Checks identifiers and doc comments against a repository's house style"
  homepage "https://github.com/alfredjeanlab/prosecop"
  url "https://github.com/alfredjeanlab/prosecop/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "d8264f828b98303768a619dc0565e14579dff8f4c4260ad03b07052839a8972c"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage", shell_output("#{bin}/prosecop 2>&1", 1)
  end
end
