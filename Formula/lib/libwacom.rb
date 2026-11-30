class Libwacom < Formula
  desc "Library to identify wacom tablets and their model-specific features"
  homepage "https://github.com/linuxwacom/libwacom"
  url "https://github.com/linuxwacom/libwacom/releases/download/libwacom-2.20.1/libwacom-2.20.1.tar.xz"
  sha256 "1749b71f2df795ed4823ff42bb1c46bc98a67d82db6450030736e5a404d75c47"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
    regex(/^libwacom[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/maxim-belkin/xorg"
    manifest_sha256 "369e85eff98c5b44065422ebc629d749fa6227dd65fdf8fc9ab704162444db7a"
    sha256 x86_64_linux: "d68173346fd0769670e2fd04f8ff32965552e740ed4e7f8a4c00d69335cf3780"
  end

  depends_on "meson" => :build
  depends_on "ninja" => :build
  depends_on "pkg-config" => :build
  depends_on "glib"
  depends_on "libevdev"
  depends_on "libgudev"

  def install
    args = std_meson_args + %w[
      -Ddocumentation=disabled
      -Dtests=disabled
    ]

    system "meson", "setup", "build", *args
    system "meson", "compile", "-C", "build"
    system "meson", "install", "-C", "build"
  end

  test do
    assert_path_exists lib/"libwacom.so"
  end
end
