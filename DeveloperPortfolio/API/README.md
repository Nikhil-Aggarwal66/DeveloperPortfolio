# Q3 – API Interaction (CO3)

## Aim
Request public profile data from GitHub's REST API, decode the JSON response, and display selected fields using Python.

## Endpoint
`https://api.github.com/users/Nikhil-Aggarwal66`

This project defaults to the public GitHub account `octocat` as a test example. Change `GITHUB_USERNAME` in `api_script.py` to your own public GitHub username before your demonstration.

## Run

```bash
python3 API/api_script.py
```

Run the command from the repository root. Internet access is required. Python 3 is required; the script uses only its standard library.

The program saves the real response to `API/api_response.json`. That generated response is ignored by Git so that you can decide whether to include it in your submission. If your assignment specifically requires the JSON response in GitHub, remove the `API/api_response.json` line from the root `.gitignore` after generating it, then commit the file.

## Concepts demonstrated
- HTTP GET request
- Request headers
- JSON decoding
- Reading selected dictionary fields
- Exception handling
- Writing JSON to a file
