class OfficeMetadataScrub < Formula
  desc "Find and remove hidden metadata in Word, PowerPoint, Excel and PDF files"
  homepage "https://github.com/eddocu/office-metadata-scrub"
  url "https://github.com/eddocu/office-metadata-scrub/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "798176697e14717077723ba4b54c1612a3c0b5da485e4c8e0e4bfb058f1f2660"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    objs = [
      "<< /Type /Catalog /Pages 2 0 R >>",
      "<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
      "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] >>",
    ]
    pdf = +"%PDF-1.4\n"
    offsets = objs.each.with_index(1).map do |obj, n|
      offset = pdf.bytesize
      pdf << "#{n} 0 obj\n#{obj}\nendobj\n"
      offset
    end
    xref = pdf.bytesize
    pdf << "xref\n0 4\n0000000000 65535 f \n"
    offsets.each { |o| pdf << format("%010d 00000 n \n", o) }
    pdf << "trailer\n<< /Size 4 /Root 1 0 R >>\nstartxref\n#{xref}\n%%EOF\n"
    (testpath/"blank.pdf").write pdf

    assert_equal version.to_s, shell_output("#{bin}/office-metadata-scrub --version").strip
    assert_match "nothing to remove", shell_output("#{bin}/office-metadata-scrub audit blank.pdf")
    system bin/"office-metadata-scrub", "scrub", "--out", "clean.pdf", "blank.pdf"
    assert_path_exists testpath/"clean.pdf"
  end
end
