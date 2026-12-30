cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.4"
  sha256 arm:   "6b6c51bdb33b6da6222cd8dcd954c700ed5f1832f0f438362d974c89d16c08e3",
         intel: "5b2ae645d61f9b84cfa7b805bbe75978f993e8bf6282916fc242d218cdc11e70"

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
