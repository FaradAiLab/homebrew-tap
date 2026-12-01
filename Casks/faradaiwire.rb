cask "faradaiwire" do
  version "0.1.9"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_arm64.tar.gz"
      sha256 "e5f07d985f0a240356fea2dab22a0d835d58b97e1839a2f1cf4e27772d70d198"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_amd64.tar.gz"
      sha256 "4c6cbc307d1e18f9467a0f5aa1dd177dee56b3ac7488384181305f2388a2d80f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_arm64.tar.gz"
      sha256 "c49868b5a0871171d8d7390839f82c47262f0a2161758c00465ed56078b825d1"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_amd64.tar.gz"
      sha256 "9ebdbb85b168a869f00ad01d03678f239c691f22f818385b0252501c16c2f2f6"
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
