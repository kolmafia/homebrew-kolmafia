cask "kolmafia" do
  version "29575"
  sha256 "a7eb57ffe9df56d2a777e0cf7cc669a69114c66096cad17202c7aeca7205d794"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29575/KoLmafia-26.12.29575.dmg",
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
