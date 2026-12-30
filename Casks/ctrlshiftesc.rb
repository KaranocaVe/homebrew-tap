cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.13.6"
  sha256 arm:   "e7559cdfb2d9e347331ee66477b77d6634276428a434f50f82d48c9c44d9cac4",
         intel: "6c5176c01e63122948074477ebc3a5efbf1c0a77f0f71d8ad8b871b082d16a50"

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
