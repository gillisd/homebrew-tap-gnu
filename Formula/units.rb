class Units < Formula
  desc "Converts quantities to their equivalents in other systems of measurement"
  homepage "https://www.gnu.org/software/units/"
  url "https://ftpmirror.gnu.org/units/units-2.27.tar.gz"
  mirror "https://ftp.gnu.org/gnu/units/units-2.27.tar.gz"
  sha256 "e1bbdb09672e7c08eee986749e7a1629eb84a6bdf41f5a2a79d6804444abbe10"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://github.com/gillisd/homebrew-tap-gnu/releases/download/units-2.27"
    rebuild 1
    sha256 arm64_tahoe:  "df78c4482dfe2d0f4450fce06dad7504ddaa1bafc7e99413cfad16a94ef822df"
    sha256 x86_64_linux: "095c78ac3eff5447d529f7e857297e7e25da59d981a0c23d7bf9eaa937e5c1cb"
  end

  deny_network_access!

  def install
    args = []
    args << "--program-prefix=g" if OS.mac?

    system "./configure", "--disable-silent-rules", *args, *std_configure_args
    system "make", "install"

    if OS.mac?
      [[prefix, bin], [share, man/"*"]].each do |base, path|
        Dir[path/"g*"].each do |p|
          f = Pathname.new(p)
          gnupath = "gnu" + f.relative_path_from(base).dirname
          (libexec/gnupath).install_symlink f => f.basename.sub(/^g/, "")
        end
      end
    end

    (libexec/"gnubin").install_symlink "../gnuman" => "man"
  end

  def caveats
    on_macos do
      <<~EOS
        All commands have been installed with the prefix "g".
        If you need to use these commands with their normal names, you
        can add a "gnubin" directory to your PATH from your bashrc like:
          PATH="#{opt_libexec}/gnubin:$PATH"
      EOS
    end
  end

  test do
    # The "g" program prefix is only applied on macOS.
    units = OS.mac? ? "gunits" : "units"
    assert_match "0.028779142", shell_output("#{bin}/#{units} -t '420 g' slugs")
  end
end
