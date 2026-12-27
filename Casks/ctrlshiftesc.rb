cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.12.2"
  sha256 arm:   "7cada1820d0f2eb413bc93a9721a18f757cb2ef8645d4b8cac711e380d2a4bcc",
         intel: "1f3be4cbf00096855a978efb50e16438bc5b6f58b3da1dbdcb60aacecdfb1a0d"

  url "https://github.com/KaranocaVe/CtrlShiftEsc/releases/download/v#{version}/CtrlShiftEsc-osx-#{arch}.dmg"
  name "CtrlShiftEsc"
  desc "Windows 11 Task Manager for macOS — yes, really"
  homepage "https://github.com/KaranocaVe/CtrlShiftEsc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "CtrlShiftEsc.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/CtrlShiftEsc.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/CtrlShiftEsc",
    "~/Library/Saved Application State/io.github.karanocave.ctrlshiftesc.savedState",
  ]
end
