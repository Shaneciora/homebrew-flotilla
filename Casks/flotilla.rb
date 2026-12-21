cask "flotilla" do
  version :latest
  sha256 :no_check

  url "https://flotilla.wckd.gg/download/mac"
  name "Flotilla"
  desc "Run Claude Code agents across all your repos"
  homepage "https://flotilla.wckd.gg/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Flotilla.app"

  zap trash: [
    "~/.flotilla",
    "~/Library/Application Support/Flotilla",
    "~/Library/Preferences/dev.flotilla.app.plist",
  ]
end
