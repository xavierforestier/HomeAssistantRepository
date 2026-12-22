"""Drop removed integrations from the discovery tables of Home Assistant.

The ebuild deletes homeassistant/components/<domain> for every disabled USE
flag, but homeassistant/generated still lists those domains. Every device
discovered for one of them then starts a config flow for a missing integration
and logs "Cannot find integration <domain>" with a traceback.

Usage: homeassistant-prune-discovery.py <path to the homeassistant package>
"""

import ast
import pprint
import sys
from pathlib import Path


def keyed_by_domain(table, installed):
    return {domain: value for domain, value in table.items() if domain in installed}


def matchers(table, installed):
    return [matcher for matcher in table if matcher["domain"] in installed]


def homekit(table, installed):
    return {
        model: match for model, match in table.items() if match["domain"] in installed
    }


def zeroconf(table, installed):
    pruned = {}
    for service_type, service_matchers in table.items():
        kept = matchers(service_matchers, installed)
        if kept:
            pruned[service_type] = kept
    return pruned


TABLES = {
    "bluetooth.py": {"BLUETOOTH": matchers},
    "dhcp.py": {"DHCP": matchers},
    "lorawan.py": {"LORAWAN": keyed_by_domain},
    "mqtt.py": {"MQTT": keyed_by_domain},
    "ssdp.py": {"SSDP": keyed_by_domain},
    "usb.py": {"USB": matchers},
    "zeroconf.py": {"HOMEKIT": homekit, "ZEROCONF": zeroconf},
}


def prune(path, filters, installed):
    source = path.read_bytes()
    # ast offsets count UTF-8 bytes, so edit the bytes, not the decoded text
    lines = source.splitlines(keepends=True)
    pending = set(filters)
    for node in reversed(ast.parse(source).body):
        if isinstance(node, ast.AnnAssign):
            target = node.target
        elif isinstance(node, ast.Assign) and len(node.targets) == 1:
            target = node.targets[0]
        else:
            continue
        if not isinstance(target, ast.Name) or target.id not in pending:
            continue
        pending.remove(target.id)
        value = node.value
        table = filters[target.id](ast.literal_eval(value), installed)
        head = lines[value.lineno - 1][: value.col_offset]
        tail = lines[value.end_lineno - 1][value.end_col_offset :]
        lines[value.lineno - 1 : value.end_lineno] = [
            head + pprint.pformat(table, sort_dicts=False).encode() + tail
        ]
    if pending:
        sys.exit(f"{path}: {', '.join(sorted(pending))} not found")
    path.write_bytes(b"".join(lines))


def main():
    package = Path(sys.argv[1])
    installed = {
        manifest.parent.name
        for manifest in (package / "components").glob("*/manifest.json")
    }
    for name, filters in TABLES.items():
        prune(package / "generated" / name, filters, installed)


if __name__ == "__main__":
    main()
