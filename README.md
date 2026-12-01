# Pauhu Fine-Tuning

Fine-tuning method: adapt a small model to your own sourced data, with held-out tests. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy.

- `task.md`: the task, its inputs and outputs, and the accepted and unaccepted errors, signed.
- `data/sources.tsv`: one row per example source with its permission and collection date.
- `data/splits/hashes.tsv`: split files and hashes, with each source document in one split only.
- `runs/`: one record per run with base model, configuration, seed, data hash and stop point (`runs/TEMPLATE.md`).
- `eval/scores.tsv`: error counts per model and error type, built from saved outputs.
- `screen/`: recall screen records with limit, length and planted-passage result (`screen/TEMPLATE.md`).
- `decision.md`: the signed decision for each reported run.
- `checks/check-data-sources.sh`: fails a source row with a blank field.
- `checks/check-splits.sh`: fails a split row with a blank field or a document in two splits.
- `checks/check-runs.sh`: fails a run record with a blank required field.
- `checks/check-eval-scores.sh`: fails a score row with a blank field or a non-whole count.
- `checks/check-screen.sh`: fails a screen with no limit or length, a late limit, or a missed planted passage.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
