cask "eidos" do
  version "0.5.9"
  sha256 "35cb527e6118d3b4db5070f06a07e5fc611394d23bdec5bc43d1209c539bc82a"

  url "https://github.com/idy534/Eidos/releases/download/v#{version}/Eidos-#{version}-mac-arm64.dmg"
  name "Eidos"
  desc "Desktop Agent Runtime"
  homepage "https://github.com/idy534/Eidos"

  depends_on arch: :arm64

  app "Eidos.app"

  # Unsigned build: remove the quarantine flag so Gatekeeper does not report the app as damaged.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Eidos.app"]
  end
end
