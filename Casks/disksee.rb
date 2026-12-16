cask "disksee" do
  version "1.3.0"
  sha256 "757440c6016242ae269c853de07e16eb465126e5c1b81b9194245d8123362f63"

  url "https://github.com/YellowSeaa/DiskSee/releases/download/v#{version}/DiskSee-macOS-universal.zip"
  name "DiskSee"
  desc "Menu bar monitor for disk activity and swap usage"
  homepage "https://github.com/YellowSeaa/DiskSee"

  depends_on macos: :sonoma

  app "DiskSee.app"

  zap trash: [
    "~/Library/Application Support/app.diskseesee.DiskSee/Activity-v1",
    "~/Library/Preferences/app.diskseesee.DiskSee.plist",
  ]

  caveats <<~EOS
    DiskSee is ad hoc signed and has not been notarized by Apple.
    macOS may block the first launch. Review the installation notes at
    https://github.com/YellowSeaa/DiskSee/blob/main/README.en.md#quick-start
  EOS
end
