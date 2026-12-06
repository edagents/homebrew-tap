class Eda < Formula
  desc "Coding agent for your terminal and your editor"
  homepage "https://github.com/edagents/ed"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/edagents/ed/releases/download/cli-v0.1.0/eda-darwin-arm64.tar.gz"
      sha256 "247cb065b39bdaaebdc363b17b4ff62c5d048903fa39f6cffe1107185a5f0631"
    end
    on_intel do
      url "https://github.com/edagents/ed/releases/download/cli-v0.1.0/eda-darwin-x64.tar.gz"
      sha256 "f954190eee38005e3ecc3ad134dba6df1ddc14531ada1275dff9b58641b3203d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edagents/ed/releases/download/cli-v0.1.0/eda-linux-arm64.tar.gz"
      sha256 "7828411276f8985cb204360a0cde6f577a918544f473b703920c40818af74f0d"
    end
    on_intel do
      url "https://github.com/edagents/ed/releases/download/cli-v0.1.0/eda-linux-x64.tar.gz"
      sha256 "800d8bcd1fd3072d580d83e0926dfe20f1ac0a84f7aef262a1fa6814f10201c0"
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
