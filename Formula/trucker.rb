class Trucker < Formula
  desc "Shares compiled crates between worktrees as a rustc wrapper"
  homepage "https://github.com/alfredjeanlab/trucker"
  url "https://github.com/alfredjeanlab/trucker/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "6b4919fd9d6bf32bc6fe00a497aebcb2cfe61f570c3f0a9b3eeab8efd7b7baa4"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage", shell_output("#{bin}/trucker 2>&1", 2)
  end
end
