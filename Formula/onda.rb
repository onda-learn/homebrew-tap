class Onda < Formula
  desc "Command-line tool for your agent to work in Onda"
  homepage "https://github.com/onda-learn/onda"
  url "https://github.com/onda-learn/onda/releases/download/v0.22.0/onda-cli-0.22.0.tgz"
  sha256 "52c530d883c1329b8a58d1b7384230de37e7ebeb0a7813a8053ea12d30b79d71"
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
