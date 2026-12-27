cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "573c17d46acaa2020bd02ff9ebdb25c52192693d485e60d0eb2f61fc7868ff2b",
         intel: "f7f9abf035dc1731b84835611a4e6c1475c8d0a6382198393d9d1fb4c6376dfe"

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
