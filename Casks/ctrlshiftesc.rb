cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.3"
  sha256 arm:   "3746fd1f54902a5d465bbf7f1e26b2e8ab22694f3aae95a3e3319c37c20b07a2",
         intel: "3dc77cabdb10395114cbb53900efb39a7c3cd52d94e2e811182e6476b5a4f1bc"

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
