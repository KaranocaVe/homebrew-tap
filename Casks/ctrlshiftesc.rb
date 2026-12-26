cask "ctrlshiftesc" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "223d6ca7fba82bc1b972bbefd2112eb9134b561d998ef0f012af9f9fcd2d2319",
         intel: "793e70a5bd55c17d43cef8a4568748e79b4ce71b81946fbf887a9e762f44570c"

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
