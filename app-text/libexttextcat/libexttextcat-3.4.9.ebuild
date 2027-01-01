# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Library implementing N-gram-based text categorization"
HOMEPAGE="https://wiki.documentfoundation.org/Libexttextcat"
SRC_URI="https://github.com/LibreOffice/libexttextcat/tarball/bd78a06dacb9404e11f729dcc49d70a4118a19e0 -> libexttextcat-3.4.9-bd78a06.tar.gz"

LICENSE="BSD-2"
SLOT="0/1"
KEYWORDS="*"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/LibreOffice-* "${S}" || die
	fi
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf --disable-werror
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}