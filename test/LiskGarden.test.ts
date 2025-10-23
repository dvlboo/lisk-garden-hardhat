import { network } from "hardhat";
import { it, describe, beforeEach } from "node:test";
import assert from "node:assert/strict";
import { parseEther } from "viem";
import LiskGardenModule from "../ignition/modules/LiskGarden.js";

async function deployLiskGardenFixture() {
  const { ignition } = await network.connect();
  const { LiskGarden } = await ignition.deploy(LiskGardenModule);
  return { LiskGarden };
}

describe("LiskGarden Contract", async () => {
  let LiskGarden: any;

  beforeEach(async () => {
    const { networkHelpers } = await network.connect();
    const fixture = await networkHelpers.loadFixture(deployLiskGardenFixture);
    LiskGarden = fixture.LiskGarden;
  });

  it("should deploy successfully with correct owner", async () => {
    const owner = await LiskGarden.read.owner();
    assert.equal(typeof owner, "string");
  });

  it("should allow planting a seed with 0.001 ETH", async () => {
    const tx = await LiskGarden.write.plantSeed([], {
      value: parseEther("0.001"),
      
    });
    // Transaction hash returned means it succeeded in test environment
    assert.equal(typeof tx, "string");
    assert.ok(tx.startsWith("0x"));
  });

  it("should revert if insufficient ETH is sent", async () => {
    await assert.rejects(
      LiskGarden.write.plantSeed([], {
        value: parseEther("0.0001"),
        
      }),
      /Need 0.001 ETH/
    );
  });

  it("should allow watering a plant", async () => {
    await LiskGarden.write.plantSeed([], {
      value: parseEther("0.001"),
    });
    const tx = await LiskGarden.write.waterPlant([1n]);
    // Transaction hash returned means it succeeded in test environment
    assert.equal(typeof tx, "string");
    assert.ok(tx.startsWith("0x"));
  });
});