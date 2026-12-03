class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.13.1.tar.gz"
  sha256 "d0ac19ec5aad8150aff97d6c520638e8030c2fad9ba88b31cd3005878519958f"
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
