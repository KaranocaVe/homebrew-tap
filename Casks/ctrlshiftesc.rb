cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.18.4"
  sha256 arm:   "531d57b96216381a7a17d0adbd206c07a53707fa05eb8ef6e901d36f5cdbfb41",
         intel: "122c3e63599067cf8b4a432ebdd49e01724dbeb37bcb8c5a7c740d27ca312200"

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
