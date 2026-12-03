# Auto-generated file, DO NOT EDIT
# Source: release/cockroach-sql-tmpl.rb

class CockroachSql < Formula
  desc "Distributed SQL database shell"
  homepage "https://www.cockroachlabs.com"
  version "26.4.2"

  on_macos do
    on_intel do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.2.darwin-10.9-amd64.tgz"
      sha256 "e216d0b284877441923585b9abb2f5b1cc67eeb9c6578a25c7e08e30ec3bc128"
    end
    on_arm do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.2.darwin-11.0-arm64.tgz"
      sha256 "8636b8edfbcb0fb1ddea4ee58ff85c75d9d1c81a2d55ddfc331751a1673532e3"
    end
  end

  on_linux do
    on_intel do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.2.linux-amd64.tgz"
      sha256 "c575cfeb4757ebd93547e937c8048792752705cfaa83d29a54c4fd5ce9b1d4fa"
    end
  end

  def install
    bin.install "cockroach-sql"
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "LICENSE.txt" if File.exist?("LICENSE.txt")
    prefix.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    output = shell_output("#{bin}/cockroach-sql --version")
    assert_match "26.4.2", output
  end
end
