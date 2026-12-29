class Onda < Formula
  desc "Command-line tool for your agent to work in Onda"
  homepage "https://github.com/onda-learn/onda"
  url "https://github.com/onda-learn/onda/releases/download/v0.17.0/onda-cli-0.17.0.tgz"
  sha256 "2fd1d50270a18d944e9353d5a5da0ff9b76654b655edc80024db6808a448288c"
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
