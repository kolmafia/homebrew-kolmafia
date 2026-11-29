cask "kolmafia" do
  version "29488"
  sha256 "089f76ef4b8169e09d8e2233f1b5e3fdbdfeb01d7cfe0f932369267396f9da30"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29488/KoLmafia-26.11.29488.dmg",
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
