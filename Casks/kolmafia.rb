cask "kolmafia" do
  version "29499"
  sha256 "100b8d099866374f8c483cd2cfad910f5f7e11ff4eb410387b61e66c2a670916"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29499/KoLmafia-26.12.29499.dmg",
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
