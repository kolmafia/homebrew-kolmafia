cask "kolmafia" do
  version "29530"
  sha256 "f71ee0b649292b0bb7497abc96225ef4af59aeade552a1bd34826000ba1b3eb3"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29530/KoLmafia-26.12.29530.dmg",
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
