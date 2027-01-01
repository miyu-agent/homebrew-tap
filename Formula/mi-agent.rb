# 由 tools/pkg.py fill 照 packaging/homebrew/mi-agent.rb.in 填好版本和校验和，请不要手工修改填出来的这一份。
#
# version 一行必须写：不写的话 Homebrew 从下载地址里猜，`…-linux-x86_64.tar.gz` 会被猜成 86.64。
class MiAgent < Formula
  desc "Extremely lightweight yet user-friendly TUI agent harness for everyday work"
  homepage "https://github.com/miyu-agent/mi"
  version "2027.1.0"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.0/mi-agent-2027.1.0-macos-aarch64.tar.gz"
      sha256 "4fef1a094f6829d96ae9a55a6283b592c829052410cefc16508e15844dd6c5e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.0/mi-agent-2027.1.0-linux-x86_64.tar.gz"
      sha256 "f5a1219ee22b6455586d4776b982bbd10c1eb9318f8e28f82d25f1beeaf9a31a"
    end

    on_arm do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.0/mi-agent-2027.1.0-linux-aarch64.tar.gz"
      sha256 "e464f0748ab7eefb824bca6d85797a8cd3e9ac65185eefabc0744f618deae9e4"
    end
  end

  # 三个程序要在同一个目录里，旧的命令 litemiyu 是指到 mi 的链接；联网的脚本 tools/web，程序在 bin 旁边的 ../share/mi-agent/tools 里找。
  def install
    bin.install "mi", "mi-config", "mi-mcp"
    bin.install_symlink "mi" => "litemiyu"
    pkgshare.install "tools"
    prefix.install "LICENSE", "THIRD-PARTY-LICENSES.txt"
    (prefix/"core").install "core/LICENSE"
  end

  test do
    assert_equal "mi #{version}", shell_output("#{bin}/mi --version").strip
    assert_equal "mi #{version}", shell_output("#{bin}/litemiyu --version").strip
    assert_match version.to_s, shell_output("#{bin}/mi config --version")
    system bin/"mi", "mcp", "--help"
  end
end
