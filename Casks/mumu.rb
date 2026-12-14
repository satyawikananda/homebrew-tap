cask "mumu" do
  version "0.2.0"
  sha256 "147893f98d3ea1c9bef816e5a4481c353dc5f716a97f8470240e72d1c46e5b81"

  url "https://github.com/satyawikananda/mumu/releases/download/v#{version}/mumu-#{version}-arm64.dmg"
  name "Mumu TV"
  desc "Native live TV player with Picture-in-Picture"
  homepage "https://github.com/satyawikananda/mumu"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Mumu.app"

  caveats <<~EOS
    Mumu uses ad-hoc signing and has not been notarized by Apple.
    If macOS blocks the first launch, try opening Mumu once, then go to
    System Settings > Privacy & Security > Open Anyway and confirm.
  EOS
end
