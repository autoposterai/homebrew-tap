cask "autoposter-ai" do
  version "1.0.0"
  sha256 "6275b65082e27ca54c60b875c90cf95d181b6963a091da4513454d3b6c40af8a"

  url "https://github.com/autoposterai/desktop/releases/download/v#{version}/AutoPosterAI_#{version}_universal.dmg",
      verified: "github.com/autoposterai/desktop/"
  name "Auto Poster AI"
  desc "Schedule and publish social media posts with AI"
  homepage "https://autoposter.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :high_sierra"

  app "Auto Poster AI.app"

  zap trash: [
    "~/Library/Application Support/ai.autoposter.desktop",
    "~/Library/Caches/ai.autoposter.desktop",
    "~/Library/WebKit/ai.autoposter.desktop",
  ]
end
