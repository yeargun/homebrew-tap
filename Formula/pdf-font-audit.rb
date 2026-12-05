class PdfFontAudit < Formula
  desc "Check PDFs for unembedded fonts, Type 3 fonts, RGB vs CMYK and PDF/A claims"
  homepage "https://github.com/eddocu/pdf-font-audit"
  url "https://github.com/eddocu/pdf-font-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "65d8d539b5f5996c952e9138675d532f041dcdec358cb97dbea8e6072e7d61ff"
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

    assert_equal version.to_s, shell_output("#{bin}/pdf-font-audit --version").strip
    assert_match "PASS", shell_output("#{bin}/pdf-font-audit blank.pdf")
  end
end
