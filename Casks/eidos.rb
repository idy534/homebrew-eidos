cask "eidos" do
  version "0.5.8"
  sha256 "ab6a08ad05744abb44058a287b501710f60398158e90860d1db8b7883196a745"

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
