cask "kolmafia" do
  version "29487"
  sha256 "cb96403a9b726e60a449ef35f1f5c54555b198a1d534854fc3ac15934d601514"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29487/KoLmafia-26.11.29487.dmg",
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
