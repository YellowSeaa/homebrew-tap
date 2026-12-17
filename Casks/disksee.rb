cask "disksee" do
  version "1.3.1"
  sha256 "534257a9ff9097bf99b0549186399b7f9a9520037b80eabe9713a739e2ce296c"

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
