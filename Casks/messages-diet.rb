cask "messages-diet" do
  version "0.3.1"
  sha256 "458b1ec43a0c5740be0893507802ec40c2d463ea36c57572e66e851008c95e2d"

  url "https://sigeonpexsennistex.github.io/messages-diet/download/MessagesDiet-#{version}.dmg"
  name "Messages Diet"
  desc "Find, deduplicate and archive attachments in Messages"
  homepage "https://sigeonpexsennistex.github.io/messages-diet/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Messages Diet.app"

  # Homebrew adds its own quarantine flag to cask downloads. The app is ad-hoc
  # signed and not notarised, so without this Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Messages Diet.app"]
  end

  caveats <<~EOS
    Messages Diet needs Full Disk Access:
    System Settings → Privacy & Security → Full Disk Access → turn on Messages Diet.
  EOS
end
