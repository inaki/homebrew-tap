cask "liburu" do
  version "0.2.3"
  sha256 "3bc25098214f239ce5c76a1208f9ca845025c9e2ef27d0dc6a820c4d36169416"

  url "https://github.com/inaki/liburu/releases/download/v#{version}/Liburu-macOS-v#{version}.dmg"
  name "Liburu"
  desc "Lightweight local Markdown project viewer"
  homepage "https://inaki.github.io/liburu/"

  app "Liburu.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Liburu.app"]
  end

  zap trash: [
    "~/Library/Application Support/ai.jerni.liburu",
    "~/Library/Preferences/ai.jerni.liburu.plist",
    "~/Library/Saved Application State/ai.jerni.liburu.savedState"
  ]
end
