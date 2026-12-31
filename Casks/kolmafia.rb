cask "kolmafia" do
  version "29581"
  sha256 "d05f0ded1bc372990f456bd0d97ad7b6644914588b95ef18068bf339df59df59"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29581/KoLmafia-26.12.29581.dmg",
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
