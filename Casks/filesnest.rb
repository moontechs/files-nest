cask "filesnest" do
  version "0.4.2"
  sha256 "3dbd7e4e1763aebdace87a1d8230965a5ffd45160073495eda0b79d86d06666a"

  url "https://github.com/moontechs/files-nest/releases/download/#{version}/FilesNest-#{version}.dmg"
  name "FilesNest"
  desc "Self-hosted backup for iCloud Photos and Videos"
  homepage "https://github.com/moontechs/files-nest"

  # Both spellings of ">= Sonoma". Homebrew 5.1.11 (2026-05) reads a bare symbol
  # as a minimum and deprecates the string form; older Homebrew reads a bare
  # `:sonoma` as "== Sonoma" and would refuse Sequoia or newer. So each Homebrew
  # gets the form it reads as a minimum, and current ones print no warning.
  if Version.new(HOMEBREW_VERSION) >= Version.new("5.1.11")
    depends_on macos: :sonoma
  else
    depends_on macos: ">= :sonoma"
  end

  app "FilesNest.app"

  zap trash: [
    "~/Library/Preferences/com.moontechs.FilesNest.plist",
    "~/Library/Application Support/FilesNest",
    "~/Library/Caches/com.moontechs.FilesNest",
  ]
end
