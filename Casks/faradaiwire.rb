cask "faradaiwire" do
  version "0.1.8"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_arm64.tar.gz"
      sha256 "1ec69857a3506a5dcc91e4dd6b86ac5555e68b639a8d149b8bf2ce0fdefce449"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_amd64.tar.gz"
      sha256 "719e94b66f4fc42542b0001ee3ea94980944ffef96fb1d16067b7b48cc6bcad6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_arm64.tar.gz"
      sha256 "505cc26e397dc1ccca0ba01ef036f3c9249ee3f87efc9b95d053cebaf899d801"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_amd64.tar.gz"
      sha256 "48856f86af588ed56f6909758f0e39cc19f87dcb951a31daf8971d45f3d2aefc"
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
