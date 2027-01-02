# 由 tools/pkg.py fill 照 packaging/homebrew/mi-agent.rb.in 填好版本和校验和，请不要手工修改填出来的这一份。
#
# version 一行必须写：不写的话 Homebrew 从下载地址里猜，`…-linux-x86_64.tar.gz` 会被猜成 86.64。
class MiAgent < Formula
  desc "Extremely lightweight yet user-friendly TUI agent harness for everyday work"
  homepage "https://github.com/miyu-agent/mi"
  version "2027.1.1"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.1/mi-agent-2027.1.1-macos-aarch64.tar.gz"
      sha256 "f018cbda9260228cd0e5e7657fbc965442666f9f31cce2541fc1a740030f5fe1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.1/mi-agent-2027.1.1-linux-x86_64.tar.gz"
      sha256 "e55efa0d9ce4c7b74d585ce1130c85c2e797b683329ea5026b4a52dd709ca37c"
    end

    on_arm do
      url "https://github.com/miyu-agent/mi/releases/download/v2027.1.1/mi-agent-2027.1.1-linux-aarch64.tar.gz"
      sha256 "45cc179a620e1de5d0f2a42697b005f951a136f4b64a2c52da7ea67097be2a8b"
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
