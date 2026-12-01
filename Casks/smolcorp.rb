cask "smolcorp" do
  version "1.26.2"
  sha256 "7d1c38f32baa426b3e742c25d11b5f0ff1a453c51586b26c57aaf87bf4879758"

  url "https://github.com/Sauzze/smolcorp/releases/download/v#{version}/Smolcorp.zip"
  name "Smolcorp"
  desc "Control pad on your phone for the AI coding agents in your terminal"
  homepage "https://github.com/Sauzze/smolcorp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Smolcorp.app"

  uninstall launchctl: "io.github.sauzze.agentdeck",
            quit:      "io.github.sauzze.agentdeck"

  zap trash: [
    "~/Library/Application Support/AgentDeck",
    "~/Library/LaunchAgents/io.github.sauzze.agentdeck.plist",
  ]

  caveats <<~EOS
    After each update, turn Smolcorp back on under
    System Settings > Privacy & Security > Accessibility.
  EOS
end
