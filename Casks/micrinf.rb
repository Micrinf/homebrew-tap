cask "micrinf" do
  version "0.6.1"
  sha256 "849d4b2cd411a7c352a898f03031d9b1832411551480e8b4cda84f3f33facef9"

  url "https://github.com/Micrinf/micrinf/releases/download/v#{version}/Micrinf.dmg"
  name "Micrinf"
  desc "Run Qwen4-35B-A3B and Muse Glimmer locally on Apple M5 Macs"
  homepage "https://github.com/Micrinf/micrinf"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Micrinf.app"
  binary "#{appdir}/Micrinf.app/Contents/MacOS/micrinf"

  # The app is not signed by Apple: drop the download quarantine so macOS opens it without the
  # "could not verify" prompt (installing from this tap is the user's choice to trust it).
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Micrinf.app"]
  end

  caveats <<~EOS
    On first launch Micrinf asks which model to download (the 3.8-bit default is about 45 GB), or: micrinf download
  EOS
end
