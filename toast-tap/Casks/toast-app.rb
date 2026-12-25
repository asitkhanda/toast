cask "toast-app" do
  # Reference copy only. The canonical cask is maintained in the external
  # asitkhanda/homebrew-toast-tap repository.
  version "0.5.0"
  sha256 "b96d70ecd2d2171bc3d6af9765d69a63ced27e6dde3a6cea1da01ea565bab95f"

  url "https://github.com/asitkhanda/toast/releases/download/v#{version}/Toast-#{version}.dmg"
  name "Toast"
  desc "Toast is a menu bar app (no Dock icon) to check your Vercel deployments live. A read-only Vercel personal access token is required to use it."
  homepage "https://toast.refrakted.com/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Toast.app"

  auto_updates true

  caveats <<~EOS
    Toast is Developer ID signed and notarized. It should open normally from Applications or Homebrew.
  EOS

  zap trash: [
    "~/Library/Application Support/com.toast.app",
    "~/Library/Preferences/com.toast.app.plist",
  ]
end
