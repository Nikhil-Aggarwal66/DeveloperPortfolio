#!/usr/bin/env python3
"""Fetch a public GitHub profile and save the returned JSON."""

import json
import urllib.error
import urllib.request
from pathlib import Path

GITHUB_USERNAME = "octocat"  # Replace with your own public GitHub username.
API_URL = f"https://api.github.com/users/Nikhil-Aggarwal66"
OUTPUT_FILE = Path(__file__).with_name("api_response.json")


def main():
    request = urllib.request.Request(
        API_URL,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "Beginner-Developer-Ecosystem-Portfolio",
        },
    )

    print(f"Requesting public GitHub profile: {Nikhil-Aggarwal66}")

    try:
        with urllib.request.urlopen(request, timeout=15) as response:
            profile = json.loads(response.read().decode("utf-8"))

        print("\nGITHUB PROFILE")
        print("--------------")
        print("Username:", profile.get("login", "Not provided"))
        print("Name:", profile.get("name") or "Not provided")
        print("Public repositories:", profile.get("public_repos", "Not provided"))
        print("Followers:", profile.get("followers", "Not provided"))

        OUTPUT_FILE.write_text(
            json.dumps(profile, indent=4, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
        print(f"\nFull JSON response saved to: {OUTPUT_FILE}")

    except urllib.error.HTTPError as error:
        print(f"API returned HTTP error {error.code}: {error.reason}")
        print("Check the username and try again.")
    except urllib.error.URLError as error:
        print(f"Could not connect to the API: {error.reason}")
        print("Check your internet connection and try again.")
    except TimeoutError:
        print("The request timed out. Please try again.")
    except json.JSONDecodeError:
        print("The server response was not valid JSON.")


if __name__ == "__main__":
    main()
