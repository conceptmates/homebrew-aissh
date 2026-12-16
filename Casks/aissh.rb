cask "aissh" do
  version "0.1.0"

  on_arm do
    sha256 "575a23f876c2118da8942c3aa076f13ee6e221cd5f6ebe4b614cfbe72db94fcc"
    url "https://dl.aissh.si/v#{version}/AISSH_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "fb9b5aca4a179f353342a7b6564dec5d1cb9a35ff9d63db211eef91522818dec"
    url "https://dl.aissh.si/v#{version}/AISSH_#{version}_universal.dmg"
  end

  name "AISSH"
  desc "AI-native SSH client"
  homepage "https://aissh.si"

  livecheck do
    url "https://dl.aissh.si/latest"
    regex(/v(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: ">= :catalina"

  app "AISSH.app"

  zap trash: [
    "~/Library/Application Support/in.certifide.aish",
    "~/Library/Caches/in.certifide.aish",
    "~/Library/Preferences/in.certifide.aish.plist",
    "~/Library/WebKit/in.certifide.aish",
  ]
end
