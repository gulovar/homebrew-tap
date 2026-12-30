# Copyright Gulovar 2026
# SPDX-License-Identifier: GPL-3.0-only

class Gulovar < Formula
  desc "Command-line client for Gulovar"
  homepage "https://github.com/gulovar/cli"
  license "GPL-3.0-only"
  head "https://github.com/gulovar/cli.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/gulovar"
    doc.install "THIRD_PARTY_NOTICES"
    generate_completions_from_executable(bin/"gulovar", "completion")
  end

  test do
    assert_match "gulovar version", shell_output("#{bin}/gulovar version")
    request = shell_output("#{bin}/gulovar chat --dry-run -m Qwen/Qwen3-32B hello")
    assert_equal "hello", JSON.parse(request).dig("messages", 0, "content")
  end
end
