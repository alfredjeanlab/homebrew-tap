class Trucker < Formula
  desc "Shares compiled crates between worktrees as a rustc wrapper"
  homepage "https://github.com/alfredjeanlab/trucker"
  url "https://github.com/alfredjeanlab/trucker/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "98e587ba5bf54d15da7b0d80155bcbee75d5dad59a4ee7b62106df69243ec023"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage", shell_output("#{bin}/trucker 2>&1", 2)
  end
end
