class Arj < Formula
  desc "Open-source ARJ archiver (macOS Apple Silicon port)"
  homepage "https://github.com/thedenethor/arj"
  url "https://github.com/thedenethor/arj/archive/refs/tags/v3.10.22-macos1.tar.gz"
  version "3.10.22"
  sha256 "da822cc3e440f06e54c8938e13309fddb52f106a9fd75fda7a6409b16edfbfb8"
  license "GPL-2.0-or-later"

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
