cask "flotilla" do
  version "0.3.3"
  sha256 "5eeed9ab6e7f627d58e32dc09bce14bfc1aac9a4157dfbe31c6d6196e6de0f1f"

  url "https://flotilla.wckd.gg/download/Flotilla-#{version}.dmg"
  name "Flotilla"
  desc "Run Claude Code agents across all your repos"
  homepage "https://flotilla.wckd.gg/"

  livecheck do
    url "https://flotilla.wckd.gg/api/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Flotilla.app"

  zap trash: [
    "~/.flotilla",
    "~/Library/Application Support/Flotilla",
    "~/Library/Preferences/dev.flotilla.app.plist",
  ]
end
