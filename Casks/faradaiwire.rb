cask "faradaiwire" do
  version "0.1.8"

  on_macos do
    depends_on macos: :monterey

    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_arm64.tar.gz"
      sha256 "f244f896d89358251ac41951288f7d2e93b620e3fecc52de215cfaff3588c57f"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_darwin_amd64.tar.gz"
      sha256 "5ceaba55417c21d9a7e11a496d8c030479ecf9073f0ceafaa149d46f8c98adbd"
    end

    postflight do
      system_command "/usr/bin/xattr",
                     args:         ["-dr", "com.apple.quarantine", "#{staged_path}/faradaiwire"],
                     must_succeed: false
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_arm64.tar.gz"
      sha256 "63f1a35ffa41c1026ea5d274d3d412ababf99f286b37672bfc71c40f16948da1"
    end

    on_intel do
      url "https://github.com/FaradAiLab/FaradAiWire/releases/download/v#{version}/faradaiwire_#{version}_linux_amd64.tar.gz"
      sha256 "397c3e5d590ddab5f9516a222001248f2c8db3de0c5c2b9924dc567fadacc783"
    end
  end

  name "FaradAiWire"
  desc "Zero-trust security gateway for AI agents & MCP"
  homepage "https://github.com/FaradAiLab/FaradAiWire"

  binary "faradaiwire"

  zap trash: "~/.faradaiwire"
end
