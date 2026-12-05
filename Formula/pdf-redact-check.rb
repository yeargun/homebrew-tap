class PdfRedactCheck < Formula
  desc "Find text still extractable under black boxes and redaction marks in PDFs"
  homepage "https://github.com/eddocu/pdf-redact-check"
  url "https://github.com/eddocu/pdf-redact-check/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8604334e90bd807c5c39199c5dfc21a1f2d10603cfcd49e4096c8f08168cee03"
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

    assert_equal version.to_s, shell_output("#{bin}/pdf-redact-check --version").strip
    assert_match "no hidden text found", shell_output("#{bin}/pdf-redact-check blank.pdf")
  end
end
