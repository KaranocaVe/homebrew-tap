cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "b9fe4540c67fb3a7b26bb0f1e54f43a31cf36b244a737c949a1cf7b551c46b29",
         intel: "a9eb14f06383912fa9942ecd0c50f96fc2d9e402902b66359f8d1c969995fbe8"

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
