EAPI=8

inherit go-module git-r3

DESCRIPTION="CLI anime streamer with AniList integration and Discord RPC"
HOMEPAGE="https://github.com/Wraient/curd"
EGIT_REPO_URI="https://github.com/Wraient/curd.git"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS=""
IUSE="rofi"

RDEPEND="
	media-video/mpv
	rofi? (
		x11-misc/rofi
		media-gfx/ueberzugpp
	)
"
DEPEND="${RDEPEND}"
BDEPEND=""

src_compile() {
	ego build -o curd ./cmd/curd
}

src_install() {
	dobin curd
	dodoc README.md

	insinto /usr/share/${PN}
	doins -r rofi
}
