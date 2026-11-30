cask "kolmafia" do
  version "29491"
  sha256 "f61b0c96b6cc81692fa218c3a85eeb9c01f6187072cae32c1c53a6063e636795"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29491/KoLmafia-26.11.29491.dmg",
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
