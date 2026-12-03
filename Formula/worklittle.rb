class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.9.0.tar.gz"
  sha256 "999dd14549b73a2539fc59a0fa60801c05b3c71e6282d3ab85ae1dd82c449fa9"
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
