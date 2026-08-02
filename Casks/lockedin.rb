cask "lockedin" do
  version "0.3.0"
  sha256 "fb9b899a3bce5d4b765cfb374dd47fb8f2173cb2983e53800858bd469196b96f"

  url "https://github.com/itspavel/lockedin/releases/download/v#{version}/LockedIn-#{version}.dmg"
  name "LockedIn"
  desc "Ambient time tracker that splits your day between you and your AI agents"
  homepage "https://github.com/itspavel/lockedin"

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
