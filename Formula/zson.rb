class Zson < Formula
  desc "Fast command-line tool for querying JSON/NDJSON files using MongoDB syntax"
  homepage "https://github.com/melihbirim/zson"
  url "https://github.com/melihbirim/zson/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "MIT"
  head "https://github.com/melihbirim/zson.git", branch: "main"

  depends_on "zig" => :build

  def install
    system "zig", "build", "-Doptimize=ReleaseFast", "--prefix", prefix
  end

  test do
    (testpath/"test.ndjson").write('{"name":"Alice","age":30}')
    output = shell_output("#{bin}/zson '{\"age\":{\"$gt\":25}}' #{testpath}/test.ndjson")
    assert_match "Alice", output
  end
end
