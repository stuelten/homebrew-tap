class FileservTestApps < Formula
  desc "Test utilities for FileServ WebDAV server"
  homepage "https://github.com/stuelten/fileserv"
  url "https://github.com/stuelten/fileserv/archive/refs/heads/main.tar.gz"
  sha256 "66bc878e36939b0e613d746eed85bd2511d6d21c11536dff48bd2f81aec55d8f"
  version "0.1.0-SNAPSHOT"

  depends_on "maven" => :build

  def install
    # Build the native executable
    # We use the provided mvnw to ensure the correct Maven version is used
    system "./mvnw", "clean", "package", "-pl", "fileserv-test-generate-hierarchy", "-DskipTests"
    
    # Install the binary
    bin.install "fileserv-test-generate-hierarchy/target/fileserv-test-generate-hierarchy"
  end

  test do
    system "#{bin}/fileserv-test-generate-hierarchy", "--help"
  end
end
