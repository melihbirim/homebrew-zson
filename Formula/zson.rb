class Zson < Formula
  desc "Fast command-line tool for querying JSON/NDJSON files using MongoDB syntax"
  homepage "https://github.com/melihbirim/zson"
  url "https://github.com/melihbirim/zson/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "e6de708a675e026cb1dcde721af5ab9804e7c6aac0e0c9760468c43dfa31ebbb"
  version "0.2.1"
  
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
