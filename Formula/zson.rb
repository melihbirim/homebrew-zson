class Zson < Formula
  desc "Fast command-line tool for querying JSON/NDJSON files using MongoDB syntax"
  homepage "https://github.com/melihbirim/zson"
  url "https://github.com/melihbirim/zson/archive/refs/tags/v0.2.3.tar.gz"
  sha256 "5eca3dff3c77251e98bffec10801ace83779a3d7645bce40f4107cac09e1bae9"
  version "0.2.3"
  
  
  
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
