cask "kolmafia" do
  version "29573"
  sha256 "f592c1cb32c666acc4066029aad2ee490477781de3de4ba490cfb249d1960867"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29573/KoLmafia-26.12.29573.dmg",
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
