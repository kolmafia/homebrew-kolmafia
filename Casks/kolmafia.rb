cask "kolmafia" do
  version "29528"
  sha256 "7eb6db2fa0455acd3f2cf1babdf4e463bb51641f7db8f45f26394c9e81f787c0"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29528/KoLmafia-26.12.29528.dmg",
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
