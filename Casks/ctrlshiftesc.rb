cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "485b2000608191f86a3a43c817ec2f7a14c12dac881a3ddb70cb6667cc6bf802",
         intel: "e71eeeb54a3b635a1a25613c15b84c2735b5886303541213f6c0c3cbfc35f62c"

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
