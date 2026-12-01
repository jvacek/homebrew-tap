cask "uv-gitlab-auth" do
  version "0.2.0"
  sha256 "7703b2f0c60bdd7ff465a43fd553f315de63cd044d1359bc1e8b391a2239b7bc"

  url "https://github.com/jvacek/uv-gitlab-auth/releases/download/app-v#{version}/uv-gitlab-auth.zip"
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
