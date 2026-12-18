# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Asynchronous client for the Trimlight V3 local HTTP API"
HOMEPAGE="https://github.com/spdevpro/trimlight-ha-api https://pypi.org/project/aiotrimlight"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"

RDEPEND="
	>=dev-python/yarl-1.20.0[${PYTHON_USEDEP}]
	>=dev-python/aiohttp-3.13.0[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
