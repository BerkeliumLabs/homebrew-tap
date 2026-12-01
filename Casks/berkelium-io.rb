cask "berkelium-io" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "2486453d5aa84cd75322a45a461e73ee2c6446c83e129fbfd18be08cbbf3ae60",
         intel: "4efc4310664cd23f1fc45619e3c81a9684de89fa5b8fb088995baf7ed3914cc8"

  url "https://github.com/BerkeliumLabs/berkelium-io/releases/download/v#{version}/berkelium-io_#{version}_#{arch}.dmg",
      verified: "github.com/BerkeliumLabs/berkelium-io/"
  name "Berkelium IO"
  desc "Lightweight desktop control plane for running local AI models with LiteRT-LM"
  homepage "https://github.com/BerkeliumLabs/berkelium-io"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "berkelium-io.app"

  zap trash: [
    "~/Library/Application Support/io.berkelium.app",
    "~/Library/Caches/io.berkelium.app",
    "~/Library/Preferences/io.berkelium.app.plist",
    "~/Library/Saved Application State/io.berkelium.app.savedState",
  ]
end
