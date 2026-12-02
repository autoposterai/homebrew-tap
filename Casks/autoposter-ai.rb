cask "autoposter-ai" do
  version "1.0.1"
  sha256 "f67fbd75700dab37e8bb87cfec524ff74f60230174f1c02feb7e9187482a8528"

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
