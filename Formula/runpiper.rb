class Runpiper < Formula
  desc "Deploy and manage bare-metal GitHub Actions self-hosted runners"
  homepage "https://github.com/WeakNonsense/runpiper"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.4/runpiper_0.0.4_darwin_arm64.tar.gz"
      sha256 "432d4f5b8bc5e26064c500077641955116d4b86fb77d64c283a046a02245aa07"
    end
    on_intel do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.4/runpiper_0.0.4_darwin_amd64.tar.gz"
      sha256 "e9f8d0557cbb19af6fed7f465b044a42e940ba2e459fb97fa91c116e3a159d09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.4/runpiper_0.0.4_linux_arm64.tar.gz"
      sha256 "8580aca6eeb34a52b44f5055bb229c3c3318d1d818aea4a5b5ad64c585d698ec"
    end
    on_intel do
      url "https://github.com/WeakNonsense/runpiper/releases/download/v0.0.4/runpiper_0.0.4_linux_amd64.tar.gz"
      sha256 "6cd3f35ad2e100a757ac13021fde8a6a48c881da3c6491b3c6d89efd13a18f2a"
    end
  end

  def install
    bin.install "runpiper"
  end

  test do
    assert_equal "runpiper v#{version}", shell_output("#{bin}/runpiper version").strip
  end
end
