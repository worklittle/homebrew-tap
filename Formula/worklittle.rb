class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.8.0.tar.gz"
  sha256 "e84b40e38c59878679f7f87bad3af5b9caa035ad47b42c5229b2cf86d533c5a2"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "worklittle.mjs"
    (bin/"worklittle").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/worklittle.mjs" "$@"
    EOS
  end

  test do
    assert_match "worklittle", shell_output("#{bin}/worklittle help")
  end
end
