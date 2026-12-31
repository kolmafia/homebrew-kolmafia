cask "kolmafia" do
  version "29579"
  sha256 "674722c3cb85b3907ebd0068dcfe8b97e67d972652cb3d1b7f3bde2944ba96de"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29579/KoLmafia-26.12.29579.dmg",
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
