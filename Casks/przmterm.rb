# Written by scripts/homebrew-cask.sh in rodrigoprazim/przmterm after each
# release: changes made here are replaced by the next one.
cask "przmterm" do
  version "1.0.0"
  sha256 "443739dd1dcbf98a2c622ee5139edf24e1533607cc5beda791e82120ba32685c"

  url "https://github.com/rodrigoprazim/przmterm/releases/download/v#{version}/przmterm-#{version}-macos-universal.dmg"
  name "PrzmTerm"
  desc "Terminal client for SSH, Telnet and serial sessions"
  homepage "https://github.com/rodrigoprazim/przmterm"

  livecheck do
    url :url
    strategy :github_releases
  end

  # PrzmTerm updates itself (Help › Check for Updates).
  auto_updates true

  app "PrzmTerm.app"
  binary "#{appdir}/PrzmTerm.app/Contents/MacOS/przm"

  zap trash: [
    "~/Library/Application Support/PrzmTerm",
    "~/Library/Logs/PrzmTerm",
    "~/Library/Preferences/io.github.rodrigoprazim.przmterm.plist",
    "~/Library/Saved Application State/io.github.rodrigoprazim.przmterm.savedState",
  ]

  caveats <<~EOS
    PrzmTerm is not notarised yet, so the first time macOS refuses to open it:
    go to System Settings › Privacy & Security and choose Open Anyway (once).
  EOS
end
