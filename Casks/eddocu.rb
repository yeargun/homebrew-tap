cask "eddocu" do
  on_macos do
    version "1.3.32"
    sha256 "a867237116627987d61c53ffcd510dd4e7e09c59264e899f72d9eed6d85c7d13"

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
    version "1.3.32"
    sha256 "cf3ccd7b4c6097904ab3a7a606850cc411d4273605f89e98db4ee5239dd77fce"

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
