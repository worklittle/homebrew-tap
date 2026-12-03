class Worklittle < Formula
  desc "Official Worklittle CLI for api.worklittle.com"
  homepage "https://docs.worklittle.com/libraries/cli"
  url "https://docs.worklittle.com/cli/worklittle-1.12.0.tar.gz"
  sha256 "9b597538f725bc129c8d9d6506062c2ac57f8df26a951777dea8fcfe08f75bf4"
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
