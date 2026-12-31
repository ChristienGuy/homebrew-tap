cask "hwyl" do
  version "0.1.1"
  sha256 "d08328f32f9f864988f3b8725f1a4929d4a7e5ae8426f0c0e86b07e9d9ac5e66"

  url "https://github.com/ChristienGuy/hwyl/releases/download/v#{version}/Hwyl-#{version}.dmg"
  name "Hwyl"
  desc "Move windows with the keyboard, using Caps Lock as a Hyper key"
  homepage "https://github.com/ChristienGuy/hwyl"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hwyl.app"

  # First stops the installer of an update that waits for the app to quit, as it would replace the
  # app while Homebrew does. Quitting gives Caps Lock back.
  uninstall early_script: {
              executable:   "/usr/bin/pkill",
              args:         ["-f", "/Autoupdate me.chrisguy.hwyl "],
              must_succeed: false,
            },
            quit:         "me.chrisguy.hwyl",
            login_item:   "Hwyl"

  # Moved to the Trash as they are: a linked config loses its link, not the file it points at.
  zap trash: [
    "~/.config/hwyl",
    "~/Library/Application Support/me.chrisguy.hwyl",
    "~/Library/Caches/me.chrisguy.hwyl",
    "~/Library/HTTPStorages/me.chrisguy.hwyl",
    "~/Library/HTTPStorages/me.chrisguy.hwyl.binarycookies",
    "~/Library/Preferences/me.chrisguy.hwyl.plist",
  ]

  caveats <<~EOS
    Open Hwyl to set it up. Its shortcuts need two permissions, and its
    Settings window asks for both:
      Accessibility, to move your windows
      Input Monitoring, to see Caps Lock
  EOS
end
