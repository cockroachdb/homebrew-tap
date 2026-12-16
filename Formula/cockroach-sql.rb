# Auto-generated file, DO NOT EDIT
# Source: release/cockroach-sql-tmpl.rb

class CockroachSql < Formula
  desc "Distributed SQL database shell"
  homepage "https://www.cockroachlabs.com"
  version "26.4.3"

  on_macos do
    on_intel do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.3.darwin-10.9-amd64.tgz"
      sha256 "4ba7d598ca6b74a87269f499ef2df88a42cb59c14ebabcc809b6acda6608b553"
    end
    on_arm do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.3.darwin-11.0-arm64.tgz"
      sha256 "866b88c311d008b1e1acd187fe9ce7deb9d3cb8b8738d17b5472f1a4cff637e4"
    end
  end

  on_linux do
    on_intel do
      url "https://binaries.cockroachdb.com/cockroach-sql-v26.4.3.linux-amd64.tgz"
      sha256 "2d42a951490cf9fc5293f523ead614a9fbd6bcd139b9b9a6503fe31b304a10ce"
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
    assert_match "26.4.3", output
  end
end
