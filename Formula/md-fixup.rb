class MdFixup < Formula
  desc "Markdown linter that normalizes formatting and wraps text"
  homepage "https://github.com/sylumer/md-fixup"
  url "https://github.com/sylumer/md-fixup/releases/download/v0.1.43-sylumer.1/md-fixup-aarch64-apple-darwin.tar.gz"
  version "0.1.43-sylumer.1"
  sha256 "8a3dd9486abacf504a260a40c24b0faf3f95b0bed3e90c04632f6b58760a4e88"
  license "MIT"

  def install
    bin.install "md-fixup"
  end

  test do
    (testpath/"test.md").write("* Apple\n+ Banana with snake_case_name and _this_\n")
    output = shell_output("#{bin}/md-fixup test.md")
    assert_match "* Banana with snake_case_name and *this*", output
  end
end
