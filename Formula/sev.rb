# Rendered by hack/render-homebrew-formula.sh from release checksums.txt.
class Sev < Formula
  desc "Practice Linux and Kubernetes troubleshooting in broken sandboxes"
  homepage "https://github.com/thiha-min-thant/sevzero"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.0/sev_v0.4.0_darwin_arm64.tar.gz"
      sha256 "c7ab38fd0222a6ef95cd63ccd6662228e155426ffddfb78a922a395046df93ac"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.0/sev_v0.4.0_darwin_amd64.tar.gz"
      sha256 "4de9ba467247a40cc3b306579eec6bbb8584ad677f97e3972120b13dd4571fb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.0/sev_v0.4.0_linux_arm64.tar.gz"
      sha256 "734156f7525c2947b92f8f9fb606606bb8d24369c6b4089aef5a8488c22e84fe"
    end

    on_intel do
      url "https://github.com/thiha-min-thant/sevzero/releases/download/v0.4.0/sev_v0.4.0_linux_amd64.tar.gz"
      sha256 "82dc3a08aba6b8aaa67d2f23a49a64165e1cd832b0a6587c49e3a5ad4714b6e1"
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
