cask "eidos" do
  version "0.6.3"
  sha256 "5f9caf81e2241c48d985ed40ce513518c2993602050977bdd61688624e0a11e0"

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
