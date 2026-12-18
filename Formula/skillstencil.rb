class Skillstencil < Formula
  desc "Preview and sync project rules for coding agents"
  homepage "https://github.com/torisKR/skillstencil"
  url "https://github.com/torisKR/skillstencil/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "044fab8d587c901845a66fed624da402a744ca9969a4ec2578c88685a72bd3b9"
  license "MIT"

  depends_on "rust" => :build

  deny_network_access!

  def install
    system "cargo", "install", *std_cargo_args, "--offline"
  end

  test do
    exe = bin/"skillstencil"
    assert_match "skillstencil #{version}", shell_output("#{exe} --version")
    project = testpath/"project"
    project.mkpath
    cd project do
      assert_match "Usage: skillstencil", shell_output(exe.to_s)
      refute_path_exists project/".skillstencil"
      output = shell_output("#{exe} connect")
      assert_match "nothing written", output
      refute_path_exists project/".agents"
      refute_path_exists project/".claude"
      system exe, "connect", "--apply"
      assert_path_exists project/".agents/skills/skillstencil-setup/agents/openai.yaml"
      assert_path_exists project/".claude/skills/skillstencil-setup/SKILL.md"
    end
  end
end
