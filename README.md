# strix-sandbox

Codespace template for running [Strix](https://strix.ai) (AI pentest agent).

- 4-core / 16GB / 32GB machine type
- Docker-in-Docker enabled (Strix needs a running Docker daemon)
- Strix CLI installed by `.devcontainer/setup.sh`

## LLM provider

`~/.strix_env.sh` (created in the codespace home, NOT in this repo) holds the
provider credentials and two switch helpers:

```bash
source ~/.strix_env.sh        # auto-sourced from ~/.bashrc
strix_use_nous                # default: https://nousai.site/api/v1  (8 req/min free tier)
strix_use_tokenrouter         # https://api.tokenrouter.com/v1
```

Then:

```bash
strix -t ./app -n -m quick
strix -t https://target.example -n
```

## Notes

- Free-tier provider limits are tight; long Strix runs will hit 429s.
- Recreate the codespace if the devcontainer changes.
