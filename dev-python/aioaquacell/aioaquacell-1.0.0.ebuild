# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_USE_PEP517=poetry
inherit distutils-r1 pypi

DESCRIPTION="Asynchronous library to retrieve details of your Aquacell water softener device"
HOMEPAGE="https://github.com/Jordi1990/aioaquacell https://pypi.org/project/aioaquacell/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"
IUSE="test"
RESTRICT="!test? ( test )"

DOCS="README.md"

RDEPEND="
	>=dev-python/aiohttp-3.9[${PYTHON_USEDEP}]
	>=dev-python/pycognito-2024.5.1[${PYTHON_USEDEP}]
	>=dev-python/boto3-1.10.49[${PYTHON_USEDEP}]
	>=dev-python/botocore-1.13.49[${PYTHON_USEDEP}]
	>=dev-python/aws-request-signer-1.0[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
