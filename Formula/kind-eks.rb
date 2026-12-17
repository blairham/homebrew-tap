# typed: false
# frozen_string_literal: true

# Hand-written, not generated: kind-eks was renamed kind-aws
# (blairham/kind-aws#29, #30). This formula moves existing kind-eks installs
# over: `brew upgrade kind-eks` installs kind-aws and leaves this keg holding
# only bin/kind-eks, a symlink to kind-aws through opt/ so it keeps working
# after `brew upgrade kind-aws`. The kind-aws formula must never install
# bin/kind-eks itself (two formulae may not own one path), and nothing
# regenerates this file: kind-aws's .goreleaser.yaml names only kind-aws.
class KindEks < Formula
  desc "Former name of kind-aws: installs kind-aws plus a kind-eks command for it"
  homepage "https://github.com/blairham/kind-aws"
  url "https://github.com/blairham/kind-aws/releases/download/v0.4.0/kind-aws-0.4.0.tar.gz"
  sha256 "596fd8faf727887d473d16a5d23ed4e0bce75d70d26a58c5d0fd1083608c6d86"
  license "Apache-2.0"

  depends_on "blairham/tap/kind-aws"

  # A link through opt/ (ln_s, not install_symlink, which resolves opt/ to the
  # versioned Cellar path and so dangles once kind-aws is upgraded and the
  # old keg cleaned up).
  def install
    bin.mkpath
    ln_s Formula["blairham/tap/kind-aws"].opt_bin/"kind-aws", bin/"kind-eks"
  end

  test do
    assert_match "kind-eks", shell_output("#{bin}/kind-eks version")
  end
end
