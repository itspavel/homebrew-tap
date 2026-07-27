cask "lockedin" do
  version "0.2.8"
  sha256 "0b8dbef208a58f18b5877b59fd9d1af91d46bc7acfb95dc6869349d6eacc0155"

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
