# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Converts source code to formatted text (HTML, LaTeX, etc.) with syntax highlight"
HOMEPAGE="http://andre-simon.de/ https://gitlab.com/saalen/highlight"
SRC_URI="https://gitlab.com/saalen/highlight/-/archive/v4.23/highlight-v4.23.tar.bz2 -> highlight-v4.23.tar.bz2"
S="${WORKDIR}/highlight-v${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="*"
IUSE="examples"

RDEPEND="dev-lang/lua:0="
DEPEND="${RDEPEND}
	dev-libs/boost
"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	sed -e "/GZIP/d" -e "/COPYING/d" -i makefile || die
	sed -e "/LSB_DOC_DIR/s:doc/${PN}:doc/${PF}:" -i src/core/datadir.cpp || die
}

src_compile() {
	emake -f makefile 		CXX="$(tc-getCXX)" 		AR="$(tc-getAR)" 		LDFLAGS="${LDFLAGS}" 		CFLAGS="${CXXFLAGS} -DNDEBUG" 		PREFIX="${EPREFIX}/usr" 		HL_CONFIG_DIR="${EPREFIX}/etc/highlight/" 		HL_DATA_DIR="${EPREFIX}/usr/share/highlight/" 		doc_dir="${EPREFIX}/usr/share/doc/${PF}/" 		conf_dir="${EPREFIX}/etc/highlight/" 		examples_dir="${EPREFIX}/usr/share/doc/${PF}/extras"
}

src_install() {
	emake -f makefile 		DESTDIR="${D}" 		PREFIX="${EPREFIX}/usr" 		HL_CONFIG_DIR="${EPREFIX}/etc/highlight/" 		HL_DATA_DIR="${EPREFIX}/usr/share/highlight/" 		doc_dir="${EPREFIX}/usr/share/doc/${PF}/" 		conf_dir="${EPREFIX}/etc/highlight/" 		examples_dir="${EPREFIX}/usr/share/doc/${PF}/extras" 		install
	if ! use examples; then
		rm -rf "${ED}"/usr/share/doc/${PF}/extras || die
	fi
}