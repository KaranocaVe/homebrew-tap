cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.18.0"
  sha256 arm:   "a6623b24cb65ef60b195025c74811f6d1e74573f14c8484a6b01bc123cffc7a5",
         intel: "dac43b327cb4faa91a700e5b0fe9947afb6dac28106dc0e2613ef9a310c1e39a"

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
