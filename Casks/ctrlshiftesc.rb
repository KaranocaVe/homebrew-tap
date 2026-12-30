cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.5"
  sha256 arm:   "ac6d945873b13c571f87eb7e4954b0e05688880eadcfe69e8b0ce329c476dc0b",
         intel: "6317aa19cb9d240ec60bab6185d604e37ab94c9d3b7a29df559c3ac5373216cd"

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
