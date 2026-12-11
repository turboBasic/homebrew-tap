class WeirdFileNames < Formula
  desc "Create test fixtures with unusual file names"
  homepage "https://github.com/turboBasic/weird-file-names"
  url "https://github.com/turboBasic/weird-file-names/archive/refs/tags/v1.1.1.tar.gz"
  version "1.1.1"
  sha256 "e0921ca8854f962651f2e318aa4a5bb89219ec6ae9de1381ae2fe211d8165cb1"
  license "MIT"

  def install
    bin.install "bin/weird-file-names"
    (share/"weird-file-names").install Dir["src/*"]
  end

  test do
    executable = testpath/"weird-file-names"
    executable.make_symlink bin/"weird-file-names"
    destination = testpath/"fixtures"
    system executable, destination
    assert_path_exists destination/"normal_file.txt"
    assert_path_exists destination/"file\nwith\nnew lines.txt"

    File.write(destination/"normal_file.txt", "keep this file")
    system executable, destination
    assert_equal "keep this file", (destination/"normal_file.txt").read
  end
end
