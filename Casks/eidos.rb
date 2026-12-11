cask "eidos" do
  version "0.6.5"
  sha256 "0ce3fbacd95ecb777590ac9c782c59afb9721ae16f3e44c687a8d50080e36625"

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
