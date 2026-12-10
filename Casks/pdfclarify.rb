cask "pdfclarify" do
  version "0.2.1"
  sha256 "COLLEZ_LE_SHA256_ICI"

  url "https://github.com/philippebaque/PDFClarify/releases/download/v#{version}/ClarityPDF_0.2.1_universal.dmg"
  name "PDFClarify"
  desc "Application de traitement de fichiers PDF"
  homepage "https://github.com/philippebaque/PDFClarify"

  app "PDFClarify.app"
end
