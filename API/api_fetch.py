import json
import urllib.request
import urllib.error

APIS = {
    "GitHub Profile": (
        "https://api.github.com/users/Nupur-Shree",
        "github_profile.json"
    ),
    "JSONPlaceholder Posts": (
        "https://jsonplaceholder.typicode.com/posts",
        "sample_posts.json"
    )
}


def fetch_api(name, url, filename):
    print(f"\nFetching {name}...")

    try:
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "DeveloperPortfolio"}
        )

        with urllib.request.urlopen(request, timeout=15) as response:
            data = json.loads(response.read().decode("utf-8"))
            status = response.status

        with open(filename, "w", encoding="utf-8") as file:
            json.dump(data, file, indent=4)

        print(f"Status Code: {status}")
        print(f"Saved to: {filename}")

        if isinstance(data, list):
            print(f"Records received: {len(data)}")
        else:
            print(f"Profile: {data.get('name')}")
            print(f"Username: {data.get('login')}")

    except urllib.error.HTTPError as error:
        print(f"HTTP Error: {error.code}")

    except urllib.error.URLError as error:
        print(f"Connection Error: {error.reason}")

    except (json.JSONDecodeError, OSError) as error:
        print(f"Data or file error: {error}")


def main():
    print("DEVELOPER PORTFOLIO - API FETCHER")

    for name, (url, filename) in APIS.items():
        fetch_api(name, url, filename)

    print("\nAPI fetching process completed.")


if __name__ == "__main__":
    main()
