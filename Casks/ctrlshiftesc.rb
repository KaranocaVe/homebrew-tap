cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.18.1"
  sha256 arm:   "858b01adebd86aff7bcb24182d0c9f30ea2d60af7d9d5bd5dd67ba76936ba828",
         intel: "499f8c6c867915238c5ebafa15b500e8e96b01f6bee780250db4f80f2c41e1a9"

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
