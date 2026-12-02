cask "uv-gitlab-auth" do
  version "0.4.1"
  sha256 "ca96840c8fd7299df8f314edf4bde8de9a7d080d179130bae52b0b8b550a6bd7"

  url "https://github.com/jvacek/uv-gitlab-auth/releases/download/v#{version}/uv-gitlab-auth.zip"
  name "uv GitLab Auth"
  desc "Keeps uv logged in to a GitLab package registry with a token that renews itself"
  homepage "https://github.com/jvacek/uv-gitlab-auth"

  # Sparkle updates the app; brew upgrade leaves it alone.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "uv GitLab Auth.app"

  # The app isn't signed yet, so Gatekeeper would block the first launch of a quarantined copy.
  # Remove this once releases are signed and notarized.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/uv GitLab Auth.app"]
  end

  zap trash: [
    "~/Library/Application Support/uv-gitlab-auth",
    "~/Library/Caches/io.github.jvacek.uv-gitlab-auth",
    "~/Library/Preferences/io.github.jvacek.uv-gitlab-auth.plist",
  ]
end
