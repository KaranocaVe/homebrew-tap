cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.2"
  sha256 arm:   "c4dc675e5aa5bf9cf732e0d150733d0da8f73ed2436c19e8783a393c91ec40fa",
         intel: "440059c71115a0188a5927534dd547c3507305d945f83c874d8fc2d3fb5c9ace"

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
