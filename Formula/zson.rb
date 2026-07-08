class Zson < Formula
  desc "Fast command-line tool for querying JSON/NDJSON files using MongoDB syntax"
  homepage "https://github.com/melihbirim/zson"
  url "https://github.com/melihbirim/zson/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "ce3009c38c11b7e6e71715cdcb6db8ece633f2c2c2ede951fcdf94dab5144a5e"
  version "0.2.2"
  
  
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
