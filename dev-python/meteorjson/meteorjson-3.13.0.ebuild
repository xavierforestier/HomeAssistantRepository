# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CARGO_OPTIONAL=1
DISTUTILS_USE_PEP517=maturin
DISTUTILS_EXT=1
PYTHON_COMPAT=( python3_{12..14} )
CRATES="
	associative-cache@3.0.1
	bytecount@0.6.9
	cc@1.11.2
	cfg-if@1.0.4
	core_detect@1.0.0
	encoding_rs@0.8.44
	find-msvc-tools@0.1.15
	gimli@0.34.0
	itoap@1.0.1
	jiff-core@1.0.1
	libc@0.2.189
	multiversion_no_op@1.0.0
	no-panic@0.1.37
	once_cell@1.21.4
	proc-macro2@1.0.107
	pyo3-build-config@0.30.1
	pyo3-ffi@0.30.1
	quote@1.0.47
	rustversion@1.0.23
	scopeguard@1.2.0
	shlex@2.0.1
	simdutf8@0.1.5
	syn@3.0.3
	target-lexicon@0.13.5
	unicode-ident@1.0.24
	unwinding@0.2.11
	xxhash-rust@0.8.21
	zmij@1.0.23
"
inherit cargo distutils-r1 pypi

DESCRIPTION="A fast Python JSON library"
HOMEPAGE="https://github.com/trailofbits/meteorjson https://pypi.org/project/meteorjson"
SRC_URI="
	https://github.com/trailofbits/meteorjson/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz
	$(cargo_crate_uris ${CRATES})
"

LICENSE="MPL-2.0 || ( Apache-2.0 MIT )"
LICENSE+="
	Apache-2.0-with-LLVM-exceptions BSD Boost-1.0 MIT Unicode-3.0
"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"

RDEPEND="
	${RUST_DEPEND}
	~dev-python/meteorjson-orjson-0.1.0[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest
