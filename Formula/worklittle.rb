class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.13.0.tar.gz"
  sha256 "f5ba8876c51bf794edd2bf6a94db2676eb75dfa2bc06d1c213b9ffd42fe7ebb3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "worklittle.mjs"
    (bin/"worklittle").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/worklittle.mjs" "$@"
    EOS
    chmod 0755, bin/"worklittle"
    generate_completions_from_executable(bin/"worklittle", "complete", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "worklittle", shell_output("#{bin}/worklittle help")
    assert_match "search", shell_output("#{bin}/worklittle complete -- jobs s")
  end
end
