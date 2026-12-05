cask "kolmafia" do
  version "29509"
  sha256 "256a215ee67e1ca321b1cc4f714f0d5aa81947c77bc3729c471b38b592ac76ea"

  url "https://github.com/kolmafia/kolmafia/releases/download/r29509/KoLmafia-26.12.29509.dmg",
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
