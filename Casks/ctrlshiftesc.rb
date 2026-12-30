cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.15.0"
  sha256 arm:   "b064cc59c00f7237e4c677c2ec098a84137ebd759094deadca6ebb2736b4c4c8",
         intel: "71472a08c39383cca78c47b3255d52a98ca2aeb638dfd27b2f47cebd3ebb3b03"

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
