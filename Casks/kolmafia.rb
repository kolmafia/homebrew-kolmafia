cask "kolmafia" do
  version "29565"
  sha256 "4918cb9960d7118035a3b7b6d04aabfd4b38a6b7080e6c65b186a281b9772b0a"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29565/KoLmafia-26.12.29565.dmg",
      verified: "github.com/kolmafia/kolmafia"
  name "KoLmafia"
  desc "Cross-platform application to interface with online RPG Kingdom of Loathing 🍸"
  homepage "https://kolmafia.us/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "KoLmafia.app"

  zap trash: "~/Library/Application Support/KoLmafia"

  caveats do
    depends_on_java "17+"
  end
end
