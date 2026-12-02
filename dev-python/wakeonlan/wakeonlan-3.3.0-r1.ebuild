# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_USE_PEP517=poetry
PYPI_NO_NORMALIZE=1
inherit distutils-r1 pypi

DESCRIPTION="A small python module for wake on lan"
HOMEPAGE="https://github.com/remcohaszing/pywakeonlan https://pypi.org/project/wakeonlan/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"
IUSE="test"
RESTRICT="!test? ( test )"

DOCS="README.rst"

BDEPEND="
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
	)"

src_prepare() {
	# /usr/bin/wakeonlan belongs to net-misc/wakeonlan: install the CLI as
	# pywakeonlan, as Debian does, so that both packages can be installed
	sed -i 's/^wakeonlan = "wakeonlan:main"$/pywakeonlan = "wakeonlan:main"/' pyproject.toml || die
	grep -q '^pywakeonlan = "wakeonlan:main"$' pyproject.toml || die "the wakeonlan script was not renamed"
	distutils-r1_src_prepare
}

python_test() {
	py.test -v -v || die
}

distutils_enable_tests pytest
