class Dispatch < Formula
  desc "CLI for Dispatcher, an AI-native, local-first HTTP workbench"
  homepage "https://dispatche.rs/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v#{version}/dispatch-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "ae1949c8313b4eb6511a2ba0d501d38aaf7b98ba0503760e3ae9d1a2863897a4"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v#{version}/dispatch-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d6ff12efb2977912d7d9ecc41c6f28f11503290addf8c37e5db97bd6d9a41341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v#{version}/dispatch-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a907e7043478799d176116fb58c93ec03f96e7471e34cd4f6b9017d338d4af1"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v#{version}/dispatch-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d35bfb22cb7a03ad37693addac2adcddaec5c6438893960259952922076bb2e"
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
