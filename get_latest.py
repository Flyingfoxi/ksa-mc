from typing import Literal
import os
import requests

PROJECT: Literal["purpur", "paper"] = os.environ.get("PROJECT", "paper")

def get_json(url: str):
    response = requests.get(url)
    response.raise_for_status()
    return response.json()

def get_url():

    if PROJECT == "purpur":
        version = get_json("https://api.purpurmc.org/v2/purpur")["metadata"]["current"]
        build = get_json(f"https://api.purpurmc.org/v2/purpur/{version}")["builds"]["latest"]

        print(f"DOWNLOAD_URL=https://api.purpurmc.org/v2/purpur/{version}/{build}/download")

    elif PROJECT == "paper":
        version = get_json("https://fill.papermc.io/v3/projects/paper/versions")["versions"][0]["version"]["id"]
        build_info = get_json(f"https://fill.papermc.io/v3/projects/paper/versions/{version}/builds")[0]

        print(f"DOWNLOAD_URL={build_info["downloads"]["server:default"]["url"]}")

if __name__ == "__main__":
    get_url()
