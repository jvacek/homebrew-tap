cask "transmission-swift" do
  version "0.9.1"
  sha256 "5920311c54bafcacf5ffc63d6a727b81117cf4ed68395b43aa11912bb141942c"

  url "https://github.com/jvacek/TransmissionSwift/releases/download/v#{version}/TransmissionSwift-v#{version}-universal.zip"
  name "TransmissionSwift"
  desc "Native remote control for the Transmission BitTorrent daemon"
  homepage "https://github.com/jvacek/TransmissionSwift"

  # Sparkle ships its own updates; brew upgrade only reinstalls on a version bump.
  auto_updates true
  # The app's deployment target is 26.1; a cask can only express the major version.
  depends_on macos: :tahoe

  app "TransmissionSwift.app"

  # Signed with an Apple Development certificate, not notarized, so Gatekeeper
  # blocks the first launch of a quarantined copy. Drop this once releases are
  # Developer ID signed and notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TransmissionSwift.app"]
  end

  # Sandboxed: preferences and caches live inside the container.
  zap trash: [
    "~/Library/Application Scripts/jvacek.TransmissionSwift",
    "~/Library/Containers/jvacek.TransmissionSwift",
  ]
end
