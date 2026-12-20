cask "kolmafia" do
  version "29538"
  sha256 "5746baf16b031da941394ffb0e3b89016d4552bae51f14addcf52464d9c09535"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29538/KoLmafia-26.12.29538.dmg",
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
