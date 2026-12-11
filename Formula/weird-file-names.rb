class WeirdFileNames < Formula
    desc "Create test fixtures with unusual file names"
    homepage "https://github.com/turboBasic/weird-file-names"
    url "https://github.com/turboBasic/weird-file-names/archive/refs/tags/v1.2.1.tar.gz"
    version "1.2.1"
    sha256 "01e373221b423357ba50638e50e9008ca5e179b123322d705c34355376a28a79"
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
