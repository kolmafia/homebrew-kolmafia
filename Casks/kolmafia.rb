cask "kolmafia" do
  version "29513"
  sha256 "9e8d1d549e7af4053b1eca8a5411530315e8f3c8d829f16e40b85f93bafa9a11"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29513/KoLmafia-26.12.29513.dmg",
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
