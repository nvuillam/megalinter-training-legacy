# reviewer-stats

> **Fictional story and code.** The practice project of the free
> [MegaLinter training](https://oxsecurity.github.io/megalinter-training/), Level 3.

reviewer-stats computes, every night, how long each pull request waited for its first review.
It was written years before Patchwork and nobody wants to rewrite it. Patchwork reads its numbers.
## How it runs
1. `scripts/nightly.sh` exports the pull requests
2. `stats/compute.py` computes the waiting times
3. `reports/*.sql` fill the dashboards
* Owner: the platform team

## Lint before you commit

Git hooks run MegaLinter on your machine, without Docker: on the files of each commit, then on the
whole repository on push. They need [pre-commit](https://pre-commit.com/), [uv](https://docs.astral.sh/uv/)
and Node.js, plus Git Bash on Windows. Activate them once per clone:

```shell
npx mega-linter-runner@beta --install-linters
pre-commit install --hook-type pre-commit --hook-type pre-push
```
