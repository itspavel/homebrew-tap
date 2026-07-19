cask "splitscreen" do
  version "1.0.0"
  sha256 "877d074c5212ccf6882a1f66985db0fc676e2fa673a374fd0044b1d67b3dc284"

  url "https://splitscreen-rose.vercel.app/download/SplitScreen-#{version}.dmg"
  name "SplitScreen"
  desc "Menu-bar window tiler for parallel Claude Code / Cursor sessions"
  homepage "https://splitscreen-rose.vercel.app/"

  app "SplitScreen.app"

  caveats <<~EOS
    SplitScreen is not notarized yet. If Gatekeeper complains, reinstall with:
      brew reinstall --cask --no-quarantine itspavel/tap/splitscreen
    Grant Accessibility on first launch (System Settings -> Privacy & Security).
  EOS
end
