cask "przmterm" do
  version "1.0.0-rc.24"
  sha256 "ec45da2b36a66e3e737fe4706bb95691f188b900be9c49efe54512a524d1d5dd"

  url "https://github.com/rodrigoprazim/przmterm/releases/download/v#{version}/przmterm-#{version}-macos-universal.dmg"
  name "PrzmTerm"
  desc "Terminal client for SSH, Telnet and serial sessions"
  homepage "https://github.com/rodrigoprazim/przmterm"

  # PrzmTerm updates itself (Help › Check for Updates).
  auto_updates true
  depends_on macos: ">= :catalina"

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
