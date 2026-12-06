cask "alpaca" do
  version "0.1.103"
  sha256 "47a176002baca76445fe75dd9776248f198f0260e478a9105b87d51e9e477c0f"

  url "https://github.com/KSWORK2001/alpaca-releases/releases/download/app-v#{version}/Alpaca-arm64.dmg"
  name "Alpaca"
  desc "Local models on Apple Silicon: chat, code, speech, images and video"
  homepage "https://github.com/KSWORK2001/alpaca-releases"

  livecheck do
    url "https://github.com/KSWORK2001/alpaca-releases/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Alpaca.app"

  uninstall quit: "com.Karan.alpaca"

  # ~/.alpaca holds chats, settings and the venv; model weights stay in the Hugging Face cache.
  zap trash: "~/.alpaca"

  # self-signed, not notarized: without this macOS calls the quarantined app "damaged"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Alpaca.app"]
  end

  caveats <<~EOS
    It links the `alpaca` CLI into ~/.local/bin on first launch and updates itself after that.
  EOS
end
