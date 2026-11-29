cask "kolmafia" do
  version "29490"
  sha256 "9fae4320b487b0a9fcc9adf00f41bc942e26fbc8745b1cc7924618be9fd4b215"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29490/KoLmafia-26.11.29490.dmg",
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
