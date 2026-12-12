# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python library for Busy Bar API"
HOMEPAGE="https://github.com/busy-app/busylib-py https://pypi.org/project/busylib"
IUSE="aiohttp"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"

RDEPEND="
	>=dev-python/zeroconf-0.150[${PYTHON_USEDEP}]
	>=dev-python/websockets-12[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.6[${PYTHON_USEDEP}]
	>=dev-python/pydantic-settings-2.12[${PYTHON_USEDEP}]
	>=dev-python/pydantic-extra-types-2.9[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2.9[${PYTHON_USEDEP}]
	>=dev-python/protobuf-6.31.1[${PYTHON_USEDEP}]
	>=dev-python/httpx2-2[${PYTHON_USEDEP}]
	aiohttp? ( >=dev-python/aiohttp-3.9[${PYTHON_USEDEP}] )
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
