cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.1"
  sha256 arm:   "1af85340955d456ae30ffb3b178466ca2b8418447ef0a8d3ff4c3fec4b8d0adf",
         intel: "73dd063f43bf8772e0e3b0683caf131ef78884bff5b6ba17375026a0193ed448"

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
