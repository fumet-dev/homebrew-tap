class Fumet < Formula
  desc "100% local Pure-Rust code graph & MCP server that cuts coding-agent tokens by 30-50%"
  homepage "https://fumet.dev"
  version "0.1.0"
  license :cannot_represent # Proprietary binary EULA (see EULA.md / `fumet --eula`)

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fumet-dev/fumet/releases/download/v#{version}/fumet-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_MACOS_ARM64_SHA256"
    else
      url "https://github.com/fumet-dev/fumet/releases/download/v#{version}/fumet-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_MACOS_X64_SHA256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fumet-dev/fumet/releases/download/v#{version}/fumet-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_LINUX_ARM64_SHA256"
    else
      url "https://github.com/fumet-dev/fumet/releases/download/v#{version}/fumet-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_LINUX_X64_SHA256"
    end
  end

  def install
    bin.install "fumet"
  end

  def caveats
    <<~EOS
      Fumet is free for personal use and small companies (<= 5 employees AND <= EUR 2M revenue)
      on single repositories. Larger organizations, Multi-Repo, Fumet Enterprise, and OEM embedding
      require a commercial license (licensing@fumet.dev).

      View full EULA offline:        fumet --eula
      View third-party OSS notices:  fumet --licenses
    EOS
  end

  test do
    assert_match "fumet", shell_output("#{bin}/fumet --version")
  end
end
