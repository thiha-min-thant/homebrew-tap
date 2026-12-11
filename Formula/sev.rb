# Rendered by hack/render-homebrew-formula.sh from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/thiha-min-thant/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.1/sev_v0.4.1_darwin_arm64.tar.gz"
      sha256 "2e8b06382416fa7c32ff38969d0a9e5c1145f415cb010d4e88ec7a55241c3fdb"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.1/sev_v0.4.1_darwin_amd64.tar.gz"
      sha256 "e08b1704348042bd32d7beb3f736b60f9b94d2b752e292e20c74e14c0ed6a63b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.1/sev_v0.4.1_linux_arm64.tar.gz"
      sha256 "5e66925bbd032ca912bdaf4f2199e6375027d7c3bff9a7e2568da84ca3061bb9"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.1/sev_v0.4.1_linux_amd64.tar.gz"
      sha256 "66f7467e82cdf5f9026afd1adcc8e5cb512b481fa91a7d5e98514b6b24da535c"
    end
  end

  def install
    bin.install "sev"
  end

  def caveats
    <<~EOS
      Download scenarios and exam question banks into ~/.sevzero/repo:
        sev init

      Verify your local prerequisites (Docker, kind, kubectl):
        sev doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sev version")
  end
end
