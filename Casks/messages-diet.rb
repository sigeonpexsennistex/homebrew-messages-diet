cask "messages-diet" do
  version "0.3.0"
  sha256 "cc04f4033217e68aee41676cc8690978f59ab1cef01ca4a40a7b3af1cf9094b1"

  url "https://github.com/sigeonpexsennistex/messages-diet/releases/download/v#{version}/MessagesDiet-#{version}.dmg"
  name "Messages Diet"
  desc "Find, deduplicate and archive attachments in Messages"
  homepage "https://sigeonpexsennistex.github.io/messages-diet/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Messages Diet.app"

  # Homebrew adds its own quarantine flag to cask downloads. The app is ad-hoc
  # signed and not notarised, so without this Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Messages Diet.app"]
    run "/usr/bin/open", args: ["#{appdir}/Messages Diet.app"]
  end

  caveats <<~EOS
    Messages Diet needs Full Disk Access:
    System Settings → Privacy & Security → Full Disk Access → turn on Messages Diet.
  EOS
end
