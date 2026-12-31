cask "kolmafia" do
  version "29577"
  sha256 "2ca2380bbf59e0582f3bf9ffeb2f3b7d4d7a02a0c55045dbdca2d716efa9e3f5"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29577/KoLmafia-26.12.29577.dmg",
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
