import { buildModule } from '@nomicfoundation/hardhat-ignition/modules';

const LiskGardenModule = buildModule("LiskGardenModule", (m) => {
  const LiskGarden = m.contract("LiskGarden");
  return { LiskGarden };
});

export default LiskGardenModule;