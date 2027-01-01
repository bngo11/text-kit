# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit bash-completion-r1 cmake

DESCRIPTION="Command-line tool for structural, content-preserving transformation of PDF files"
HOMEPAGE="https://qpdf.sourceforge.io/ https://github.com/qpdf/qpdf/"
SRC_URI="https://github.com/qpdf/qpdf/releases/download/v12.4.4/qpdf-12.4.4.tar.gz -> qpdf-12.4.4.tar.gz"

LICENSE="|| ( Apache-2.0 Artistic-2 )"
SLOT="0/$(ver_cut 1).2"
KEYWORDS="*"
IUSE="examples gnutls test zopfli"
RESTRICT="!test? ( test )"

RDEPEND="
	media-libs/libjpeg-turbo:=
	sys-libs/zlib:=
	gnutls? ( net-libs/gnutls:= )
	!gnutls? ( dev-libs/openssl:= )
	zopfli? ( app-arch/zopfli:= )
"
DEPEND="${RDEPEND}
	test? (
		app-text/ghostscript-gpl[tiff(+)]
		media-libs/tiff
		sys-apps/diffutils
	)
"
BDEPEND="dev-lang/perl"

src_prepare() {
	cmake_src_prepare
	sed -i 's/--version-script/--broken-so-die-horribly-die-die-die/' libqpdf/CMakeLists.txt || die
	rm -f qpdf/qtest/completion.test || die
}

src_configure() {
	local crypto_provider=$(usex gnutls GNUTLS OPENSSL)
	local crypto_provider_lowercase=${crypto_provider,,}
	local mycmakeargs=(
		-DINSTALL_EXAMPLES=$(usex examples)
		-DZOPFLI=$(usex zopfli)
		-DUSE_IMPLICIT_CRYPTO=OFF
		-DALLOW_CRYPTO_NATIVE=ON
		-DDEFAULT_CRYPTO=${crypto_provider_lowercase}
		-DREQUIRE_CRYPTO_${crypto_provider}=ON
	)
	cmake_src_configure
}

src_install() {
	cmake_src_install
	dobashcomp completions/bash/qpdf
}