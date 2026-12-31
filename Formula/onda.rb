class Onda < Formula
  desc "Command-line tool for your agent to work in Onda"
  homepage "https://github.com/onda-learn/onda"
  url "https://github.com/onda-learn/onda/releases/download/v0.20.0/onda-cli-0.20.0.tgz"
  sha256 "48038122acbd072a51b8a7aec033f7d5c0f92123263c2febb2eb594545c6a184"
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
