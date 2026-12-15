cask "kolmafia" do
  version "29521"
  sha256 "cdb32bab682a09896b44dd2d650a2a403fa5e2d1e78dd5696d588a78e137a42e"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29521/KoLmafia-26.12.29521.dmg",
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
