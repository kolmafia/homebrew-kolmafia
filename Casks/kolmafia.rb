cask "kolmafia" do
  version "29492"
  sha256 "27096d1975124e78d61a5e878cde2d941a5bc4f37d5ac29a795ad843fb7a3563"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29492/KoLmafia-26.11.29492.dmg",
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
