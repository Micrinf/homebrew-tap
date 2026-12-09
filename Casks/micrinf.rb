cask "micrinf" do
  version "0.1.0"
  sha256 "2dbc7ea2c265a10555711840f26b19b3e6cd3b0f95b51d076b103314f5eec903"

  url "https://github.com/Micrinf/micrinf/releases/download/v#{version}/Micrinf.dmg"
  name "Micrinf"
  desc "Run Qwen4-35B-A3B locally on Apple M5 Macs"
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
    The model (about 42 GB) is downloaded on first launch, or with: micrinf download
  EOS
end
