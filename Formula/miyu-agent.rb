# Miyu 的终端版（施工 RL-5；施工 RL-12 改成终端版）：只依赖核心、终端两个 formula。要网页、托盘的装桌面版的 cask
# miyu-agent-desktop（就是 dmg 里那个 Miyu.app）。
# Homebrew 的 formula 一定要有一个下载：用这一版的 SHA256SUMS（小，哈希由 `cargo xtask packaging` 照本地那份算），装进文档目录。
# 这个文件是模板，由 `cargo xtask packaging <标签> --sums <SHA256SUMS>` 填好，再推到 tap 仓库 miyu-agent/homebrew-tap。
class MiyuAgent < Formula
  desc "AI assistant that runs on your own computer: core and terminal interface"
  homepage "https://github.com/miyu-agent/miyu"
  url "https://github.com/miyu-agent/miyu/releases/download/v2026.11.0-rc.6/SHA256SUMS"
  version "2026.11.0-rc.6"
  sha256 "4e2be89f773f8e71e0d1bcde90b96d68f8eb4d458119a12a10ad57489585bb83"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "miyu-core"
  depends_on "miyu-tui"

  def install
    doc.install "SHA256SUMS"
  end

  def caveats
    <<~EOS
      The web interface and the tray app come with the desktop edition:
        brew install --cask miyu-agent/tap/miyu-agent-desktop
    EOS
  end

  test do
    miyu = formula_opt_bin("miyu-core")/"miyu"
    assert_equal "miyu #{Formula["miyu-core"].version}", shell_output("#{miyu} --version").strip
  end
end
