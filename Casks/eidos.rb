cask "eidos" do
  version "0.5.7"
  sha256 "4126500b5f9b560ecae93c351ea21589aef4415ba3694743fcdedaddefce5c1f"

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
