cask "detours" do
  version "1.23.3"
  sha256 "aa4045e36d489f1af1dc81c1bad6a7bb18af99e07ec7cf726540e127f0507954"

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
