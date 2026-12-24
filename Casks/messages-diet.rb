cask "messages-diet" do
  version "0.3.0"
  sha256 "4da4ee3b895b1649407196af3d6bc258443147848dec53b2686cf8fc664add09"

  url "https://github.com/sigeonpexsennistex/messages-diet/releases/download/v#{version}/MessagesDiet-#{version}.dmg"
  name "Messages Diet"
  desc "Find, deduplicate and archive attachments in Messages"
  homepage "https://sigeonpexsennistex.github.io/messages-diet/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Messages Diet.app"

  # Homebrew 7 adds its own quarantine flag to cask downloads. The app is ad-hoc
  # signed and not notarised, so without this Gatekeeper blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "/Applications/Messages Diet.app"],
                   sudo: false
    system_command "/usr/bin/open",
                   args: ["/Applications/Messages Diet.app"],
                   sudo: false
  end

  caveats <<~EOS
    Messages Diet needs Full Disk Access:
    System Settings → Privacy & Security → Full Disk Access → turn on Messages Diet.
  EOS
end
