cask "lockedin" do
  version "0.3.1"
  sha256 "6a1964bb66200bfa7ba98567026e7b5aeb11a0049e156adff41de6175d281921"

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
