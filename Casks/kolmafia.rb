cask "kolmafia" do
  version "29540"
  sha256 "fd53e30429733a87bfc135a8d271f19b2d037093e7ebad2de8a7af1de33c0ca4"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29540/KoLmafia-26.12.29540.dmg",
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
