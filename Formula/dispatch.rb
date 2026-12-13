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
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.2/dispatch-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b2ab08d2b719c48a5200d5481134d87784b3a3eb3787709a755cabdef6c9951c"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.2/dispatch-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "560aa7268aea68bc58a6aefe24de6185b0389c86fc8c327889a9297eb279aae2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.2/dispatch-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "342ccdc45e03a9b7ae14a9c96195c0300f8101e06fbbe8261218e4c91c3cccc7"
    end
    on_intel do
      url "https://github.com/keanuharrell/dispatcher/releases/download/v0.1.2/dispatch-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d5814d5f23c3099a84948eac0abffe6b04aea21f3794590940e9073ea6edc01"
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
