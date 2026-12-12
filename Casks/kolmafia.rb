cask "kolmafia" do
  version "29517"
  sha256 "aa908be324d2e097ff18cdbaef01173eda7f0f19ba55766d4627748f33996196"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29517/KoLmafia-26.12.29517.dmg",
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
