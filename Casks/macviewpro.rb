cask "macviewpro" do
  version "1.1.2"
  sha256 "8709c018594d16cf285a7eecf1949c04d471332c4e71435b7782e02d7ffa4c5b"

  url "https://github.com/dthomann/macviewpro/releases/download/v#{version}/MacViewPro-#{version}.dmg"
  name "MacViewPro"
  desc "Fast native image viewer inspired by IrfanView"
  homepage "https://www.macviewpro.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  auto_updates true

  app "MacViewPro.app"

  caveats <<~EOS
    Installed via Homebrew? Prefer `brew upgrade --cask macviewpro` for updates.
    Turn off automatic update checks in MacViewPro Preferences if Sparkle also prompts.
  EOS

  zap trash: [
    "~/Library/Preferences/com.creaffinity.macviewpro.plist",
    "~/Library/Caches/com.creaffinity.macviewpro",
  ]
end
