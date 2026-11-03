import requests

def main():
    response = requests.get("https://api.purpurmc.org/v2/purpur")
    response.raise_for_status()

    latest = response.json()["metadata"]["current"]

    response = requests.get(f"https://api.purpurmc.org/v2/purpur/{latest}")
    response.raise_for_status()

    build = response.json()["builds"]["latest"]

    print(f"latest version: {latest}, build: {build}")


if __name__ == "__main__":
    main()
