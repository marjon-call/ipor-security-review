---
source: https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide
crawled_at: 2026-03-31T15:49:14.136275
---

## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#creating-a-vault)    Creating a vault

To create a vault use the vault factory. This is the first step in preparing your strategy. Once the vault is created it still needs to be whitelisted if you want to have it included in the IPOR webapp interface.

[VIDEOarrow-up-right](https://www.youtube.com/watch?v=_3wjQf9iMY4&list=PLTda9D8MCj4QafXFkFPR_i27CakEUdBeg&index=1)

## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#vault-setup)    Vault Setup

[Documentation](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step)

Playlist: [https://www.youtube.com/playlist?list=PLTda9D8MCj4QafXFkFPR\_i27CakEUdBegarrow-up-right](https://www.youtube.com/playlist?list=PLTda9D8MCj4QafXFkFPR_i27CakEUdBeg)

01. Create vault [VIDEOarrow-up-right](https://youtu.be/xxdiy6j75VQ?si=LIfnjHqNFgHNGY5S)

02. General settings [VIDEOarrow-up-right](https://www.youtube.com/watch?v=NL7lMRXSjf4&list=PLTda9D8MCj4QafXFkFPR_i27CakEUdBeg&index=2)

03. Access manager [VIDEOarrow-up-right](https://youtu.be/vi7bEMcnbbs?si=VNgrXGpjTJQg883w)

04. Integrations [VIDEOarrow-up-right](https://youtu.be/0DL98lOzBvs?si=W_gspKW5qrwtaHFI)



    1. Fuses [VIDEOarrow-up-right](https://youtu.be/lHBWjRYRa2o?si=KSPEjUF8NreNIBa9)

    2. Substrates [VIDEOarrow-up-right](https://youtu.be/zYXwfeUp7Og?si=M9ImdV-Yhdi0LaGp)



       1. for the information as to what are the specific substrates for each fuse it is still best to check the test files for a specific fuse. The interface will be improved to include that information directly in the front end. [https://github.com/IPOR-Labs/ipor-fusion/blob/34795e4d2a2a060d5b0f6b1ff7486013b2bceaf8/test/fusesarrow-up-right](https://github.com/IPOR-Labs/ipor-fusion/blob/34795e4d2a2a060d5b0f6b1ff7486013b2bceaf8/test/fuses)


05. Scheduled operations [VIDEOarrow-up-right](https://youtu.be/tfoUAhiKJBA?si=DzLHsI-XT_IZ2dt0)

06. Withdrawals



    1. Instant [VIDEOarrow-up-right](https://youtu.be/p2WXHJHMMrg?si=I9wW1v-OAu7q0-Yl)

    2. Scheduled [VIDEOarrow-up-right](https://youtu.be/7Aoke_3iMNQ?si=KSAv_Z4EZ0-eCllH)


07. Fees [VIDEOarrow-up-right](https://youtu.be/cZPpg96R9bE?si=gjjBAadAU85hof5P)

08. Price Oracle [VIDEOarrow-up-right](https://youtu.be/DiKjA-dQ7GE?si=RC_iTfTMsbZuq6vb)

09. Prehooks - [VIDEOarrow-up-right](https://youtu.be/DhtYHEmO4Ek?si=2PSttK-ZnOGeWFi-), [Documentationarrow-up-right](https://docs.ipor.io/developers-docs/fusion/configuring-pre-hooks)

10. Price feeds [VIDEOarrow-up-right](https://youtu.be/8UZ6Yp512Ng?si=GBDPE9g-DwlOAKOZ)


## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#running-alpha)    Running Alpha

This section describes how to set up and run the "Alpha" bot, which interacts with the smart contracts of your vault in the IPOR Fusion protocol. The bot uses the official IPOR Fusion SDK for Python.

To run and develop the bot, you will need two main repositories:

- IPOR Fusion Python SDK (ipor-fusion.py): This is the official Software Development Kit (SDK) for interacting with the protocol.
[https://github.com/IPOR-Labs/ipor-fusion.pyarrow-up-right](https://github.com/IPOR-Labs/ipor-fusion.py)

- IPOR Fusion Alpha Example (ipor-fusion-alpha-example): This is a ready-to-run example bot that demonstrates how to use the SDK. This is the best starting point.
[https://github.com/IPOR-Labs/ipor-fusion-alpha-examplearrow-up-right](https://github.com/IPOR-Labs/ipor-fusion-alpha-example)


### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#how-to-run-the-bot-as-fast-as-possible)    How to run the bot as fast as possible 🚀

To run a basic version of the bot in the shortest possible time, follow the steps below using the ipor-fusion-alpha-example repository.

Clone the example repository:

Copy

```
$ git clone https://github.com/IPOR-Labs/ipor-fusion-alpha-example.git
$ cd ipor-fusion-alpha-example
```

Configure environment variables:

Copy the .env.example file to a new file named .env.

Copy

```
$ cp .env.example .env
```

Then, open the .env file and fill it with your credentials:

Copy

```
PROVIDER_URL: Your blockchain node provider URL (e.g., from Infura or Alchemy)
PRIVATE_KEY: The private key of your wallet that will manage the vault.
PLASMA_VAULT_ADDRESS: The smart contract address of your IPOR Plasma vault.
```

Install project dependencies:

Make sure you have Python (version 3.11 or newer) and poetry installed.

Copy

```
$ poetry install
```

Run the bot:

Copy

```
$ poetry run python main.py
```

The bot will connect to the blockchain network, initialize the connection to your vault, and start executing the default strategy every 60 seconds.

### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#how-to-customize-the-bot-for-your-own-strategy)    How to customize the bot for your own strategy? 🛠️

The example bot is designed for easy modification. To implement your own logic:

- Edit the main strategy logic: Open the alpha\_bot.py file and modify the do\_fusion() method. This is where you should place the code for your custom strategy (e.g., conditions for opening/closing positions, flashloan logic, looping).

- Change the execution frequency: Open the main.py file and change the interval value in the scheduler section to adjust how often the bot executes its strategy.

- Add your own variables: If your strategy requires additional parameters, add them to the .env file and read them in the bot's code (e.g., in alpha\_bot.py).


### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#where-to-find-information-during-development)    Where to find information during development? 📖

While creating your own strategy or extending the bot, use the following resources:

- Official IPOR Documentation: The main knowledge base about the protocol, smart contracts, and their functions.

- SDK Source Code (ipor-fusion.py): Analyzing the SDK's code will help you understand what functions and classes are available under the hood and how to use them.

- Example Repository (ipor-fusion-alpha-example): The best source for practical usage patterns of the SDK.


### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/quick-start-guide\#how-to-debug)    How to debug? 🐛

Debugging is crucial for creating a stable and secure bot. Here are some recommended methods:

- Local Testing with Anvil: The example repository includes a Docker Compose configuration that runs a local blockchain instance (Anvil). This allows you to test interactions with smart contracts without incurring real gas costs.


Start the local environment with the command:

Copy

```
$ docker-compose up -d
```

The bot will automatically connect to the local Anvil instance.

- Unit and Integration Tests: The repository includes a test suite. Run them using poetry run pytest. Write your own tests for new features to ensure they work correctly.

- Logging: Add more detailed logs in the do\_fusion() method in the alpha\_bot.py file using the built-in logging module. This will help you trace what your bot is doing and what decisions it's making step-by-step.

- Interactive Debugger: Use a debugger, such as the one built into VS Code or IntelliJ IDA, to set breakpoints in the code and analyze the application's state in real-time.


[PreviousSDKchevron-left](https://docs.ipor.io/build-on-fusion/alpha/sdk) [NextSmart Contractschevron-right](https://docs.ipor.io/build-on-fusion/developer-guide/smart-contracts)

Last updated 3 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject