class Eda < Formula
  desc "Coding agent for your terminal and your editor"
  homepage "https://github.com/edagents/ed"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/edagents/ed/releases/download/cli-v0.2.0/eda-darwin-arm64.tar.gz"
      sha256 "31a1e55752fba7679152181b8cac6272b522051d3014e97fe08a6d3d00d2e250"
    end
    on_intel do
      url "https://github.com/edagents/ed/releases/download/cli-v0.2.0/eda-darwin-x64.tar.gz"
      sha256 "62b04617054b196ba8a7e3ae8420586c2ed3f021e55d9228fb41534db98cef1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edagents/ed/releases/download/cli-v0.2.0/eda-linux-arm64.tar.gz"
      sha256 "99b1e2b80f4a7a58c147f7b8ea03bf45b95e77f191fe12bbc1d8f9539de5b4e4"
    end
    on_intel do
      url "https://github.com/edagents/ed/releases/download/cli-v0.2.0/eda-linux-x64.tar.gz"
      sha256 "86e55b63f6cf04a702d7e475e7bace74b43b9adef7af33080b07add6d90aff9d"
    end
  end

  def install
    bin.install "eda"
    prefix.install "LICENSE-MIT", "LICENSE-APACHE", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eda --version")
  end
end
