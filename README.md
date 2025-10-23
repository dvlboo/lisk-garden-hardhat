# 🌿 Lisk Garden  

> “Plant your seeds, water them, and watch your blockchain garden bloom.” 🌸  

Welcome to **Lisk Garden**, a smart contract project deployed on **Lisk Sepolia** — where every transaction is a tiny act of growth. 🌼  
This project was built using **Hardhat 3**, **Ignition**, and **Viem**, combining simplicity and modern Ethereum tooling into one harmonious ecosystem.  

---

## 🌱 Contract Information  

- **Network**: Lisk Sepolia  
- **Deployed Address**: [`0x8560E47488C92aE356d22a216DBB58FddbBa000A`](https://sepolia-blockscout.lisk.com/address/0x8560E47488C92aE356d22a216DBB58FddbBa000A)  
- **Framework**: Hardhat v3 + Viem  
- **Language**: TypeScript  

---

## 🧩 Project Structure  

```bash
Lisk-Garden/
├── contracts/
│   └── LiskGarden.sol        # 🌸 Smart contract
├── ignition/
│   └── modules/              # ⚙️ Ignition deployment modules
├── test/
│   └── LiskGarden.test.ts    # 🧪 Node:test powered tests
├── .env                      # 🔐 Private keys & environment secrets
└── hardhat.config.ts         # 🧠 Hardhat configuration
```

---

## ⚙️ Installation  

```bash
# 1. Clone the project
git clone https://github.com/yourusername/lisk-garden.git
cd lisk-garden

# 2. Install dependencies
npm install

# 3. Create your .env file
echo "PRIVATE_KEY=your_private_key_here" > .env
```

---

## 🌼 Deployment  

To deploy your own little blockchain garden:  

```bash
npx hardhat ignition deploy ./ignition/modules/LiskGarden.ts --network liskSepolia
```

> 💡 Make sure your `.env` has the correct private key and some test ETH on Lisk Sepolia 🌙  

---

## 😎 Interact with Your Garden  

After deployment, you can interact directly with your smart contract! 💬  

```bash
# Example: read contract owner
npx hardhat run scripts/interact.ts --network liskSepolia
```

### Example `scripts/interact.ts`:
```ts
import { network } from "hardhat";

async function main() {
  const { viem } = await network.connect();
  const publicClient = await viem.getPublicClient();
  const contract = await viem.getContractAt("LiskGarden", "0x8560E47488C92aE356d22a216DBB58FddbBa000A");

  const owner = await contract.read.owner();
  console.log("🌸 Garden Owner:", owner);
}

main();
```

---

## 🧪 Run Tests  

This project uses the shiny new **Node Test Runner** + **Hardhat 3** testing utilities! 🌟  

```bash
npx hardhat test
```

Or, if you prefer running tests directly with Node:  

```bash
node --test
```

---

## ☁️ Environment Variables  

You only need one thing in your `.env`:  

```env
PRIVATE_KEY=your_wallet_private_key
```

Keep it secret, keep it safe! 🦊✨  

---

## 💫 Commands Summary  

| Command | Description |
|----------|-------------|
| `npx hardhat compile` | Compile smart contracts |
| `npx hardhat test` | Run test suite using Hardhat |
| `node --test` | Run tests using Node's native test runner |
| `npx hardhat ignition deploy ./ignition/modules/LiskGarden.ts --network liskSepolia` | Deploy your contract |
| `npx hardhat run scripts/interact.ts --network liskSepolia` | Interact with deployed contract |

---

## 💖 Credits  

Built with love by **Kukuh Cokro (khai)** 
Powered by **Lisk**, **Hardhat**, and the joy of decentralized growth 🌍  

---

### 🌸 “Every block tells a story. Every transaction plants a seed.” 🌱  
**Happy coding, and may your gas always be low! 💖**
