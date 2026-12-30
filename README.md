<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=shopto-scraper"><img src="images/banner.png" alt="ShopTo Scraper API by Piloterr – scrape ShopTo data as JSON" width="100%"></a>
</p>

# ShopTo Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr ShopTo Scraper API** lets you extract public data from ShopTo as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **ShopTo Product API** — Read one ShopTo product page by URL: name, brand, SKU, price, previous price, availability and images.
- **ShopTo Search API** — Search ShopTo by keyword or search URL: games and accessories with price, brand, stock and image.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [ShopTo Product API](#shopto-product-api) | `/v2/shopto/product` | 100 | Read one ShopTo product page by URL |
| [ShopTo Search API](#shopto-search-api) | `/v2/shopto/search` | 100 | Search ShopTo by keyword or search URL |

## Table of contents

- [How it works](#how-it-works)
- [ShopTo Product API](#shopto-product-api)
- [ShopTo Search API](#shopto-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## ShopTo Product API

Read one ShopTo product page by URL: name, brand, SKU, price, previous price, availability and images.

`GET | POST https://api.piloterr.com/v2/shopto/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a product on shopto.net, ending with -p and the product number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/shopto/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ShoptoProduct = {
  id?: string;
  sku?: string;
  url?: string;
  name?: string;
  brand?: string;
  image?: string;
  price?: number;
  images?: string[];
  currency?: string;
  description?: string;
  availability?: string;
  price_display?: string;
  original_price?: number;
  original_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/",
});

const response = await fetch(`https://api.piloterr.com/v2/shopto/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ShoptoProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/shopto/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1206537",
  "sku": "NDO10019509",
  "url": "https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/",
  "name": "The Legend of Zelda: Ocarina of Time - Switch 2 - Download",
  "brand": "NINTENDO DIGITAL",
  "image": "https://www.shopto.net/userdata/dcshop/images/normal/b6/NDO10019509-artwork-20261204.jpg",
  "price": 46.85,
  "images": [
    "https://www.shopto.net/userdata/dcshop/images/normal/b6/NDO10019509-artwork-20261204.jpg",
    "https://www.shopto.net/userdata/dcshop/images/normal/13/NDO10019509_ebe-f-ba-bf-ca.jpg"
  ],
  "currency": "GBP",
  "description": "The Legend of Zelda: Ocarina of Time – Nintendo Switch 2 Rediscover one of the most iconic adventures in gaming with The Legend of Zelda:…",
  "availability": "In Stock - Ready to Download",
  "price_display": "£46.85",
  "original_price": 49.99,
  "original_price_display": "£49.99"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Product number from the URL. |
| `sku` | string | ShopTo SKU. |
| `url` | string | Product page URL. |
| `name` | string | Product name. |
| `brand` | string | Brand or platform publisher. |
| `image` | string | Main image URL. |
| `price` | number | Current price. |
| `images` | string[] | Up to eight gallery image URLs. |
| `currency` | string | Currency code, such as GBP. |
| `description` | string | Product summary. |
| `availability` | string | Stock text shown on the page. |
| `price_display` | string | Current price with currency sign. |
| `original_price` | number | Previous price, or null. |
| `original_price_display` | string | Previous price with currency sign, or null. |

## ShopTo Search API

Search ShopTo by keyword or search URL: games and accessories with price, brand, stock and image.

`GET | POST https://api.piloterr.com/v2/shopto/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a ShopTo search URL. |
| `page` | number | — | Page number. Defaults to 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/shopto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "zelda",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ShoptoSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    brand?: string;
    image?: string;
    price?: number;
    currency?: string;
    availability?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "zelda",
});

const response = await fetch(`https://api.piloterr.com/v2/shopto/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ShoptoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/shopto/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "zelda"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1206537",
      "url": "https://www.shopto.net/en/ndo10019509-the-legend-of-zelda-ocarina-of-time-sw-p1206537/",
      "name": "The Legend of Zelda: Ocarina of Time - Switch 2 - Download",
      "brand": "NINTENDO DIGITAL",
      "image": "https://www.shopto.net/userdata/dcshop/images/thumb_3/b6/NDO10019509-artwork-20261204.jpg",
      "price": 54.85,
      "currency": "EUR",
      "availability": "In Stock - Ready to Download",
      "price_display": "54,85 €"
    },
    {
      "id": "61323",
      "url": "https://www.shopto.net/en/ndo2560066-nintendo-switch-the-legend-of-zelda-breath-of-the-p61323/",
      "name": "Nintendo Switch The Legend of Zelda: Breath of the Wild Switch Download (UK - EU)",
      "brand": "NINTENDO DIGITAL",
      "image": "https://www.shopto.net/userdata/dcshop/images/thumb_3/df/NDO2560066_Large.png",
      "price": 63.85,
      "currency": "EUR",
      "availability": "In Stock - Ready to Download",
      "price_display": "63,85 €"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 9,
    "total_pages": 1,
    "total_results": 9
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products found: id, name, url, brand, price, price_display, currency, image, availability. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].currency` | string |  |
| `results[].availability` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — ShopTo plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape ShopTo?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/shopto/product` **100**, `/v2/shopto/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper) for plans.

### What data does the ShopTo API return?

Each endpoint returns structured JSON: **ShopTo Product** — `id`, `sku`, `url`, `name`, `brand`, `image`; **ShopTo Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].brand`, `results[].image`.

### How do I paginate ShopTo results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=shopto-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=shopto-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=shopto-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>ShopTo is a trademark of its respective owner. This repository is not affiliated with or endorsed by ShopTo. Examples are released under the MIT license.</sub>
