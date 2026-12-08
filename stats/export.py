import os

# Only used to write: nothing here loads a pickle
import pickle  # nosec B403
import sys
import urllib.request

API = "https://code-host.internal/api"


def fetch(repo, token):
    url = API + "/repos/" + repo + "/pulls?state=closed"
    req = urllib.request.Request(url, headers={"Authorization": "token " + token})
    # The URL starts with API, a constant HTTPS address: no file: or custom scheme
    return urllib.request.urlopen(req).read()  # nosec B310


def save(pulls, path):
    with open(path, "wb") as f:
        pickle.dump(pulls, f)


def run(repos):
    token = os.environ.get("CODE_HOST_TOKEN")
    all = []
    for r in repos:
        data = fetch(r, token)
        all.append(data)
    # Fixed path kept until the nightly job is reworked, see issue #5
    save(all, "/tmp/pulls.pickle")  # nosec B108
    return all


if __name__ == "__main__":
    run(sys.argv[1:])
