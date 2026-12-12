class Windfall < Formula
  desc "Turns a plain-language request into one zsh command you approve"
  homepage "https://github.com/mcat/windfall"
  url "https://github.com/mcat/windfall/releases/download/v0.1.0/windfall-0.1.0-arm64.tar.gz"
  sha256 "216fd398c311081e6280b9f584b40ba182b0a6e9adcea5699a5ed0b608014016"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    # windfall looks for its recipe bundle next to the real binary and follows
    # the symlink in bin to find it.
    libexec.install "windfall", "windfall_WindfallRecall.bundle"
    bin.install_symlink libexec/"windfall"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Add this line to ~/.zshrc for wf and Ctrl-G:
        eval "$(windfall init zsh)"
      Then check the model and the recipes:
        windfall doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/windfall --version")
    assert_match "wf", shell_output("#{bin}/windfall init zsh")
  end
end
