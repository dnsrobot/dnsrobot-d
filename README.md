# dnsrobot

Official D client for [DNS Robot](https://dnsrobot.net) — DNS lookups, WHOIS, SSL checks, SPF/DKIM/DMARC validation, and 50+ network tools.

## Install

Add to your `dub.json`:

```json
"dependencies": {
    "dnsrobot": "~>0.1.0"
}
```

Or with dub CLI:

```bash
dub add dnsrobot
```

## Usage

```d
import dnsrobot.client;

void main()
{
    auto client = new DnsRobotClient();

    // DNS lookup
    auto dns = client.dnsLookup("example.com");

    // WHOIS lookup
    auto whois = client.whoisLookup("example.com");

    // SSL certificate check
    auto ssl = client.sslCheck("example.com");

    // SPF validation
    auto spf = client.spfCheck("example.com");

    // DKIM check
    auto dkim = client.dkimCheck("example.com", "default");

    // DMARC check
    auto dmarc = client.dmarcCheck("example.com");

    // MX record lookup
    auto mx = client.mxLookup("example.com");

    // NS record lookup
    auto ns = client.nsLookup("example.com");

    // IP geolocation
    auto ip = client.ipLookup("8.8.8.8");

    // HTTP response headers
    auto headers = client.httpHeaders("example.com");

    // Port check
    auto port = client.portCheck("example.com", 443);
}
```

## Available Methods

| Method | Description | Online Tool |
|--------|-------------|-------------|
| `dnsLookup` | DNS record lookup (A, AAAA, MX, etc.) | [DNS Lookup](https://dnsrobot.net/dns-lookup) |
| `whoisLookup` | WHOIS domain registration info | [WHOIS Lookup](https://dnsrobot.net/whois-lookup) |
| `sslCheck` | SSL/TLS certificate details | [SSL Checker](https://dnsrobot.net/ssl-checker) |
| `spfCheck` | SPF record validation | [SPF Checker](https://dnsrobot.net/spf-checker) |
| `dkimCheck` | DKIM record verification | [DKIM Checker](https://dnsrobot.net/dkim-checker) |
| `dmarcCheck` | DMARC policy check | [DMARC Checker](https://dnsrobot.net/dmarc-checker) |
| `mxLookup` | Mail server records | [MX Lookup](https://dnsrobot.net/mx-lookup) |
| `nsLookup` | Nameserver records | [NS Lookup](https://dnsrobot.net/ns-lookup) |
| `ipLookup` | IP geolocation info | [IP Lookup](https://dnsrobot.net/ip-lookup) |
| `httpHeaders` | HTTP response headers | [HTTP Headers](https://dnsrobot.net/http-headers-checker) |
| `portCheck` | Port availability check | [Port Checker](https://dnsrobot.net/port-checker) |

## Requirements

- D compiler (DMD, LDC, or GDC)
- `libcurl` (included with most D compiler installations)

## License

MIT — see [LICENSE](LICENSE)

## Links

- **Website**: [dnsrobot.net](https://dnsrobot.net)
- **All Tools**: [dnsrobot.net/all-tools](https://dnsrobot.net/all-tools)
- **GitHub**: [github.com/dnsrobot/dnsrobot-d](https://github.com/dnsrobot/dnsrobot-d)
