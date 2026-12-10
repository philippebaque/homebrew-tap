cask "clarifypdf" do
  version "0.2.1"
  sha256 "ce0b648d34f28fdc679d8b273d959af90b65183c8eff38b42076afb1bef0a853"
  url "https://github.com/philippebaque/PDFClarify/releases/download/v#{version}/ClarityPDF_0.2.1_universal.dmg"
  name "ClarifyPDF"
  desc "Application de traitement de fichiers PDF"
  homepage "https://github.com/philippebaque/ClarifyPDF"

  app "ClarifyPDF.app"
end
