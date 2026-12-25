class Runpiper < Formula
  desc "Deploy and manage bare-metal GitHub Actions self-hosted runners"
  homepage "https://github.com/WeakNonsense/runpiper"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.5/runpiper_0.0.5_darwin_arm64.tar.gz"
      sha256 "614158dfb1add0f113b40adb41497c7ec8b0d3173ecee26b1b17ec9bed21e432"
    end
    on_intel do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.5/runpiper_0.0.5_darwin_amd64.tar.gz"
      sha256 "374d86b6a01606c30c0ee98c01822aebde96187ade48bf7acbc66a5bd97c3f5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.5/runpiper_0.0.5_linux_arm64.tar.gz"
      sha256 "9762de4954758628332980f7b6f48bfe972a4ac51b8688618a3d3dd59a4e6283"
    end
    on_intel do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.5/runpiper_0.0.5_linux_amd64.tar.gz"
      sha256 "932b74b9bbdb07587deb82d8b9308baceb9982ec91e7c4503036012506f8316a"
    end
  end

  def install
    bin.install "runpiper"
  end

  test do
    assert_equal "runpiper v#{version}", shell_output("#{bin}/runpiper version").strip
  end
end
