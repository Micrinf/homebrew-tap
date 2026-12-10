cask "micrinf" do
  version "0.2.0"
  sha256 "c361047c739bb31cb2195740526c9d10ccec6312bd51da68bc5a4a63fcba955c"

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
