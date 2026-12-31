cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.18.2"
  sha256 arm:   "7e73ac3e43a280ad3bf31b405bf3f7a2bfe50cb03e7435e3eeeb39c1c4c8fdd3",
         intel: "aef19391ba90e219e76450188572770dda616be2842ebc3ee4d622dd0db1e9d0"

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
