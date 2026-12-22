cask "messages-diet" do
  version "0.1.8"
  sha256 "7609b1f1cc1c1f841f4560fbf5988f0ae7899aadfcdf904b40b9cc6fae8ec299"

  url "https://github.com/BigChungus654/messages-diet/releases/download/v#{version}/MessagesDiet-#{version}.dmg"
  name "Messages Diet"
  desc "Find, deduplicate and archive attachments in Messages"
  homepage "https://bigchungus654.github.io/messages-diet/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Messages Diet.app"

  caveats <<~EOS
    Messages Diet needs Full Disk Access:
    System Settings → Privacy & Security → Full Disk Access → turn on Messages Diet.
  EOS
end
