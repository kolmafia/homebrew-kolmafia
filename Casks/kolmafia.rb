cask "kolmafia" do
  version "29536"
  sha256 "211054c503dc4d640441aedde502463d13423a6c94f6f41f46251ca289904ee5"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29536/KoLmafia-26.12.29536.dmg",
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
