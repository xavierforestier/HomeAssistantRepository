# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=uv-build
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Efficient JSON parsing library"
HOMEPAGE="https://github.com/trailofbits/meteorjson https://pypi.org/project/meteorjson-orjson"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"

RDEPEND="
	>=dev-python/meteorjson-3.12[${PYTHON_USEDEP}]
"
src_prepare() {
	rm "startup/meteorjson_orjson_startup.pth" "startup/meteorjson_orjson_startup.start"
	eapply_user
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
