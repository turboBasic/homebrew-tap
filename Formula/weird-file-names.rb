class WeirdFileNames < Formula
  desc "Create test fixtures with unusual file names"
  homepage "https://github.com/turboBasic/weird-file-names"
  url "https://github.com/turboBasic/weird-file-names/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "1cb1eb2da34f6564f6298e3857a4da46c27c07e4cf77c44033cb6faaa1a2febb"
  license "MIT"

  def install
    bin.install "bin/weird-file-names"
    (share/"weird-file-names").install Dir["src/*"]
  end

  test do
    destination = testpath/"fixtures"
    system bin/"weird-file-names", destination
    assert_path_exists destination/"normal_file.txt"
    assert_path_exists destination/"file\nwith\nnew lines.txt"

    File.write(destination/"normal_file.txt", "keep this file")
    system bin/"weird-file-names", destination
    assert_equal "keep this file", (destination/"normal_file.txt").read
  end
end
