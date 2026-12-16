cask "disksee" do
  version "1.2.0"
  sha256 "87d32331bc9b4734cc5d53e950b115221eb6dafb28624bcdb84354b0796b9e66"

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
