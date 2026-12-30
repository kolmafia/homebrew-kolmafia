cask "kolmafia" do
  version "29574"
  sha256 "41264809aa7c93547309396779d329da4a6f8bfc6ff6fd59a0fb08c6ba88bdea"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29574/KoLmafia-26.12.29574.dmg",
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
