# Miyu 的网页界面：装 GitHub Release 上的 webui-<版本>-macos-aarch64.tar.gz。
# 这个文件是模板，由 `cargo xtask packaging <标签> --sums <SHA256SUMS>` 填好版本、哈希，再推到 tap 仓库 miyu-agent/homebrew-tap。
class MiyuWebui < Formula
  desc "AI assistant that runs on your own computer: the web interface"
  homepage "https://github.com/miyu-agent/miyu"
  url "https://github.com/miyu-agent/miyu/releases/download/v2026.12.3/webui-2026.12.3-macos-aarch64.tar.gz"
  version "2026.12.3"
  sha256 "edd2deb1877f2cee58ad2387a59b46a3924493445502fa9a72dc2c8a39071ca0"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "miyu-core"

  def install
    (share/"miyu/packages/webui").install Dir["*"]
  end

  test do
    assert_path_exists share/"miyu/packages/webui/bin/miyu-web"
  end
end
