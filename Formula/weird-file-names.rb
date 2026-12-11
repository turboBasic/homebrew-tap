class WeirdFileNames < Formula
  desc "Create test fixtures with unusual file names"
  homepage "https://github.com/turboBasic/weird-file-names"
  url "https://github.com/turboBasic/weird-file-names/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "9027c56e0612f2fd07b56c3decc176758d8fabab5468fb8673f6a807069fc426"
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
