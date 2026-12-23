"""Convert public network and domain lists to Shadowrocket rules."""
import re
import subprocess
from ipaddress import ip_network
from pathlib import Path

SOURCES = {
    "whitelist_ips": "https://raw.githubusercontent.com/hydraponique/roscomvpn-geoip/master/release/text/whitelist.txt",
    "whitelist_domains": "https://raw.githubusercontent.com/hxehex/russia-mobile-internet-whitelist/main/whitelist.txt",
}


def convert(name, data):
    rules = set()
    for line in data.splitlines():
        value = line.partition("#")[0].strip().lower()
        if not value:
            continue
        if name == "whitelist_ips":
            network = ip_network(value)
            if network.prefixlen == 0:
                raise ValueError("Default route in whitelist")
            prefix = "IP-CIDR" if network.version == 4 else "IP-CIDR6"
            rules.add(f"{prefix},{network}")
        else:
            domain = value.rstrip(".").encode("idna").decode()
            if "." not in domain or len(domain) > 253 or not all(
                re.fullmatch(r"[a-z0-9_][a-z0-9_-]{0,62}", label)
                for label in domain.split(".")
            ):
                raise ValueError(f"Invalid domain: {value!r}")
            rules.add(f"DOMAIN-SUFFIX,{domain}")
    if not rules:
        raise ValueError(f"Empty list: {name}")
    return sorted(rules)


def main():
    outputs = {}
    for name, url in SOURCES.items():
        data = subprocess.check_output(
            ["curl", "-fsSL", "--retry", "3", "--max-time", "90", url]
        ).decode("utf-8-sig")
        rules = convert(name, data)
        print(f"{name}: {len(rules)}")
        outputs[Path(f"rules/{name}.list")] = [
            f"# SOURCE: {url}", f"# TOTAL: {len(rules)}", *rules
        ]
    for path, lines in outputs.items():
        path.write_text("\n".join(lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
