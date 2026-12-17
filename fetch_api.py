#!/usr/bin/env python3
"""Fetch sample post data from JSONPlaceholder and save it as JSON."""
import json
from pathlib import Path
from urllib.request import Request, urlopen
from urllib.error import URLError, HTTPError

API_URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT_FILE = Path(__file__).with_name("api_response.json")

def main() -> None:
    request = Request(API_URL, headers={"User-Agent": "DeveloperPortfolio/1.0"})
    try:
        with urlopen(request, timeout=15) as response:
            if response.status != 200:
                raise RuntimeError(f"Unexpected HTTP status: {response.status}")
            data = json.loads(response.read().decode("utf-8"))
        OUTPUT_FILE.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
        print(f"API request successful. JSON saved to: {OUTPUT_FILE}")
        print(json.dumps(data, indent=2))
    except (HTTPError, URLError, TimeoutError, json.JSONDecodeError, RuntimeError) as exc:
        raise SystemExit(f"API request failed: {exc}") from exc

if __name__ == "__main__":
    main()
