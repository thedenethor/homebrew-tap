class Arj < Formula
  desc "Open-source ARJ archiver (macOS Apple Silicon port)"
  homepage "https://github.com/thedenethor/arj"
  url "https://github.com/thedenethor/arj/archive/refs/tags/v3.10.22-macos2.tar.gz"
  version "3.10.22"
  sha256 "f4b29b7776212a47b8dd0a9b2ab8e701c44b7e43e5f06f8d2f63320b8f9a2cee"
  license "GPL-2.0-or-later"
  revision 1

  depends_on "autoconf" => :build

  def install
    ENV.deparallelize
    cd "gnu" do
      system "autoconf"
      system "./configure", "--prefix=#{prefix}", "--mandir=#{man}"
    end
    system "make", "prepare"
    system "make"
    system "make", "install"
  end

  test do
    (testpath/"hello.txt").write("hello arj\n")
    system bin/"arj", "a", "test.arj", "hello.txt"
    system bin/"arj", "t", "test.arj"
    mkdir "out"
    system bin/"arj", "x", "-y", "test.arj", "out/"
    assert_equal "hello arj\n", (testpath/"out/hello.txt").read
  end
end
