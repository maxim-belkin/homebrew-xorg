class IntelGmmlib < Formula
  desc "Intel Graphics Memory Management Library"
  homepage "https://github.com/intel/gmmlib"
  url "https://github.com/intel/gmmlib/archive/refs/tags/intel-gmmlib-22.11.0.tar.gz"
  sha256 "9b06d4c6c9b34d634da4cb6a049c783e5e523055373a40b04a967ed9a4cc7957"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/maxim-belkin/xorg"
    sha256 cellar: :any, x86_64_linux: "19748d310641b4ff7bbe548883a032aa86dbe2ac1c211a173083d5674eb19766"
  end

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args, "-DBUILD_TYPE=release"
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_path_exists lib/"libigdgmm.so"
  end
end
