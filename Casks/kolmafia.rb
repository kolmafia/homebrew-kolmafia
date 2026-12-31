cask "kolmafia" do
  version "29580"
  sha256 "5b49d0ff8de03b6ad3c4b96e2bad8fad345d091c030200edd81f61e521b560a0"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29580/KoLmafia-26.12.29580.dmg",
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
