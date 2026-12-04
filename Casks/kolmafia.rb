cask "kolmafia" do
  version "29504"
  sha256 "e00aaacde028029f39d7f4798fdad2a45fa7dd2a40caa42245dab5722c97498a"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29504/KoLmafia-26.12.29504.dmg",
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
