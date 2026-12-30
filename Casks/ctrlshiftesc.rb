cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.14.3"
  sha256 arm:   "713acbb3105af9739cec48a08dc4b940cc45ba79dbf2792566fa98c2b60d1af5",
         intel: "351bc2441af2bad9b9c77874ee7d0ea1513372a8dca0103aa1883dc5b307cd1c"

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
