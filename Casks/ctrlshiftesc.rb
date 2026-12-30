cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "d57c9008175bd93c14ff6f4c5a5ce154d3676940ffd5f040412b428bfc4f0233",
         intel: "7c3c856d886d2f39672b0eb41bae604c7002beb4fbd6b0bfd3c893cd14f62b86"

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
