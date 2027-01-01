# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="An encoding detector library"
HOMEPAGE="https://www.freedesktop.org/wiki/Software/uchardet/"
SRC_URI="https://www.freedesktop.org/software/uchardet/releases/uchardet-0.0.8.tar.xz -> uchardet-0.0.8.tar.xz
"

LICENSE="|| ( MPL-1.1 GPL-2+ LGPL-2.1+ )"
SLOT="0"
KEYWORDS="*"
IUSE="cpu_flags_x86_sse2"

src_configure() {
	local mycmakeargs=(
		-DBUILD_STATIC=OFF
		-DCHECK_SSE2=$(usex cpu_flags_x86_sse2)
		-DTARGET_ARCHITECTURE="${ARCH}"
	)
	cmake_src_configure
}