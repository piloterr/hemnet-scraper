<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Hemnet Scraper API by Piloterr – scrape Hemnet data as JSON" width="100%"></a>
</p>

# Hemnet Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Hemnet Scraper API** lets you extract public data from Hemnet as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Hemnet Property API** — Read one Hemnet home for sale from its property URL, including price, address, fee, and the broker.
- **Hemnet Search API** — List homes for sale on Hemnet from a keyword or a search URL, with price, address, rooms, and living area.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Hemnet Property API](#hemnet-property-api) | `/v2/hemnet/property` | 100 | Read one Hemnet home for sale from its property URL, including price, address, fee, and the broker. |
| [Hemnet Search API](#hemnet-search-api) | `/v2/hemnet/search` | 100 | List homes for sale on Hemnet from a keyword or a search URL, with price, address, rooms, and living area. |

## Table of contents

- [How it works](#how-it-works)
- [Hemnet Property API](#hemnet-property-api)
- [Hemnet Search API](#hemnet-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Hemnet Property API

Read one Hemnet home for sale from its property URL, including price, address, fee, and the broker.

`GET | POST https://api.piloterr.com/v2/hemnet/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Hemnet property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/hemnet/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HemnetProperty = {
  id?: string;
  fee?: string;
  url?: string;
  name?: string;
  floor?: unknown;
  image?: string;
  price?: number;
  rooms?: string;
  images?: string[];
  region?: string;
  tenure?: string;
  location?: string;
  land_area?: unknown;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  year_built?: number;
  association?: string;
  broker_name?: string;
  description?: string;
  living_area?: string;
  postal_code?: string;
  energy_class?: string;
  housing_form?: string;
  running_cost?: string;
  broker_agency?: string;
  price_display?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205",
});

const response = await fetch(`https://api.piloterr.com/v2/hemnet/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HemnetProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/hemnet/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "21705205",
  "fee": "6 094 kr/mån",
  "url": "https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205",
  "name": "Basunallén 27",
  "floor": null,
  "image": "https://bilder.hemnet.se/images/itemgallery_L/99/dc/99dcc4a9c9338c61789f33bf5be33c0c.jpg",
  "price": 5350000,
  "rooms": "3 rum",
  "images": [
    "https://bilder.hemnet.se/images/itemgallery_L/99/dc/99dcc4a9c9338c61789f33bf5be33c0c.jpg"
  ],
  "region": "Skåne län",
  "tenure": "Bostadsrätt",
  "location": "Skanörs Vångar, Vellinge kommun",
  "land_area": null,
  "attributes": [
    {
      "name": "Bostadstyp",
      "value": "Kedjehus"
    },
    {
      "name": "Upplåtelseform",
      "value": "Bostadsrätt"
    }
  ],
  "year_built": 2012,
  "association": "BRF Vångagåsen",
  "broker_name": "Anders Thulin",
  "description": "I Skanörs Vångar erbjuds nu ett trivsamt och välplanerat 55+ boende med hög komfort och flexibla ytor. Området präglas av vackra hus i va…",
  "living_area": "100 m²",
  "postal_code": "23936",
  "energy_class": "C",
  "housing_form": "Kedjehus",
  "running_cost": "11 789 kr/år",
  "broker_agency": "Erik Olsson Fastighetsförmedling",
  "price_display": "5 350 000 kr"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `fee` | string |  |
| `url` | string |  |
| `name` | string |  |
| `floor` | null |  |
| `image` | string |  |
| `price` | integer |  |
| `rooms` | string |  |
| `images` | string[] |  |
| `region` | string |  |
| `tenure` | string |  |
| `location` | string |  |
| `land_area` | null |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `year_built` | integer |  |
| `association` | string |  |
| `broker_name` | string |  |
| `description` | string |  |
| `living_area` | string |  |
| `postal_code` | string |  |
| `energy_class` | string |  |
| `housing_form` | string |  |
| `running_cost` | string |  |

## Hemnet Search API

List homes for sale on Hemnet from a keyword or a search URL, with price, address, rooms, and living area.

`GET | POST https://api.piloterr.com/v2/hemnet/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Hemnet search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/hemnet/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "malmo",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type HemnetSearch = {
  results?: {
    id?: string;
    fee?: string;
    url?: string;
    name?: string;
    floor?: string;
    image?: string;
    price?: number;
    rooms?: string;
    location?: string;
    upcoming?: boolean;
    land_area?: unknown;
    broker_name?: string;
    living_area?: string;
    housing_form?: string;
    published_at?: string;
    broker_agency?: string;
    price_display?: string;
    square_meter_price?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "malmo",
});

const response = await fetch(`https://api.piloterr.com/v2/hemnet/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HemnetSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/hemnet/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "malmo"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "21705205",
      "fee": "6 094 kr/mån",
      "url": "https://www.hemnet.se/bostad/radhus-3rum-skanors-vangar-vellinge-kommun-basunallen-27-21705205",
      "name": "Basunallén 27",
      "floor": "vån 1/1",
      "image": "https://bilder.hemnet.se/images/itemgallery_M/99/dc/99dcc4a9c9338c61789f33bf5be33c0c.jpg",
      "price": 5350000,
      "rooms": "3 rum",
      "location": "Skanörs Vångar, Vellinge kommun",
      "upcoming": false,
      "land_area": null,
      "broker_name": "Anders Thulin",
      "living_area": "100 m²",
      "housing_form": "Kedjehus",
      "published_at": "2026-12-18",
      "broker_agency": "Erik Olsson Fastighetsförmedling",
      "price_display": "5 350 000 kr",
      "square_meter_price": "53 500 kr/m²"
    }
  ],
  "pagination": {
    "next": "https://www.hemnet.se/bostader?by=featured&order=desc&page=2",
    "page": 1,
    "per_page": 50,
    "total_pages": 1728,
    "total_results": 86357
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].fee` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].floor` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rooms` | string |  |
| `results[].location` | string |  |
| `results[].upcoming` | boolean |  |
| `results[].land_area` | null |  |
| `results[].broker_name` | string |  |
| `results[].living_area` | string |  |
| `results[].housing_form` | string |  |
| `results[].published_at` | string |  |
| `results[].broker_agency` | string |  |
| `results[].price_display` | string |  |
| `results[].square_meter_price` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Hemnet plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Hemnet?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/hemnet/property` **100**, `/v2/hemnet/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Hemnet API return?

Each endpoint returns structured JSON: **Hemnet Property** — `id`, `fee`, `url`, `name`, `floor`, `image`; **Hemnet Search** — `results[]`, `results[].id`, `results[].fee`, `results[].url`, `results[].name`, `results[].floor`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Hemnet is a trademark of its respective owner. This repository is not affiliated with or endorsed by Hemnet. Examples are released under the MIT license.</sub>
