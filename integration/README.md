# Verify the three stops together

[Run history](https://github.com/ExploreDAO/.github/actions/workflows/route.yml) · [Open the passport](https://exploredao.github.io/website/)

In a clean folder with Bash, Git, Node 24, npm, a C++11 compiler and Swift 6, clone the five repositories side by side. The first run installs the pinned Foundry npm package and Solidity compiler. No private keys, signing identity, remote blockchain or physical device is required.

```sh
git clone https://github.com/ExploreDAO/.github.git profile
for repo in website firmware ios contract; do
  git clone "https://github.com/ExploreDAO/$repo.git"
done
./profile/integration/run.sh
```

1. [check.mjs](check.mjs) loads the website catalog. The Arduino exporter exercises the BLE encoder and the NFC writer against simulated tag memory. The check compares the complete NDEF record, Type 2 TLV bytes, Bluetooth UUIDs and collectible metadata. It rejects a second preview.
2. [main.swift](main.swift) compiles with the app’s actual passport code. It checks both transports, malformed payloads, opt-in, host confirmation and duplicate handling. Only accepted IDs move to the next step.
3. [Route.t.sol](Route.t.sol) uses a fresh local EVM. It rejects issuance before consent, issuance by another business and a second claim. It checks the owner, venue and metadata URI of each collectible.

The [workflow](../.github/workflows/route.yml) checks the four current main branches on changes to this repository or a manual run. Individual repositories have their own build and test checks. The integration test does not send a transaction, connect to a phone or measure radio behavior.
