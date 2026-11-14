cask "eddocu" do
  on_macos do
    version "1.3.20"
    sha256 "577442f068e62518b3b1e180ce07e2c4ee1752559c2c5ad90e27c40d7848e65c"

    url "https://eddocu.com/download/files/Eddocu-#{version}-mac-universal.dmg"

    livecheck do
      url "https://eddocu.com/download/mac/updates.json"
      strategy :json do |json|
        json["releases"]&.map { |item| item["version"] }
      end
    end

    auto_updates true
    depends_on macos: :ventura

    app "Eddocu.app"

    zap trash: [
      "~/Library/Application Support/com.eddocu.app",
      "~/Library/Caches/com.eddocu.app",
      "~/Library/HTTPStorages/com.eddocu.app",
      "~/Library/HTTPStorages/com.eddocu.app.binarycookies",
      "~/Library/Preferences/com.eddocu.app.plist",
      "~/Library/WebKit/com.eddocu.app",
    ]
  end
  on_linux do
    version "1.3.20"
    sha256 "027e7c01f828a6a69e3f31acf4988401411c0ecce524ab1edf7096b79ad4e752"

    url "https://eddocu.com/download/files/Eddocu-#{version}-x86_64.AppImage"

    livecheck do
      url "https://eddocu.com/download/linux/updates.json"
      strategy :json do |json|
        json["releases"]&.select { |item| item["appimage"] }&.map { |item| item["version"] }
      end
    end

    depends_on arch: :x86_64

    app_image "Eddocu-#{version}-x86_64.AppImage", target: "Eddocu.AppImage"

    zap trash: [
      "~/.cache/eddocu",
      "~/.local/share/applications/eddocu-dev.desktop",
      "~/.local/share/eddocu",
    ]
  end

  name "Eddocu"
  desc "Editor for PDF, Word and PowerPoint documents"
  homepage "https://eddocu.com/"
end
