cask "kolmafia" do
  version "29535"
  sha256 "c4d852d64de543fc93b1778fc489e33fe8cc2281eca7e0e2bbb3d6d722ce9977"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29535/KoLmafia-26.12.29535.dmg",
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
