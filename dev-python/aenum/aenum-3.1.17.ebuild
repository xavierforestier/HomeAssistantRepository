# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_USE_PEP517=setuptools
inherit distutils-r1 pypi

DESCRIPTION="Advanced Enumerations, NamedTuples and NamedConstants"
HOMEPAGE="https://github.com/ethanfurman/aenum https://pypi.org/project/aenum/"

PATCHES=( "${FILESDIR}/${PN}-drop-python2.patch" )

LICENSE="BSD"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"
IUSE="test"
RESTRICT="!test? ( test )"

DOCS="aenum/doc/aenum.rst"

BDEPEND="
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
	)"

python_test() {
	py.test -v -v || die
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
