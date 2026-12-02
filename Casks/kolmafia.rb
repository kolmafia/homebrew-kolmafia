cask "kolmafia" do
  version "29497"
  sha256 "c6a8b374831c9a1e8876fb9fb342e5a80a39f160e207d0f209479081065cc6a1"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29497/KoLmafia-26.12.29497.dmg",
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
