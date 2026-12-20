cask "kolmafia" do
  version "29541"
  sha256 "8b74a4264db74150641564afe1da45ce72ee19d22dcedb42b91b5c6017684a29"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29541/KoLmafia-26.12.29541.dmg",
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
