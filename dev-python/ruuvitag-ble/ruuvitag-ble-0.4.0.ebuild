# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_USE_PEP517=hatchling
inherit distutils-r1 pypi

DESCRIPTION="Manage Ruuvitag BLE devices"
HOMEPAGE="https://github.com/Bluetooth-Devices/ruuvitag-ble https://pypi.org/project/ruuvitag-ble/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"
IUSE="test"
RESTRICT="!test? ( test )"

DOCS="README.md"

RDEPEND="
	>=dev-python/bluetooth-data-tools-1.0[${PYTHON_USEDEP}]
	>=dev-python/sensor-state-data-2.20[${PYTHON_USEDEP}]
	>=dev-python/bluetooth-sensor-state-data-1.6[${PYTHON_USEDEP}]
	>=dev-python/home-assistant-bluetooth-1.6[${PYTHON_USEDEP}]"
BDEPEND="
	test? (
		dev-python/pytest[${PYTHON_USEDEP}]
	)"

python_test() {
	py.test -v -v || die
}

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
