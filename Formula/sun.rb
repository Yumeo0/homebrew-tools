class Sun < Formula
  desc "The C++ build system that just works"
  homepage "https://github.com/calamity-inc/Sun"
  url "https://github.com/calamity-inc/Sun/archive/refs/tags/0.5.0.tar.gz"
  sha256 "e8a2b1e07412a008852d3a9faf0074096129ca35cca515bf9c7d6b10e582c262"
  license "MIT"
  head "https://github.com/calamity-inc/Sun.git", branch: "main"

  depends_on "php" => :build

  def install
    # Build the Soup static library
    cd "Sun/vendor/Soup" do
      system "php", "build_lib.php"
    end

    # Compile Sun
    system ENV.cxx,
           "-std=c++17",
           "-fno-rtti",
           "-O3",
           "-ffunction-sections",
           "-fdata-sections",
           "-o", "suncli",
           "Sun/sun.cpp",
           "-ISun/vendor/Soup",
           "Sun/vendor/Soup/libsoup.a",
           "-pthread",
           "-lm",
           "-ldl",
           "-lresolv"

    bin.install "suncli" => "sun"
  end

  test do
    system "#{bin}/sun", "--help"
  end
end
