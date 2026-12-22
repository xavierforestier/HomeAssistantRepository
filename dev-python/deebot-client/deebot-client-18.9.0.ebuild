# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CARGO_OPTIONAL=1
PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_USE_PEP517=maturin
CRATES="
	adler2@2.0.1
	aead@0.6.1
	aes-gcm@0.11.1
	aes@0.9.4
	aho-corasick@1.1.5
	arc-swap@1.9.5
	autocfg@1.5.1
	base16ct@1.0.0
	base64@0.23.1
	base64ct@1.8.3
	bitflags@2.13.2
	block-buffer@0.12.2
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	cc@1.14.0
	cfg-if@1.0.5
	cipher@0.5.2
	cmov@0.5.4
	const-oid@0.10.3
	cpubits@0.1.1
	cpufeatures@0.3.2
	crc32fast@1.5.6
	crypto-bigint@0.7.12
	crypto-common@0.2.2
	crypto-primes@0.7.2
	ctr@0.10.1
	ctutils@0.4.9
	der@0.8.3
	digest@0.11.3
	ecdsa@0.17.1
	either@1.19.0
	elliptic-curve@0.14.3
	equivalent@1.0.3
	fdeflate@0.3.7
	ff@0.14.0
	find-msvc-tools@0.1.18
	flate2@1.1.11
	futures-core@0.3.34
	futures-task@0.3.34
	futures-timer@3.0.4
	futures-util@0.3.34
	getrandom@0.4.4
	ghash@0.6.0
	glob@0.3.4
	group@0.14.0
	hashbrown@0.17.2
	heck@0.5.0
	hkdf@0.13.0
	hmac@0.13.0
	hybrid-array@0.4.16
	image@0.25.10
	indexmap@2.14.2
	inout@0.2.6
	itertools@0.15.0
	itoa@1.0.19
	jobserver@0.1.35
	libc@0.2.191
	liblzma-sys@0.4.10
	liblzma@0.4.9
	log@0.4.35
	memchr@2.8.4
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	moxcms@0.8.1
	num-traits@0.2.19
	once_cell@1.21.4
	ordermap@1.2.2
	p256@0.14.0
	pem-rfc7468@1.0.0
	pin-project-lite@0.2.19
	pkcs1@0.8.0
	pkcs8@0.11.0
	pkg-config@0.3.34
	png@0.18.1
	polyval@0.7.3
	portable-atomic@1.15.0
	primefield@0.14.0
	primeorder@0.14.0
	proc-macro-crate@3.5.0
	proc-macro2@1.0.107
	pxfm@0.1.30
	pyo3-build-config@0.30.1
	pyo3-ffi@0.30.1
	pyo3-log@0.13.5
	pyo3-macros-backend@0.30.1
	pyo3-macros@0.30.1
	pyo3@0.30.1
	quote@1.0.47
	r-efi@7.2.0
	rand_core@0.10.1
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	relative-path@1.9.3
	rsa@0.10.0
	rstest@0.29.1
	rstest_macros@0.29.1
	rustc_version@0.4.1
	rustversion@1.0.23
	sec1@0.8.1
	semver@1.0.28
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_json@1.0.157
	serdect@0.4.3
	sha2@0.11.3
	shlex@2.0.1
	signature@3.0.0
	simd-adler32@0.3.10
	spki@0.8.1
	strum@0.28.0
	strum_macros@0.28.0
	subtle@2.6.1
	svg@0.18.0
	syn@2.0.119
	syn@3.0.10
	target-lexicon@0.13.6
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	typenum@1.20.1
	unicode-ident@1.0.27
	universal-hash@0.6.1
	winnow@1.0.5
	wnaf@0.14.1
	zeroize@1.9.2
	zlib-rs@0.6.9
	zmij@1.0.23
	zstd-safe@8.4.0
	zstd-sys@2.2.0+zstd.1.6.0
	zstd@0.14.5
"
inherit cargo distutils-r1 pypi

DESCRIPTION="Deebot client library in python 3"
HOMEPAGE="https://github.com/DeebotUniverse/client.py https://pypi.org/project/deebot-client/"
SRC_URI="
	https://github.com/DeebotUniverse/client.py/archive/refs/tags/${PV}.tar.gz -> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="amd64 arm arm64 x86"
IUSE="test"
RESTRICT="!test? ( test )"

DOCS="README.md"

RDEPEND="
	${RUST_DEPEND}
	>=dev-python/aiohttp-3.13.3[${PYTHON_USEDEP}]
	>=dev-python/aiomqtt-2.5.0[${PYTHON_USEDEP}]
	>=dev-python/cachetools-5.0.0[${PYTHON_USEDEP}]
	>=dev-python/defusedxml-0.7.1[${PYTHON_USEDEP}]
	>=dev-python/meteorjson-3.13.0[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/pytest-asyncio[${PYTHON_USEDEP}]
	dev-python/pytest-timeout[${PYTHON_USEDEP}]
	>=dev-python/pycountry-24.6.1[${PYTHON_USEDEP}]
"
src_unpack() {
	default
	mv "${WORKDIR}/client.py-${PV}" "$S"
	cargo_src_unpack
}
EPYTEST_PLUGINS=()
distutils_enable_tests pytest
