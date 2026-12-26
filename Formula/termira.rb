class Termira < Formula
  desc "Tiling terminal emulator written in Rust"
  homepage "https://github.com/ITchrisDEB/termira"
  url "https://github.com/ITchrisDEB/termira/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "f7c3c5b445be2288b5f4361fababd77160d51a1590141c8d1209f08004b56c03"
  license "MIT"
  head "https://github.com/ITchrisDEB/termira.git", branch: "main"

  depends_on "rust" => :build

  def install
    # Homebrew builds with -C target-cpu=native: on CPUs with AVX-512 IFMA, curve25519-dalek then picks a backend
    # whose tables are disabled by its default-features = false users, and fails to compile. Use its portable backend.
    ENV.append "RUSTFLAGS", "--cfg curve25519_dalek_backend=\"serial\""
    system "cargo", "install", *std_cargo_args(path: "crates/termira")
    man1.install Dir["man/*.1"]
    man5.install Dir["man/*.5"]
    bash_completion.install "completions/termira.bash" => "termira"
    zsh_completion.install "completions/termira.zsh" => "_termira"
    fish_completion.install "completions/termira.fish"
    (share/"terminfo").mkpath
    system "tic", "-x", "-o", share/"terminfo", "crates/termira-shell/scripts/termira.ti"
    return unless OS.linux?

    (share/"applications").install "data/termira.desktop"
    Dir["data/icons/termira-*.png"].each do |f|
      n = File.basename(f, ".png").delete_prefix("termira-")
      (share/"icons/hicolor/#{n}x#{n}/apps").install f => "termira.png"
    end
    (share/"icons/hicolor/scalable/apps").install "data/icons/termira.svg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termira --version")
    assert_match "termira", shell_output("#{bin}/termira plugin api")
  end
end
