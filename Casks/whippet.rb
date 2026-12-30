cask "whippet" do
  version "0.1.0"
  sha256 "e6b4be354bde7e94ba81473796a746cfde84025a758ee409d63df0450e47c784"

  url "https://github.com/Zawalid/Whippet/releases/download/v#{version}/Whippet-#{version}.dmg"
  name "Whippet"
  desc "File launcher that finds, previews and acts on files from any app"
  homepage "https://github.com/Zawalid/Whippet"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Whippet.app"

  uninstall quit: "com.zawalid.whippet"

  zap trash: [
    "~/Library/Application Support/Whippet",
    "~/Library/Containers/com.zawalid.whippet.finder",
    "~/Library/Preferences/com.zawalid.whippet.plist",
  ]
end
