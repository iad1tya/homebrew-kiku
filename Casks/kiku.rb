cask "kiku" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.2"
  sha256 arm:   "e4a03c2ed8663c028fc6bcb65364c9dd66b5b0268b70966727b4d9f288ab7e24",
         intel: "15c8e2f634e9be9f011fcd0fc5658f8eb41370315f353ff97202438fcc5ece19"

  url "https://github.com/iad1tya/Kiku/releases/download/v#{version}/kiku-#{version}-macos-#{arch}-unsigned.dmg"
  name "Kiku"
  desc "Local-first notes, Markdown, whiteboards, and SQLite databases"
  homepage "https://github.com/iad1tya/Kiku"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Kiku.app"
  binary "#{appdir}/Kiku.app/Contents/MacOS/kiku-cli"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Kiku.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.kiku.iad1tya",
    "~/Library/Caches/com.kiku.iad1tya",
    "~/Library/Preferences/com.kiku.iad1tya.plist",
    "~/Library/WebKit/com.kiku.iad1tya",
  ]
end
