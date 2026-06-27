# peakminer

Dockerized [PeakMiner](https://github.com/peakminer/peakminer) — multi-algorithm
Stratum V1 GPU miner (currently Pearl / SHA3-256t, with Turing through Blackwell
support).

Image: [`swamp7/peakminer`](https://hub.docker.com/r/swamp7/peakminer)

## Tags

| Tag | Upstream | Notes |
|---|---|---|
| `swamp7/peakminer:latest` | v1.0.6 | rolls forward with each release |
| `swamp7/peakminer:1.0.6` | v1.0.6 | first build; Turing support, overclocking, temp limits |

Pin to an exact version tag in production; the `:latest` tag follows the
newest release.

## Usage

```bash
docker run --gpus all swamp7/peakminer:1.0.6 \
    --url stratum+tcp://<pool>:<port> \
    --user <YOUR_PRL_WALLET>.<worker> \
    --coin pearl
```

Pool examples (Pearl):

- `stratum+tcp://us2.alphapool.tech:5566`
- `stratum+tcp://pool.pearlhash.xyz:9000`
- `stratum+tcp://stratum.crypto-eire.com:3363`

## Upstream

PeakMiner is closed-source and publishes its own official image at
[`peakminer/peakminer`](https://hub.docker.com/r/peakminer/peakminer). This
swamp7 image is a thin re-package built from the official Linux binary —
use whichever is convenient. The upstream license restricts redistribution
of the binary; this repo ships only the Dockerfile that downloads it from
the official GitHub release at build time.
