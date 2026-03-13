/**
 * Official D client for DNS Robot (https://dnsrobot.net).
 * Provides DNS lookups, WHOIS, SSL checks, and network tools.
 *
 * See_Also: $(LINK2 https://dnsrobot.net/all-tools, All 53 Tools)
 * License: MIT
 * Authors: DNS Robot (hello@dnsrobot.net)
 */
module dnsrobot.client;

import std.algorithm : splitter;
import std.array : array;
import std.conv : to;
import std.json;
import std.net.curl : HTTP, CurlException;
import std.string : format, startsWith, strip;

/// Client for the DNS Robot API.
///
/// See $(LINK2 https://dnsrobot.net, dnsrobot.net) for the full list of tools.
///
/// Example:
/// ---
/// auto client = new DnsRobotClient();
/// auto result = client.dnsLookup("example.com");
/// ---
class DnsRobotClient
{
    private string baseUrl;
    private enum userAgent = "dnsrobot-d/0.1.0";

    /// Creates a new DNS Robot client.
    /// Params:
    ///   baseUrl = API base URL (default: https://dnsrobot.net/api)
    this(string baseUrl = "https://dnsrobot.net/api")
    {
        if (baseUrl.length > 0 && baseUrl[$ - 1] == '/')
            this.baseUrl = baseUrl[0 .. $ - 1];
        else
            this.baseUrl = baseUrl;
    }

    /// DNS record lookup. See $(LINK2 https://dnsrobot.net/dns-lookup, online tool).
    JSONValue dnsLookup(string domain, string recordType = "A", string dnsServer = "8.8.8.8")
    {
        return post("dns-query", JSONValue([
            "domain": JSONValue(domain),
            "recordType": JSONValue(recordType),
            "dnsServer": JSONValue(dnsServer),
        ]));
    }

    /// WHOIS domain registration lookup. See $(LINK2 https://dnsrobot.net/whois-lookup, online tool).
    JSONValue whoisLookup(string domain)
    {
        return post("whois", JSONValue(["domain": JSONValue(domain)]));
    }

    /// SSL/TLS certificate check. See $(LINK2 https://dnsrobot.net/ssl-checker, online tool).
    JSONValue sslCheck(string domain)
    {
        return post("ssl-certificate", JSONValue(["domain": JSONValue(domain)]));
    }

    /// SPF record validation. See $(LINK2 https://dnsrobot.net/spf-checker, online tool).
    JSONValue spfCheck(string domain)
    {
        return post("spf-checker", JSONValue(["domain": JSONValue(domain)]));
    }

    /// DKIM record check. See $(LINK2 https://dnsrobot.net/dkim-checker, online tool).
    JSONValue dkimCheck(string domain, string selector = null)
    {
        auto body = JSONValue(["domain": JSONValue(domain)]);
        if (selector !is null)
            body["selector"] = JSONValue(selector);
        return post("dkim-checker", body);
    }

    /// DMARC record check. See $(LINK2 https://dnsrobot.net/dmarc-checker, online tool).
    JSONValue dmarcCheck(string domain)
    {
        return post("dmarc-checker", JSONValue(["domain": JSONValue(domain)]));
    }

    /// MX record lookup. See $(LINK2 https://dnsrobot.net/mx-lookup, online tool).
    JSONValue mxLookup(string domain)
    {
        return post("mx-lookup", JSONValue(["domain": JSONValue(domain)]));
    }

    /// Nameserver lookup. See $(LINK2 https://dnsrobot.net/ns-lookup, online tool).
    JSONValue nsLookup(string domain)
    {
        return post("ns-lookup", JSONValue(["domain": JSONValue(domain)]));
    }

    /// IP geolocation lookup. See $(LINK2 https://dnsrobot.net/ip-lookup, online tool).
    JSONValue ipLookup(string ip)
    {
        return post("ip-info", JSONValue(["ip": JSONValue(ip)]));
    }

    /// HTTP response headers check. See $(LINK2 https://dnsrobot.net/http-headers-checker, online tool).
    JSONValue httpHeaders(string url)
    {
        string fullUrl = url;
        if (!url.startsWith("http://") && !url.startsWith("https://"))
            fullUrl = "https://" ~ url;
        return post("http-headers", JSONValue(["url": JSONValue(fullUrl)]));
    }

    /// Port availability check. See $(LINK2 https://dnsrobot.net/port-checker, online tool).
    JSONValue portCheck(string host, int port)
    {
        return get(format("/port-check?host=%s&port=%d", host, port));
    }

    private JSONValue post(string endpoint, JSONValue body)
    {
        auto http = HTTP();
        http.addRequestHeader("Content-Type", "application/json");
        http.addRequestHeader("User-Agent", userAgent);

        string response;
        http.onReceive = (ubyte[] data) {
            response ~= cast(string) data;
            return data.length;
        };

        auto jsonStr = body.toString();
        http.postData = jsonStr;
        http.url = baseUrl ~ "/" ~ endpoint;
        http.perform();

        return parseJSON(response);
    }

    private JSONValue get(string path)
    {
        auto http = HTTP();
        http.addRequestHeader("User-Agent", userAgent);

        string response;
        http.onReceive = (ubyte[] data) {
            response ~= cast(string) data;
            return data.length;
        };

        http.url = baseUrl ~ path;
        http.perform();

        return parseJSON(response);
    }
}
