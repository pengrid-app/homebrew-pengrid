cask "pengrid" do
  arch arm: "arm64", intel: "x64"

  version "0.7.15"
  sha256 arm:   "e39f1b52f8cd8a0ffdf350bc1f5afa63d5ff5d3e253e26f8d0484a5fe3357cdb",
         intel: "25f0c193ea3ea919de9cca3cfe418c44760792b97b6997b3024670ef769d0cdc"

  url "https://pengrid.app/releases/Pengrid-#{version}-#{arch}.dmg"
  name "Pengrid"
  desc "Designed documents your team and your AI agent can edit"
  homepage "https://pengrid.app/"

  livecheck do
    url "https://pengrid.app/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pengrid.app"

  zap trash: [
    "~/Library/Application Support/Pengrid",
    "~/Library/Caches/app.pengrid.desktop",
    "~/Library/Caches/app.pengrid.desktop.ShipIt",
    "~/Library/Preferences/app.pengrid.desktop.plist",
    "~/Library/Saved Application State/app.pengrid.desktop.savedState",
  ]
end
