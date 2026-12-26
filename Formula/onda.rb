class Onda < Formula
  desc "Command-line tool for your agent to work in Onda"
  homepage "https://github.com/onda-learn/onda"
  url "https://github.com/onda-learn/onda/releases/download/v0.14.0/onda-cli-0.14.0.tgz"
  sha256 "d0da53a0916702ac727f7b9be942ef629c4ce4e7b7cbf2d74d0f5342c145b934"
  license :cannot_represent

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"onda").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/dist/main.js" "$@"
    SH
  end

  test do
    assert_match "connect start", shell_output("#{bin}/onda commands")
  end
end
