cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.14.5"
  sha256 arm:   "5fff409e387dbc5b5c67fc68e97e2a9347f9e6b072c3553bfca04f6f1f955f81",
         intel: "5d1ea5a37f6cd839e63b327886b25c2e9ac23c5260e1d25abe57bba971629597"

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
