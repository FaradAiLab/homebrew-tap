cask "faradaiwire" do
  version "0.1.10"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_arm64.tar.gz"
      sha256 "2ccca4d79c969e960594e446cc0ecfe673e74a0882282ed0856b40f142177dc4"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_amd64.tar.gz"
      sha256 "5f00ef926df7d838f89c30aa033837f891dae0d0502a8f8cb929a73a6e88a446"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_arm64.tar.gz"
      sha256 "68aa64996a2b842319b57aa3dce9f3369e139e44eb52670795cad2899fdb68fc"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_amd64.tar.gz"
      sha256 "2d328c2433e15d2d9ad964708a342cd8b770619407af399fa96e26f859895885"
    end
  end

  name "FaradAiWire"
  desc "Zero-trust security gateway for AI agents & MCP"
  homepage "https://github.com/FaradAiLab/FaradAiWire"

  binary "faradaiwire"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-dr", "com.apple.quarantine", "{{staged_path}}/faradaiwire"],
          must_succeed: false
    end
  end

  zap trash: "~/.faradaiwire"
end
