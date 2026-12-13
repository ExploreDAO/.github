[![ExploreDAO · Make a day of it. Try the interactive passport](https://raw.githubusercontent.com/ExploreDAO/.github/main/profile/cover.png)](https://exploredao.github.io/website/)

### A reason to walk into a place you’ve always walked past

ExploreDAO started in 2022 with a question. What if the next collectible in your digital passport gave you a reason to try something new in your own neighborhood?

A roaster could invite you to compare two coffees and issue **First Pour**, an NFT to remember the tasting. Across town, a potter could offer **Off the Wheel** for throwing your first bowl. Every print in your collection would tell a story about a place you visited and a person you met.

**[Try the interactive demo ↗](https://exploredao.github.io/website/)** &nbsp; Choose a stop and play both the guest and the host. The demo is silent, runs in your browser and needs no wallet.

[Compare two coffees](https://exploredao.github.io/website/#harbor-roast) · [Throw a bowl](https://exploredao.github.io/website/#clay-room) · [Take a night walk](https://exploredao.github.io/website/#night-garden)

### How a visit becomes a collectible

| Step | What happens | Explore the code |
| --- | --- | --- |
| **Discover** | A business pairs an activity with a collectible. The visitor chooses a stop and sees the art. | [Website](https://github.com/ExploreDAO/website) |
| **Check in** | An NFC tag at the counter or a Bluetooth Low Energy station shares the venue ID. A button, light sensor or motion sensor can activate the station. | [Arduino firmware](https://github.com/ExploreDAO/firmware) |
| **Choose** | The iPhone reads the ID, matches it to the selected stop and asks whether the visitor wants the collectible. Staff confirm participation separately. | [iPhone app](https://github.com/ExploreDAO/ios) |
| **Issue** | The registered business can issue one ERC-721 per venue and wallet with the visitor’s time-limited consent to that design. | [Smart contract](https://github.com/ExploreDAO/contract) |

### What works today

[![Visit integration test](https://github.com/ExploreDAO/.github/actions/workflows/route.yml/badge.svg?branch=main)](https://github.com/ExploreDAO/.github/actions/workflows/route.yml) [![Venue firmware](https://github.com/ExploreDAO/firmware/actions/workflows/hardware.yml/badge.svg?branch=main)](https://github.com/ExploreDAO/firmware/actions/workflows/hardware.yml) [![ERC-721 tests](https://github.com/ExploreDAO/contract/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/ExploreDAO/contract/actions/workflows/test.yml)

The three demo businesses are fictional. The web and iPhone passports save previews locally. The iPhone app includes real NFC and Bluetooth readers. Station IDs can be copied, so a scan alone can’t prove a visit. The contract runs in a local test environment. No public blockchain transaction takes place.

The [integration test](https://github.com/ExploreDAO/.github/tree/main/integration) takes bytes from the firmware, checks them against the website and Swift app, then verifies ownership and duplicate protection in the contract. Physical radios, sensors and tags still need bench testing.

[See the iPhone build](https://github.com/ExploreDAO/ios/actions/workflows/ios.yml) · [See the browser tests](https://github.com/ExploreDAO/website/actions/workflows/test.yml)
