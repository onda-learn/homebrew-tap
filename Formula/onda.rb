class Onda < Formula
  desc "Command-line tool for your agent to work in Onda"
  homepage "https://github.com/onda-learn/onda"
  url "https://github.com/onda-learn/onda/releases/download/v0.21.0/onda-cli-0.21.0.tgz"
  sha256 "9b055942d00d6497a0f43ffb5053cd55993e8a7d4708d3aeae6bf31603e0f8df"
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
