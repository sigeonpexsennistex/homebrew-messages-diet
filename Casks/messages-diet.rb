cask "messages-diet" do
  version "0.1.8"
  sha256 "7609b1f1cc1c1f841f4560fbf5988f0ae7899aadfcdf904b40b9cc6fae8ec299"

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
