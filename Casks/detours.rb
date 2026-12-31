cask "detours" do
  version "1.23.2"
  sha256 "c7ec8aaec4df16127ce551e11e71047b461bf7dd269e608100cb9747310bdea7"

  url "https://github.com/detours-app/detours/releases/download/v#{version}/Detours-#{version}.dmg"
  name "Detours File Manager"
  desc "Keyboard-first file manager with two panes, tabs, previews and SSH server access"
  homepage "https://detours-app.github.io/detours/"

  auto_updates true
  depends_on macos: :sonoma

  app "Detours.app"

  zap trash: [
    "~/.detours/ssh",
    "~/Library/Application Support/Detours",
    "~/Library/Caches/com.detours.app",
    "~/Library/Caches/Detours",
    "~/Library/Preferences/com.detours.app.plist",
  ]
end
