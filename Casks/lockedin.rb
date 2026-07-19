cask "lockedin" do
  version "0.2.1"
  sha256 "bb7b68192d678a0fd7a5117981ea2e3093bffa3f9123e1f68d10d5866e8953d1"

  url "https://github.com/itspavel/lockedin/releases/download/v#{version}/LockedIn-#{version}.dmg"
  name "LockedIn"
  desc "Ambient time tracker that splits your day between you and your AI agents"
  homepage "https://github.com/itspavel/lockedin"

  depends_on macos: ">= :sonoma"

  app "LockedIn.app"

  caveats <<~EOS
    Beta builds are not yet Developer ID signed. Install with --no-quarantine
    to skip the Gatekeeper prompt:
      brew install --cask --no-quarantine itspavel/tap/lockedin
    Or clear the flag after install:
      xattr -dr com.apple.quarantine /Applications/LockedIn.app
  EOS

  zap trash: "~/Library/Application Support/LockedIn"
end
