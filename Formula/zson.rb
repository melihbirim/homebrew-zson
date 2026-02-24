class Zson < Formula
  desc "Fast command-line tool for querying JSON/NDJSON files using MongoDB syntax"
  homepage "https://github.com/melihbirim/zson"
  url "https://github.com/melihbirim/zson/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b7d414cde92e82a1ff63e1b5793b13bbd450943c7f60b25018215e15d1d56877"
  version "0.2.0"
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
