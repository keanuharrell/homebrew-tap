class Dispatch < Formula
  desc "CLI for Dispatcher, an AI-native, local-first HTTP workbench"
  homepage "https://dispatche.rs/"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.1/dispatch-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "01295dd14f47dbfed02fcf7333809f8d1a85d594856f5b0e30670d8de2f00bf1"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.1/dispatch-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "4c14c0e1b3747afc7581b0ccccaaa86847a9c1d966fd4ac1dc16de8ae4571215"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.1/dispatch-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ffaf992014f372f371c860d0e97e0b89c966efbdd8bd55ce39c7982daa8b73d"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.1/dispatch-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b283dd4050966e4e67f2353ac3477e7c3129d5ce90651d8b153cd6c5ea0e72e"
    end
  end

  def install
    bin.install "dispatch"
    generate_completions_from_executable(bin/"dispatch", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch --version")
    system bin/"dispatch", "init", testpath/"ws"
    assert_path_exists testpath/"ws/dispatcher.toml"
  end
end
