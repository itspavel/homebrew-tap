cask "lockedin" do
  version "0.2.7"
  sha256 "de79151eefac9488fb169270d6452d02f96e8743e5c2c267d33b5d142c0898bf"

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
