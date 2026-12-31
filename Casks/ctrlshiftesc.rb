cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.18.3"
  sha256 arm:   "a854ba8cacb1cb8856d0745a107dcded3802d825224e10f93fe3a42bf0b5783b",
         intel: "8b4d5b693ef3c5e1bb79e07b69a82e9fa2601e7322f640d2f3ec8550ceb880b3"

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
