class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.7.0.tar.gz"
  sha256 "c2079883b25d55181c5014d61e8272fc68696e8b5935a122d9b8f3798f7ea17b"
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
